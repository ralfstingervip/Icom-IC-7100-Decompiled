#!/usr/bin/env python3
"""
Apply reverse-engineered function names and repeatable comments from Rev Eng/<target>/*.md
into the IDA Professional 9.1 databases under decompiled/<target>/<target>.i64.

Dual-mode script:
  1. Standalone CLI driver (run with `py -3.14`):
       py -3.14 scripts/apply_names_to_ida.py --dry-run [target ...]
       py -3.14 scripts/apply_names_to_ida.py --apply [target ...]
       py -3.14 scripts/apply_names_to_ida.py --apply main_loader --i64-override path/to/copy.i64

  2. IDAPython worker (invoked internally by `idat.exe -A -S"apply_names_to_ida.py"`):
       Reads job configuration from environment variable IDA_APPLY_JOB_JSON
       (or idc.ARGV[1]), applies names + repeatable comments safely, verifies readback,
       saves the .i64 database cleanly, and writes a JSON verification report.
"""

from __future__ import annotations

import argparse
import collections
import json
import os
import re
import shutil
import subprocess
import sys
import tempfile
import time
from pathlib import Path

try:
    import ida_auto
    import ida_bytes
    import ida_funcs
    import ida_idaapi
    import ida_loader
    import ida_name
    import idautils
    import idc

    IN_IDA = True
except ImportError:
    IN_IDA = False


ROOT = Path(__file__).resolve().parents[1]
DECOMPILED_DIR = ROOT / "decompiled"
REV_ENG_DIR = ROOT / "Rev Eng"
EXTRA_FUNCS_PATH = REV_ENG_DIR / "extra_functions.json"
DEFAULT_IDAT = Path(os.environ.get("IDAT_PATH", "idat"))

TARGETS = [
    "main_cpu",
    "main_loader",
    "controller_cpu",
    "controller_loader",
    "sub_cpu",
    "sub_loader",
    "dv_dsp",
    "dv_dsp_boot",
    "if_dsp",
]

# Matches the exact documented-entry format enforced by scripts/measure_decompiled.py
ENTRY_RE = re.compile(
    r"^- \*\*`(0x[0-9A-Fa-f]{1,8})`\*\* `([^`]+)` (?:\(`[^`]+`\) )?[-\u2013\u2014]+ (.+?) \[(high|med|low)\]\s*$"
)
VALID_IDA_NAME_RE = re.compile(r"^[A-Za-z_?][A-Za-z0-9_?]*$")
IDA_DUMMY_NAME_RE = re.compile(r"^(?:sub|nullsub|loc|locret|unk|off|byte|word|dword|qword|asc|stru|algn|def|jpt)_[0-9A-Fa-f]+$")
# IDA 9.1 treats any symbol starting with these prefixes as a dummy name and silently strips it
# unless SN_NODUMMY is passed (which prepends '_'). Keep this list synced with IDA's is_uname().
IDA_RESERVED_PREFIX_RE = re.compile(
    r"^(?:sub|loc|locret|unk|off|byte|word|dword|qword|asc|stru|algn|def|jpt|flt|dbl|tbyte|packreal|oword|ymmword|zmmword|seg)_"
)
UNPACKED_IDA_EXTS = ("*.id0", "*.id1", "*.id2", "*.nam", "*.til")


# =============================================================================
# Standalone CLI Driver: Parsing, Validation & IDA Orchestration
# =============================================================================


def sanitize_ida_name(name: str) -> tuple[str, bool]:
    """Validate and, if necessary, sanitize a symbol name to legal IDA chars [A-Za-z0-9_?]."""
    if VALID_IDA_NAME_RE.match(name):
        return name, True
    sanitized = re.sub(r"[^A-Za-z0-9_?]", "_", name)
    if not sanitized or sanitized[0].isdigit():
        sanitized = "_" + sanitized
    return sanitized, False


def build_target_plan(target: str, extra_map: dict[str, list[str]]) -> dict:
    """Parse Rev Eng/<target>/*.md, validate symbols, resolve duplicates, and cross-check IDA metadata."""
    rev_dir = REV_ENG_DIR / target
    dec_dir = DECOMPILED_DIR / target
    if not rev_dir.is_dir():
        raise FileNotFoundError(f"Missing Rev Eng directory: {rev_dir}")
    if not dec_dir.is_dir():
        raise FileNotFoundError(f"Missing decompiled directory: {dec_dir}")

    funcs_list = json.loads((dec_dir / "functions.json").read_text(encoding="utf-8"))
    ida_funcs_by_ea = {int(f["ea"], 16): f for f in funcs_list}

    # Build chunk intervals for locating host functions of extra_functions.json addresses
    chunk_intervals: list[tuple[int, int, int, str]] = []
    for f in funcs_list:
        fea = int(f["ea"], 16)
        fname = f["name"]
        for cs, ce in f.get("chunks", [[f["ea"], f["end_ea"]]]):
            chunk_intervals.append((int(cs, 16), int(ce, 16), fea, fname))

    names_list = json.loads((dec_dir / "names.json").read_text(encoding="utf-8"))
    existing_by_name: dict[str, tuple[int, bool]] = {
        n["name"]: (int(n["ea"], 16), bool(n["is_func_start"])) for n in names_list
    }
    existing_by_ea: dict[int, str] = {int(n["ea"], 16): n["name"] for n in names_list}

    extra_eas = {int(a, 16) for a in extra_map.get(target, ())}

    parsed_by_ea: dict[int, dict] = {}
    malformed_lines: list[dict] = []
    duplicate_eas: list[dict] = []
    unknown_eas: list[dict] = []
    invalid_names: list[dict] = []
    reserved_prefix_renames: list[dict] = []

    md_files = sorted(rev_dir.glob("*.md"))
    for md_path in md_files:
        text = md_path.read_text(encoding="utf-8")
        for line_no, line in enumerate(text.splitlines(), 1):
            if not line.startswith("- **`0x"):
                continue
            m = ENTRY_RE.match(line)
            if not m:
                malformed_lines.append({
                    "file": md_path.name,
                    "line": line_no,
                    "text": line[:120],
                })
                continue

            ea = int(m.group(1), 16)
            raw_name = m.group(2)
            desc = m.group(3).strip()
            conf = m.group(4)

            if ea in parsed_by_ea:
                duplicate_eas.append({
                    "ea": f"0x{ea:08X}",
                    "first_file": parsed_by_ea[ea]["source_file"],
                    "first_line": parsed_by_ea[ea]["source_line"],
                    "second_file": md_path.name,
                    "second_line": line_no,
                })
                continue

            is_ida_func = ea in ida_funcs_by_ea
            is_extra = ea in extra_eas
            host_ea = None
            host_name = None
            if not is_ida_func:
                for cs, ce, fea, fname in chunk_intervals:
                    if cs <= ea < ce:
                        host_ea = fea
                        host_name = fname
                        break
            if not is_ida_func and not is_extra:
                unknown_eas.append({
                    "ea": f"0x{ea:08X}",
                    "name": raw_name,
                    "file": md_path.name,
                    "line": line_no,
                })

            sanitized_name, is_valid = sanitize_ida_name(raw_name)
            if not is_valid:
                invalid_names.append({
                    "ea": f"0x{ea:08X}",
                    "raw_name": raw_name,
                    "sanitized_name": sanitized_name,
                    "file": md_path.name,
                    "line": line_no,
                })

            is_dummy_placeholder = bool(IDA_DUMMY_NAME_RE.match(sanitized_name))
            # IDA's set_name silently drops real names starting with reserved dummy prefixes
            # (e.g. sub_*, loc_*, word_*) unless prefixed with '_' (matching SN_NODUMMY behavior).
            ida_safe_name = sanitized_name
            if not is_dummy_placeholder and IDA_RESERVED_PREFIX_RE.match(sanitized_name):
                ida_safe_name = "_" + sanitized_name
                reserved_prefix_renames.append({
                    "ea": f"0x{ea:08X}",
                    "raw_name": raw_name,
                    "ida_name": ida_safe_name,
                    "file": md_path.name,
                    "line": line_no,
                })

            parsed_by_ea[ea] = {
                "ea": ea,
                "ea_hex": f"0x{ea:08X}",
                "raw_name": raw_name,
                "sanitized_name": ida_safe_name,
                "final_name": ida_safe_name,
                "is_dummy_placeholder": is_dummy_placeholder,
                "description": desc,
                "confidence": conf,
                "comment": f"{desc} [{conf}]",
                "is_ida_func": is_ida_func,
                "is_extra": is_extra,
                "host_ea": f"0x{host_ea:08X}" if host_ea is not None else None,
                "host_name": host_name,
                "existing_ida_name": existing_by_ea.get(ea),
                "source_file": md_path.name,
                "source_line": line_no,
            }

    # Resolve duplicate names within the target deterministically (sorted by EA)
    by_name: dict[str, list[int]] = collections.defaultdict(list)
    for ea, rec in parsed_by_ea.items():
        by_name[rec["sanitized_name"]].append(ea)

    used_names: set[str] = {nm for nm, eas in by_name.items() if len(eas) == 1}
    duplicate_name_groups: list[dict] = []

    for nm in sorted(by_name):
        eas = sorted(by_name[nm])
        if len(eas) <= 1:
            continue
        resolved_items = []
        for ea in eas:
            cand = f"{nm}_{ea:08X}"
            suffix_idx = 1
            while cand in used_names:
                cand = f"{nm}_{ea:08X}_{suffix_idx}"
                suffix_idx += 1
            used_names.add(cand)
            parsed_by_ea[ea]["final_name"] = cand
            resolved_items.append({
                "ea": f"0x{ea:08X}",
                "final_name": cand,
                "is_extra": parsed_by_ea[ea]["is_extra"],
                "file": parsed_by_ea[ea]["source_file"],
                "line": parsed_by_ea[ea]["source_line"],
            })
        duplicate_name_groups.append({
            "original_name": nm,
            "count": len(eas),
            "entries": resolved_items,
        })

    # Check collisions with existing IDA names (from Phase 1 names.json)
    transfer_collisions: list[dict] = []
    external_collisions: list[dict] = []
    for ea in sorted(parsed_by_ea):
        rec = parsed_by_ea[ea]
        fnm = rec["final_name"]
        if fnm in existing_by_name:
            holder_ea, holder_is_func = existing_by_name[fnm]
            if holder_ea != ea:
                info = {
                    "target_ea": f"0x{ea:08X}",
                    "name": fnm,
                    "holder_ea": f"0x{holder_ea:08X}",
                    "holder_is_func": holder_is_func,
                }
                if holder_ea in parsed_by_ea:
                    info["holder_new_name"] = parsed_by_ea[holder_ea]["final_name"]
                    transfer_collisions.append(info)
                else:
                    external_collisions.append(info)

    # Extra function summary
    extra_in_host = 0
    extra_outside = 0
    extra_already_start = 0
    extra_undocumented = 0
    for ea in sorted(extra_eas):
        if ea not in parsed_by_ea:
            extra_undocumented += 1
            continue
        rec = parsed_by_ea[ea]
        if rec["is_ida_func"]:
            extra_already_start += 1
        elif rec["host_ea"] is not None:
            extra_in_host += 1
        else:
            extra_outside += 1

    entries_sorted = [parsed_by_ea[ea] for ea in sorted(parsed_by_ea)]
    dummy_keep = [
        e["ea_hex"] for e in entries_sorted if IDA_DUMMY_NAME_RE.match(e["final_name"])
    ]

    return {
        "target": target,
        "i64_path": str(dec_dir / f"{target}.i64"),
        "md_file_count": len(md_files),
        "ida_func_count": len(ida_funcs_by_ea),
        "extra_func_count": len(extra_eas),
        "extra_summary": {
            "in_host_func": extra_in_host,
            "outside_func": extra_outside,
            "already_func_start": extra_already_start,
            "undocumented": extra_undocumented,
        },
        "parsed_count": len(entries_sorted),
        "dummy_name_count": len(dummy_keep),
        "malformed_lines": malformed_lines,
        "duplicate_eas": duplicate_eas,
        "unknown_eas": unknown_eas,
        "invalid_names": invalid_names,
        "reserved_prefix_renames": reserved_prefix_renames,
        "duplicate_name_groups": duplicate_name_groups,
        "transfer_collisions": transfer_collisions,
        "external_collisions": external_collisions,
        "entries": entries_sorted,
    }


def print_dry_run_summary(plans: list[dict]) -> None:
    """Print a concise per-target dry-run table plus full details of any issues/duplicates."""
    header = (
        f"{'Target':<18} {'Parsed':>6} {'IDA_Fn':>6} {'Extra':>5} "
        f"{'ExHost':>6} {'DupGrp':>6} {'Inval':>5} {'RsvPfx':>6} {'Malf':>4} "
        f"{'Xfer':>4} {'ExtCol':>6} {'Dummy':>5}"
    )
    print(header)
    print("-" * len(header))

    totals = collections.Counter()
    for p in plans:
        ex = p["extra_summary"]
        print(
            f"{p['target']:<18} {p['parsed_count']:>6} {p['ida_func_count']:>6} "
            f"{p['extra_func_count']:>5} {ex['in_host_func']:>6} "
            f"{len(p['duplicate_name_groups']):>6} {len(p['invalid_names']):>5} "
            f"{len(p['reserved_prefix_renames']):>6} "
            f"{len(p['malformed_lines']):>4} {len(p['transfer_collisions']):>4} "
            f"{len(p['external_collisions']):>6} {p['dummy_name_count']:>5}"
        )
        totals["parsed"] += p["parsed_count"]
        totals["ida_fn"] += p["ida_func_count"]
        totals["extra"] += p["extra_func_count"]
        totals["ex_host"] += ex["in_host_func"]
        totals["dups"] += len(p["duplicate_name_groups"])
        totals["inval"] += len(p["invalid_names"])
        totals["rsvpfx"] += len(p["reserved_prefix_renames"])
        totals["malf"] += len(p["malformed_lines"])
        totals["xfer"] += len(p["transfer_collisions"])
        totals["extcol"] += len(p["external_collisions"])
        totals["dummy"] += p["dummy_name_count"]

    print("-" * len(header))
    print(
        f"{'TOTAL':<18} {totals['parsed']:>6} {totals['ida_fn']:>6} "
        f"{totals['extra']:>5} {totals['ex_host']:>6} "
        f"{totals['dups']:>6} {totals['inval']:>5} "
        f"{totals['rsvpfx']:>6} "
        f"{totals['malf']:>4} {totals['xfer']:>4} "
        f"{totals['extcol']:>6} {totals['dummy']:>5}"
    )

    for p in plans:
        t = p["target"]
        if p["duplicate_name_groups"]:
            print(f"\n[{t}] Duplicate names resolved deterministically ({len(p['duplicate_name_groups'])} groups):")
            for grp in p["duplicate_name_groups"]:
                parts = ", ".join(
                    f"{e['ea']} -> {e['final_name']}" + (" [extra]" if e["is_extra"] else "")
                    for e in grp["entries"]
                )
                print(f"  - {grp['original_name']}: {parts}")
        if p["transfer_collisions"]:
            print(f"\n[{t}] Existing-IDA name transfers handled by pre-pass ({len(p['transfer_collisions'])}):")
            for tc in p["transfer_collisions"]:
                print(
                    f"  - {tc['name']}: currently at {tc['holder_ea']} (becoming {tc['holder_new_name']}), "
                    f"moving to {tc['target_ea']}"
                )
        if p["external_collisions"]:
            print(f"\n[{t}] WARNING External IDA name collisions ({len(p['external_collisions'])}):")
            for ec in p["external_collisions"]:
                print(f"  - {ec['name']} for {ec['target_ea']} already held by non-planned {ec['holder_ea']}")
        if p["reserved_prefix_renames"]:
            print(f"\n[{t}] IDA reserved dummy-prefix names prefixed with '_' ({len(p['reserved_prefix_renames'])}):")
            for rp in p["reserved_prefix_renames"]:
                print(f"  - {rp['ea']} {rp['raw_name']} -> {rp['ida_name']} ({rp['file']}:{rp['line']})")
        if p["invalid_names"]:
            print(f"\n[{t}] WARNING Invalid IDA symbol names sanitized ({len(p['invalid_names'])}):")
            for inv in p["invalid_names"]:
                print(f"  - {inv['ea']} {inv['raw_name']!r} -> {inv['sanitized_name']!r} ({inv['file']}:{inv['line']})")
        if p["malformed_lines"]:
            print(f"\n[{t}] ERROR Malformed markdown entries ({len(p['malformed_lines'])}):")
            for ml in p["malformed_lines"]:
                print(f"  - {ml['file']}:{ml['line']}: {ml['text']}")
        if p["duplicate_eas"]:
            print(f"\n[{t}] ERROR Duplicate addresses in markdown ({len(p['duplicate_eas'])}):")
            for de in p["duplicate_eas"]:
                print(f"  - {de['ea']} in {de['first_file']}:{de['first_line']} and {de['second_file']}:{de['second_line']}")
        if p["unknown_eas"]:
            print(f"\n[{t}] WARNING Addresses not in functions.json or extra_functions.json ({len(p['unknown_eas'])}):")
            for ue in p["unknown_eas"]:
                print(f"  - {ue['ea']} ({ue['name']}) in {ue['file']}:{ue['line']}")


def check_stray_unpacked_files(db_dir: Path) -> list[str]:
    """Return any unpacked IDA temp files (.id0/.id1/.id2/.nam/.til) left in db_dir."""
    return sorted(p.name for ext in UNPACKED_IDA_EXTS for p in db_dir.glob(ext))


def run_ida_apply(
    plan: dict,
    idat_path: Path,
    i64_path: Path,
    report_path: Path,
    log_path: Path,
    backup_dir: Path | None = None,
    skip_extra: bool = False,
) -> dict:
    """Invoke idat.exe on a single .i64 database (never parallel on the same DB) and return its JSON report."""
    if not idat_path.is_file():
        raise FileNotFoundError(f"idat.exe not found at: {idat_path}")
    if not i64_path.is_file():
        raise FileNotFoundError(f"IDA database not found at: {i64_path}")

    pre_stray = check_stray_unpacked_files(i64_path.parent)
    if pre_stray:
        raise RuntimeError(
            f"Refusing to run on {i64_path}: unpacked IDA files already exist in {i64_path.parent}: {pre_stray}"
        )

    backup_file = None
    if backup_dir is not None:
        backup_dir.mkdir(parents=True, exist_ok=True)
        backup_file = backup_dir / f"{i64_path.stem}.i64.bak"
        shutil.copy2(i64_path, backup_file)

    report_path.parent.mkdir(parents=True, exist_ok=True)
    log_path.parent.mkdir(parents=True, exist_ok=True)

    with tempfile.NamedTemporaryFile(
        mode="w", suffix=".json", prefix=f"ida_job_{plan['target']}_", delete=False, encoding="utf-8"
    ) as tf:
        job_path = Path(tf.name)
        job_payload = {
            "target": plan["target"],
            "i64_path": str(i64_path.resolve()),
            "report_path": str(report_path.resolve()),
            "skip_extra": skip_extra,
            "entries": [
                {
                    "ea": e["ea"],
                    "ea_hex": e["ea_hex"],
                    "raw_name": e["raw_name"],
                    "final_name": e["final_name"],
                    "comment": e["comment"],
                    "is_ida_func": e["is_ida_func"],
                    "is_extra": e["is_extra"],
                }
                for e in plan["entries"]
            ],
        }
        json.dump(job_payload, tf, indent=2, ensure_ascii=False)

    env = os.environ.copy()
    env["IDA_APPLY_JOB_JSON"] = str(job_path.resolve())

    # Run with cwd=scripts/ and bare script filename so spaces in workspace path never break IDA's -S parser.
    script_name = Path(__file__).name
    cmd = [
        str(idat_path),
        "-A",
        f"-L{log_path.resolve()}",
        f"-S{script_name}",
        str(i64_path.resolve()),
    ]

    t0 = time.monotonic()
    try:
        proc = subprocess.run(
            cmd,
            cwd=str(Path(__file__).resolve().parent),
            env=env,
            capture_output=True,
            text=True,
            encoding="utf-8",
            errors="replace",
        )
        elapsed = round(time.monotonic() - t0, 2)
    finally:
        if job_path.exists():
            job_path.unlink()

    post_stray = check_stray_unpacked_files(i64_path.parent)

    if proc.returncode != 0:
        log_tail = ""
        if log_path.is_file():
            log_tail = "\n".join(log_path.read_text(encoding="utf-8", errors="replace").splitlines()[-40:])
        raise RuntimeError(
            f"idat.exe failed for {plan['target']} (rc={proc.returncode}, elapsed={elapsed}s)\n"
            f"stdout: {proc.stdout[-500:]}\nstderr: {proc.stderr[-500:]}\nlog tail:\n{log_tail}"
        )

    if not report_path.is_file():
        log_tail = ""
        if log_path.is_file():
            log_tail = "\n".join(log_path.read_text(encoding="utf-8", errors="replace").splitlines()[-40:])
        raise RuntimeError(
            f"idat.exe exited 0 for {plan['target']} but did not produce report {report_path}\n"
            f"log tail:\n{log_tail}"
        )

    report = json.loads(report_path.read_text(encoding="utf-8"))
    report["elapsed_seconds"] = elapsed
    report["idat_returncode"] = proc.returncode
    report["backup_file"] = str(backup_file) if backup_file else None
    report["post_stray_unpacked_files"] = post_stray
    report_path.write_text(json.dumps(report, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
    return report


def cli_main(argv: list[str] | None = None) -> int:
    sys.stdout.reconfigure(encoding="utf-8", errors="replace")

    parser = argparse.ArgumentParser(
        description="Apply Rev Eng function names & repeatable comments to IDA 9.1 .i64 databases."
    )
    mode = parser.add_mutually_exclusive_group(required=True)
    mode.add_argument(
        "--dry-run",
        action="store_true",
        help="Parse, validate, and report stats across targets without launching IDA or mutating .i64 files.",
    )
    mode.add_argument(
        "--apply",
        action="store_true",
        help="Invoke idat.exe sequentially on each target's .i64 to apply names and comments.",
    )
    parser.add_argument(
        "targets",
        nargs="*",
        default=TARGETS,
        help=f"Target names to process (default: all 9: {', '.join(TARGETS)}).",
    )
    parser.add_argument(
        "--idat",
        type=Path,
        default=DEFAULT_IDAT,
        help=f"Path to idat.exe (default: {DEFAULT_IDAT}).",
    )
    parser.add_argument(
        "--i64-override",
        type=Path,
        default=None,
        help="Override .i64 path (only valid when processing a single target; useful for testing on a temp copy).",
    )
    parser.add_argument(
        "--backup-dir",
        type=Path,
        default=None,
        help="Optional directory to copy each .i64 into before --apply mutates it.",
    )
    parser.add_argument(
        "--report-dir",
        type=Path,
        default=None,
        help="Directory to write per-target JSON reports (default: temporary directory unless set).",
    )
    parser.add_argument(
        "--log-dir",
        type=Path,
        default=None,
        help="Directory to keep idat.exe log files (default: temporary directory unless set).",
    )
    parser.add_argument(
        "--skip-extra",
        action="store_true",
        help="Skip addresses from Rev Eng/extra_functions.json during --apply.",
    )
    args = parser.parse_args(argv)

    unknown_targets = [t for t in args.targets if t not in TARGETS]
    if unknown_targets:
        parser.error(f"Unknown target(s): {', '.join(unknown_targets)}. Valid: {', '.join(TARGETS)}")

    if args.i64_override is not None and len(args.targets) != 1:
        parser.error("--i64-override can only be used with a single target.")

    extra_map = json.loads(EXTRA_FUNCS_PATH.read_text(encoding="utf-8"))
    plans = [build_target_plan(t, extra_map) for t in args.targets]

    print_dry_run_summary(plans)

    # Abort before applying if there are malformed entries or duplicate addresses in docs
    hard_errors = sum(len(p["malformed_lines"]) + len(p["duplicate_eas"]) for p in plans)
    if args.dry_run:
        if args.report_dir is not None:
            args.report_dir.mkdir(parents=True, exist_ok=True)
            for p in plans:
                out_json = args.report_dir / f"dry_run_{p['target']}.json"
                # Write summary without dumping all 8528 full descriptions unless needed
                summary_obj = {k: v for k, v in p.items() if k != "entries"}
                out_json.write_text(json.dumps(summary_obj, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
        return 1 if hard_errors else 0

    if hard_errors:
        print(f"\n[ERROR] Aborting --apply due to {hard_errors} malformed/duplicate-EA doc error(s).")
        return 1

    # Sequential execution: one target / one .i64 at a time
    print("\n--- Applying names & comments via IDA Pro 9.1 (sequential) ---")
    temp_ctx = tempfile.TemporaryDirectory(prefix="ida_apply_work_")
    temp_root = Path(temp_ctx.name)
    report_dir = args.report_dir or (temp_root / "reports")
    log_dir = args.log_dir or (temp_root / "logs")

    any_failures = False
    try:
        for plan in plans:
            t = plan["target"]
            i64_path = args.i64_override.resolve() if args.i64_override else Path(plan["i64_path"])
            rep_path = report_dir / f"apply_{t}.json"
            log_path = log_dir / f"idat_{t}.log"

            print(f"[{t}] Running idat.exe on {i64_path} ({plan['parsed_count']} entries)...")
            rep = run_ida_apply(
                plan=plan,
                idat_path=args.idat,
                i64_path=i64_path,
                report_path=rep_path,
                log_path=log_path,
                backup_dir=args.backup_dir,
                skip_extra=args.skip_extra,
            )

            before = rep["before"]
            after = rep["after"]
            counts = rep["counts"]
            stray = rep["post_stray_unpacked_files"]
            print(
                f"[{t}] DONE in {rep['elapsed_seconds']}s: "
                f"named={counts['named_applied']} already={counts['already_named']} "
                f"extra_ok={counts['extra_named_ok']} cmts={counts['comments_applied']} "
                f"collisions={len(rep['collisions'])} failures={len(rep['failures'])} "
                f"funcs={before['func_count']}->{after['func_count']} "
                f"sub_funcs={before['sub_func_count']}->{after['sub_func_count']} "
                f"stray_files={len(stray)}"
            )
            if rep["collisions"]:
                print(f"  Collisions ({len(rep['collisions'])}): {rep['collisions'][:10]}")
            if rep["failures"]:
                any_failures = True
                print(f"  FAILURES ({len(rep['failures'])}): {rep['failures'][:10]}")
            if before["func_count"] != after["func_count"]:
                any_failures = True
                print(f"  ERROR: Function count changed ({before['func_count']} -> {after['func_count']})!")
            if stray:
                any_failures = True
                print(f"  ERROR: Unpacked IDA temp files left behind: {stray}")
    finally:
        temp_ctx.cleanup()

    return 1 if any_failures else 0


# =============================================================================
# IDAPython Worker (executed inside idat.exe)
# =============================================================================


def _ida_collect_stats() -> dict:
    func_eas = list(idautils.Functions())
    sub_count = 0
    for fea in func_eas:
        nm = ida_funcs.get_func_name(fea) or ""
        if IDA_DUMMY_NAME_RE.match(nm):
            sub_count += 1
    return {
        "func_count": len(func_eas),
        "sub_func_count": sub_count,
        "total_names": len(list(idautils.Names())),
    }


def _ida_effective_name(ea: int, is_func_start: bool) -> str:
    if is_func_start:
        return ida_funcs.get_func_name(ea) or ida_name.get_name(ea) or ""
    return ida_name.get_name(ea) or ""


def ida_worker_main() -> None:
    job_path_str = os.environ.get("IDA_APPLY_JOB_JSON")
    if not job_path_str and len(idc.ARGV) >= 2:
        job_path_str = idc.ARGV[1]
    if not job_path_str:
        print("[apply_names_to_ida] ERROR: No IDA_APPLY_JOB_JSON env var or script arg supplied.")
        idc.qexit(2)
        return

    job_path = Path(job_path_str)
    job = json.loads(job_path.read_text(encoding="utf-8"))
    report_path = Path(job["report_path"])
    skip_extra = bool(job.get("skip_extra", False))
    entries = job["entries"]

    ida_auto.auto_wait()
    before_stats = _ida_collect_stats()

    planned_map: dict[int, str] = {}
    for e in entries:
        if skip_extra and e["is_extra"]:
            continue
        planned_map[int(e["ea"])] = e["final_name"]

    # Pre-pass: clear any transfer/swap collisions where another planned EA currently owns a target name.
    transfers_cleared: list[dict] = []
    for ea, desired in sorted(planned_map.items()):
        holder = ida_name.get_name_ea(ida_idaapi.BADADDR, desired)
        if holder != ida_idaapi.BADADDR and holder != ea and holder in planned_map:
            tmp_name = f"__tmp_apply_{holder:08X}"
            if ida_name.set_name(holder, tmp_name, ida_name.SN_NOCHECK | ida_name.SN_NOWARN):
                transfers_cleared.append({
                    "holder_ea": f"0x{holder:08X}",
                    "old_name": desired,
                    "tmp_name": tmp_name,
                    "new_owner_ea": f"0x{ea:08X}",
                })

    counts = {
        "total_entries": len(entries),
        "skipped_extra": 0,
        "named_applied": 0,
        "already_named": 0,
        "extra_named_ok": 0,
        "comments_applied": 0,
        "func_comments": 0,
        "addr_comments": 0,
        "verified_name_ok": 0,
        "verified_cmt_ok": 0,
    }
    collisions: list[dict] = []
    failures: list[dict] = []
    applied_records: list[dict] = []

    name_flags = ida_name.SN_CHECK | ida_name.SN_NOWARN | getattr(ida_name, "SN_NODUMMY", 0)

    for e in entries:
        ea = int(e["ea"])
        desired = e["final_name"]
        comment = e["comment"]
        is_extra = bool(e["is_extra"])

        if skip_extra and is_extra:
            counts["skipped_extra"] += 1
            continue

        f = ida_funcs.get_func(ea)
        is_func_start = (f is not None and f.start_ea == ea)
        is_head = bool(ida_bytes.is_head(ida_bytes.get_flags(ea)))

        if not is_head:
            failures.append({
                "ea": f"0x{ea:08X}",
                "desired_name": desired,
                "is_extra": is_extra,
                "reason": "address is not an item head in IDA (mid-instruction or mid-data)",
            })
            continue

        # 1. Apply name (never call add_func on extra_functions inside host functions)
        cur_name = _ida_effective_name(ea, is_func_start)
        applied_name = desired
        name_ok = False

        if cur_name == desired:
            name_ok = True
            counts["already_named"] += 1
        elif IDA_DUMMY_NAME_RE.match(desired) and cur_name.lower() == desired.lower():
            # Keep IDA's auto-generated dummy name (e.g., sub_FFF09C29) without fighting SN_CHECK
            name_ok = True
            applied_name = cur_name
            counts["already_named"] += 1
        else:
            ok = ida_name.set_name(ea, desired, name_flags)
            if ok:
                name_ok = True
                # If IDA's SN_NODUMMY prepended '_' for an unexpected reserved prefix, record actual name
                actual_after = _ida_effective_name(ea, is_func_start)
                if actual_after == "_" + desired:
                    applied_name = actual_after
                counts["named_applied"] += 1
            else:
                # Collision fallback: append _<ADDR> if another address owns desired
                holder = ida_name.get_name_ea(ida_idaapi.BADADDR, desired)
                fallback = f"{desired}_{ea:08X}"
                ok_fb = ida_name.set_name(ea, fallback, name_flags)
                if ok_fb:
                    name_ok = True
                    applied_name = fallback
                    counts["named_applied"] += 1
                    collisions.append({
                        "ea": f"0x{ea:08X}",
                        "desired_name": desired,
                        "applied_name": fallback,
                        "holder_ea": f"0x{holder:08X}" if holder != ida_idaapi.BADADDR else None,
                    })
                else:
                    failures.append({
                        "ea": f"0x{ea:08X}",
                        "desired_name": desired,
                        "is_extra": is_extra,
                        "is_func_start": is_func_start,
                        "cur_name": cur_name,
                        "holder_ea": f"0x{holder:08X}" if holder != ida_idaapi.BADADDR else None,
                        "reason": "ida_name.set_name failed for both desired and fallback name",
                    })

        if name_ok and is_extra:
            counts["extra_named_ok"] += 1

        # 2. Apply repeatable comment:
        #    - Function starts get a repeatable function comment (idc.set_func_cmt(..., 1)).
        #    - Extra functions inside a host function MUST get a repeatable address comment
        #      (idc.set_cmt(..., 1)) so they never overwrite the host function's comment!
        if is_func_start:
            cmt_ok = bool(idc.set_func_cmt(ea, comment, 1))
            if cmt_ok:
                counts["comments_applied"] += 1
                counts["func_comments"] += 1
        else:
            cmt_ok = bool(idc.set_cmt(ea, comment, 1))
            if cmt_ok:
                counts["comments_applied"] += 1
                counts["addr_comments"] += 1

        if not cmt_ok:
            failures.append({
                "ea": f"0x{ea:08X}",
                "desired_name": desired,
                "is_extra": is_extra,
                "is_func_start": is_func_start,
                "reason": "failed to set repeatable comment",
            })

        applied_records.append({
            "ea": ea,
            "is_func_start": is_func_start,
            "expected_name": applied_name,
            "expected_comment": comment,
            "name_ok": name_ok,
        })

    # Verification pass directly against the live IDB
    verify_mismatches: list[dict] = []
    for rec in applied_records:
        ea = rec["ea"]
        is_fs = rec["is_func_start"]
        actual_name = _ida_effective_name(ea, is_fs)
        actual_cmt = (idc.get_func_cmt(ea, 1) if is_fs else idc.get_cmt(ea, 1)) or ""

        if rec["name_ok"]:
            if actual_name == rec["expected_name"]:
                counts["verified_name_ok"] += 1
            else:
                verify_mismatches.append({
                    "ea": f"0x{ea:08X}",
                    "field": "name",
                    "expected": rec["expected_name"],
                    "actual": actual_name,
                })

        if actual_cmt == rec["expected_comment"]:
            counts["verified_cmt_ok"] += 1
        else:
            verify_mismatches.append({
                "ea": f"0x{ea:08X}",
                "field": "comment",
                "expected": rec["expected_comment"][:120],
                "actual": actual_cmt[:120],
            })

    if verify_mismatches:
        failures.extend(verify_mismatches)

    ida_auto.auto_wait()
    after_stats = _ida_collect_stats()

    # Explicitly flush/save the .i64 database before qexit(0)
    idb_path = idc.get_idb_path()
    save_ok = bool(ida_loader.save_database(idb_path, 0))

    report = {
        "target": job["target"],
        "i64_path": job["i64_path"],
        "idb_path_runtime": idb_path,
        "save_ok": save_ok,
        "before": before_stats,
        "after": after_stats,
        "counts": counts,
        "transfers_cleared": transfers_cleared,
        "collisions": collisions,
        "failures": failures,
    }
    report_path.parent.mkdir(parents=True, exist_ok=True)
    report_path.write_text(json.dumps(report, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")

    print(
        f"[apply_names_to_ida] {job['target']}: save_ok={save_ok} "
        f"named={counts['named_applied']} already={counts['already_named']} "
        f"cmts={counts['comments_applied']} failures={len(failures)}"
    )
    idc.qexit(0 if save_ok else 1)


if __name__ == "__main__":
    if IN_IDA:
        try:
            ida_worker_main()
        except Exception as exc:
            import traceback

            traceback.print_exc()
            print(f"[apply_names_to_ida] FATAL: {exc}")
            idc.qexit(1)
    else:
        sys.exit(cli_main())
