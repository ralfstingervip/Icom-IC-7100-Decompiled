#!/usr/bin/env python3
"""
Apply collision-free RAM, MMIO, and ROM global symbol names and repeatable comments
from Rev Eng/headers/symbols.json into the IDA Professional 9.1 databases under
decompiled/<target>/<target>.i64.

Safety guarantees:
  - NEVER modifies any existing function start, function name, code instruction, or
    function boundary (verifies func_count and sub_func_count remain unchanged).
  - Gracefully skips addresses outside IDA segments (e.g. main_cpu external RAM 0x07000000)
    or mid-item initialized ROM data, while safely splitting collapsed BSS/RAM/MMIO
    byte arrays so RAM/MMIO globals become proper named heads.
  - Verifies live readback of every applied name and comment, saves cleanly with zero
    stray unpacked (.id0/.id1/.id2/.nam/.til) files, and writes a JSON verification report.

Usage:
  py -3.14 scripts/apply_globals_to_ida.py --dry-run [target ...]
  py -3.14 scripts/apply_globals_to_ida.py --apply [target ...]
  py -3.14 scripts/apply_globals_to_ida.py --apply main_loader --i64-override path/to/copy.i64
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
    import ida_segment
    import idautils
    import idc

    IN_IDA = True
except ImportError:
    IN_IDA = False


ROOT = Path(__file__).resolve().parents[1]
DECOMPILED_DIR = ROOT / "decompiled"
SYMBOLS_JSON_PATH = ROOT / "Rev Eng" / "headers" / "symbols.json"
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

IDA_DUMMY_NAME_RE = re.compile(
    r"^(?:sub|nullsub|loc|locret|unk|off|byte|word|dword|qword|asc|stru|algn|def|jpt)_[0-9A-Fa-f]+$"
)
UNPACKED_IDA_EXTS = ("*.id0", "*.id1", "*.id2", "*.nam", "*.til")


def check_stray_unpacked_files(db_dir: Path) -> list[str]:
    return sorted(p.name for ext in UNPACKED_IDA_EXTS for p in db_dir.glob(ext))


def build_global_plan(target: str, symbols_data: dict) -> dict:
    td = symbols_data["targets"][target]
    globals_all = td["globals"]
    in_seg = [g for g in globals_all if g["in_ida_segments"]]
    out_seg = [g for g in globals_all if not g["in_ida_segments"]]
    doc_in_seg = [g for g in in_seg if g["source_kind"] == "doc"]
    hw_in_seg = [g for g in in_seg if g["source_kind"] == "ida_hw"]

    return {
        "target": target,
        "i64_path": str(DECOMPILED_DIR / target / f"{target}.i64"),
        "total_globals": len(globals_all),
        "in_seg_count": len(in_seg),
        "out_seg_count": len(out_seg),
        "doc_in_seg_count": len(doc_in_seg),
        "hw_in_seg_count": len(hw_in_seg),
        "entries": [
            {
                "ea": g["ea_int"],
                "ea_hex": g["ea"],
                "name": g["name"],
                "region": g["region"],
                "source_kind": g["source_kind"],
                "description": g["description"],
                "source": g["source"],
            }
            for g in in_seg
        ],
    }


def print_dry_run_summary(plans: list[dict]) -> None:
    hdr = f"{'Target':<18} {'Total':>6} {'InSeg':>6} {'OutSeg':>6} {'DocIn':>6} {'HW_In':>6}"
    print(hdr)
    print("-" * len(hdr))
    tot = collections.Counter()
    for p in plans:
        print(
            f"{p['target']:<18} {p['total_globals']:>6} {p['in_seg_count']:>6} "
            f"{p['out_seg_count']:>6} {p['doc_in_seg_count']:>6} {p['hw_in_seg_count']:>6}"
        )
        tot["total"] += p["total_globals"]
        tot["in_seg"] += p["in_seg_count"]
        tot["out_seg"] += p["out_seg_count"]
        tot["doc"] += p["doc_in_seg_count"]
        tot["hw"] += p["hw_in_seg_count"]
    print("-" * len(hdr))
    print(
        f"{'TOTAL':<18} {tot['total']:>6} {tot['in_seg']:>6} "
        f"{tot['out_seg']:>6} {tot['doc']:>6} {tot['hw']:>6}"
    )


def run_ida_apply(
    plan: dict,
    idat_path: Path,
    i64_path: Path,
    report_path: Path,
    log_path: Path,
    backup_dir: Path | None = None,
) -> dict:
    if not idat_path.is_file():
        raise FileNotFoundError(f"idat.exe not found at: {idat_path}")
    if not i64_path.is_file():
        raise FileNotFoundError(f"IDA database not found at: {i64_path}")

    pre_stray = check_stray_unpacked_files(i64_path.parent)
    if pre_stray:
        raise RuntimeError(f"Unpacked IDA files already exist in {i64_path.parent}: {pre_stray}")

    backup_file = None
    if backup_dir is not None:
        backup_dir.mkdir(parents=True, exist_ok=True)
        backup_file = backup_dir / f"{i64_path.stem}.i64.bak"
        shutil.copy2(i64_path, backup_file)

    report_path.parent.mkdir(parents=True, exist_ok=True)
    log_path.parent.mkdir(parents=True, exist_ok=True)

    with tempfile.NamedTemporaryFile(
        mode="w", suffix=".json", prefix=f"ida_glob_{plan['target']}_", delete=False, encoding="utf-8"
    ) as tf:
        job_path = Path(tf.name)
        json.dump(
            {
                "target": plan["target"],
                "i64_path": str(i64_path.resolve()),
                "report_path": str(report_path.resolve()),
                "entries": plan["entries"],
            },
            tf,
            indent=2,
            ensure_ascii=False,
        )

    env = os.environ.copy()
    env["IDA_APPLY_GLOBALS_JOB_JSON"] = str(job_path.resolve())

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

    if proc.returncode != 0 or not report_path.is_file():
        log_tail = ""
        if log_path.is_file():
            log_tail = "\n".join(log_path.read_text(encoding="utf-8", errors="replace").splitlines()[-40:])
        raise RuntimeError(
            f"idat.exe failed for {plan['target']} (rc={proc.returncode}, elapsed={elapsed}s)\n"
            f"stdout: {proc.stdout[-500:]}\nstderr: {proc.stderr[-500:]}\nlog tail:\n{log_tail}"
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
        description="Apply documented RAM/MMIO/ROM global names & repeatable comments to IDA 9.1 .i64 databases."
    )
    mode = parser.add_mutually_exclusive_group(required=True)
    mode.add_argument("--dry-run", action="store_true", help="Report global counts without touching IDA databases.")
    mode.add_argument("--apply", action="store_true", help="Apply globals sequentially to .i64 databases via idat.exe.")
    parser.add_argument("targets", nargs="*", default=TARGETS, help="Target names (default: all 9).")
    parser.add_argument("--symbols", type=Path, default=SYMBOLS_JSON_PATH, help="Path to symbols.json.")
    parser.add_argument("--idat", type=Path, default=DEFAULT_IDAT, help="Path to idat.exe.")
    parser.add_argument("--i64-override", type=Path, default=None, help="Override .i64 path (single target only).")
    parser.add_argument("--backup-dir", type=Path, default=None, help="Optional backup directory before --apply.")
    parser.add_argument("--report-dir", type=Path, default=None, help="Optional directory to keep JSON reports.")
    parser.add_argument("--log-dir", type=Path, default=None, help="Optional directory to keep idat.exe logs.")
    args = parser.parse_args(argv)

    unknown = [t for t in args.targets if t not in TARGETS]
    if unknown:
        parser.error(f"Unknown target(s): {', '.join(unknown)}")
    if args.i64_override is not None and len(args.targets) != 1:
        parser.error("--i64-override can only be used with a single target.")

    symbols_data = json.loads(args.symbols.read_text(encoding="utf-8"))
    plans = [build_global_plan(t, symbols_data) for t in args.targets]
    print_dry_run_summary(plans)

    if args.dry_run:
        return 0

    print("\n--- Applying global/MMIO/ROM names & comments via IDA Pro 9.1 (sequential) ---")
    temp_ctx = tempfile.TemporaryDirectory(prefix="ida_glob_work_")
    temp_root = Path(temp_ctx.name)
    report_dir = args.report_dir or (temp_root / "reports")
    log_dir = args.log_dir or (temp_root / "logs")

    any_failures = False
    try:
        for plan in plans:
            t = plan["target"]
            i64_path = args.i64_override.resolve() if args.i64_override else Path(plan["i64_path"])
            rep_path = report_dir / f"apply_globals_{t}.json"
            log_path = log_dir / f"idat_globals_{t}.log"

            print(f"[{t}] Running idat.exe on {i64_path} ({plan['in_seg_count']} in-segment globals)...")
            rep = run_ida_apply(
                plan=plan,
                idat_path=args.idat,
                i64_path=i64_path,
                report_path=rep_path,
                log_path=log_path,
                backup_dir=args.backup_dir,
            )
            c = rep["counts"]
            b, a = rep["before"], rep["after"]
            stray = rep["post_stray_unpacked_files"]
            print(
                f"[{t}] DONE in {rep['elapsed_seconds']}s: "
                f"named={c['named_applied']} already={c['already_named']} "
                f"arrays_split={c['arrays_split']} cmts={c['comments_applied']} "
                f"skip_func={c['skipped_in_func']} skip_code={c['skipped_is_code']} "
                f"skip_nonhead={c['skipped_non_head']} collisions={len(rep['collisions'])} "
                f"failures={len(rep['failures'])} funcs={b['func_count']}->{a['func_count']} "
                f"sub_funcs={b['sub_func_count']}->{a['sub_func_count']} stray={len(stray)}"
            )
            if rep["failures"]:
                any_failures = True
                print(f"  FAILURES ({len(rep['failures'])}): {rep['failures'][:10]}")
            if b["func_count"] != a["func_count"] or b["sub_func_count"] != a["sub_func_count"]:
                any_failures = True
                print(f"  ERROR: Function stats changed! {b} -> {a}")
            if stray:
                any_failures = True
                print(f"  ERROR: Stray unpacked IDA files: {stray}")
    finally:
        temp_ctx.cleanup()

    return 1 if any_failures else 0


# =============================================================================
# IDAPython Worker (executed inside idat.exe)
# =============================================================================


def _ida_collect_stats() -> dict:
    func_eas = list(idautils.Functions())
    sub_count = sum(1 for fea in func_eas if IDA_DUMMY_NAME_RE.match(ida_funcs.get_func_name(fea) or ""))
    return {
        "func_count": len(func_eas),
        "sub_func_count": sub_count,
        "total_names": len(list(idautils.Names())),
    }


def _try_split_collapsed_byte_array(ea: int, region: str) -> bool:
    """
    If `ea` lies inside a collapsed uninitialized/BSS/RAM/MMIO byte array (`db N dup(?)`),
    cleanly split the byte array at `ea` while preserving any existing name/comment on `head`.
    Never touches code items or multi-byte structured/string items in ROM.
    """
    head = ida_bytes.get_item_head(ea)
    if head == ida_idaapi.BADADDR or head == ea:
        return not bool(ida_bytes.is_tail(ida_bytes.get_flags(ea)))

    hflags = ida_bytes.get_flags(head)
    hsize = ida_bytes.get_item_size(head)
    if hsize <= 1 or head + hsize <= ea:
        return False

    # Only split plain byte arrays (FF_BYTE, never strings/words/dwords/structs/code)
    if not ida_bytes.is_byte(hflags) or ida_bytes.is_strlit(hflags) or ida_bytes.is_code(hflags):
        return False

    # Preserve existing head name and repeatable comment before splitting
    head_name = ida_name.get_name(head) or ""
    head_rcmt = idc.get_cmt(head, 1) or ""
    head_cmt = idc.get_cmt(head, 0) or ""

    ida_bytes.del_items(head, ida_bytes.DELIT_SIMPLE, hsize)
    if ea > head:
        ida_bytes.create_byte(head, ea - head)
    ida_bytes.create_byte(ea, 1)
    tail_len = (head + hsize) - (ea + 1)
    if tail_len > 0:
        ida_bytes.create_byte(ea + 1, tail_len)

    if head_name and not IDA_DUMMY_NAME_RE.match(head_name):
        if ida_name.get_name(head) != head_name:
            ida_name.set_name(head, head_name, ida_name.SN_NOCHECK | ida_name.SN_NOWARN)
    if head_rcmt and not idc.get_cmt(head, 1):
        idc.set_cmt(head, head_rcmt, 1)
    if head_cmt and not idc.get_cmt(head, 0):
        idc.set_cmt(head, head_cmt, 0)

    return not bool(ida_bytes.is_tail(ida_bytes.get_flags(ea)))


def ida_worker_main() -> None:
    job_path_str = os.environ.get("IDA_APPLY_GLOBALS_JOB_JSON")
    if not job_path_str and len(idc.ARGV) >= 2:
        job_path_str = idc.ARGV[1]
    if not job_path_str:
        print("[apply_globals_to_ida] ERROR: No IDA_APPLY_GLOBALS_JOB_JSON env var supplied.")
        idc.qexit(2)
        return

    job = json.loads(Path(job_path_str).read_text(encoding="utf-8"))
    report_path = Path(job["report_path"])
    entries = job["entries"]

    ida_auto.auto_wait()
    before_stats = _ida_collect_stats()

    counts = {
        "total_entries": len(entries),
        "named_applied": 0,
        "already_named": 0,
        "arrays_split": 0,
        "comments_applied": 0,
        "skipped_outside_seg": 0,
        "skipped_in_func": 0,
        "skipped_is_code": 0,
        "skipped_non_head": 0,
        "verified_name_ok": 0,
        "verified_cmt_ok": 0,
    }
    collisions: list[dict] = []
    failures: list[dict] = []
    skipped_details: list[dict] = []
    applied_records: list[dict] = []

    name_flags = ida_name.SN_CHECK | ida_name.SN_NOWARN | getattr(ida_name, "SN_NODUMMY", 0)

    for e in entries:
        ea = int(e["ea"])
        desired = e["name"]
        region = e["region"]
        source_kind = e["source_kind"]
        comment = e["description"]

        if ida_segment.getseg(ea) is None:
            counts["skipped_outside_seg"] += 1
            continue

        # Hard safety guard: NEVER touch anything inside a function or marked as code
        if ida_funcs.get_func(ea) is not None:
            counts["skipped_in_func"] += 1
            skipped_details.append({"ea": f"0x{ea:08X}", "name": desired, "reason": "in_func"})
            continue

        flags = ida_bytes.get_flags(ea)
        if ida_bytes.is_code(flags):
            counts["skipped_is_code"] += 1
            skipped_details.append({"ea": f"0x{ea:08X}", "name": desired, "reason": "is_code"})
            continue

        if ida_bytes.is_tail(flags):
            if _try_split_collapsed_byte_array(ea, region):
                counts["arrays_split"] += 1
            else:
                counts["skipped_non_head"] += 1
                skipped_details.append({"ea": f"0x{ea:08X}", "name": desired, "reason": "tail_of_item"})
                continue

        cur_name = ida_name.get_name(ea) or ""
        applied_name = desired
        name_ok = False

        if cur_name == desired:
            name_ok = True
            counts["already_named"] += 1
        elif source_kind == "ida_hw" and cur_name and not IDA_DUMMY_NAME_RE.match(cur_name):
            # Already has a curated HW name in IDA; leave untouched
            name_ok = True
            applied_name = cur_name
            counts["already_named"] += 1
        else:
            # Check if another address already owns `desired`
            holder = ida_name.get_name_ea(ida_idaapi.BADADDR, desired)
            if holder != ida_idaapi.BADADDR and holder != ea:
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
                        "holder_ea": f"0x{holder:08X}",
                    })
                else:
                    failures.append({
                        "ea": f"0x{ea:08X}",
                        "desired_name": desired,
                        "holder_ea": f"0x{holder:08X}",
                        "reason": "collision fallback set_name failed",
                    })
            else:
                ok = ida_name.set_name(ea, desired, name_flags)
                if ok:
                    name_ok = True
                    actual_after = ida_name.get_name(ea) or ""
                    if actual_after == "_" + desired:
                        applied_name = actual_after
                    counts["named_applied"] += 1
                else:
                    failures.append({
                        "ea": f"0x{ea:08X}",
                        "desired_name": desired,
                        "cur_name": cur_name,
                        "reason": "ida_name.set_name failed",
                    })

        # Set repeatable comment for documented globals (and for HW MMIO if no comment yet)
        want_cmt = (source_kind == "doc") or (not idc.get_cmt(ea, 1))
        cmt_ok = True
        if want_cmt and comment:
            cmt_ok = bool(idc.set_cmt(ea, comment, 1))
            if cmt_ok:
                counts["comments_applied"] += 1
            else:
                failures.append({
                    "ea": f"0x{ea:08X}",
                    "desired_name": desired,
                    "reason": "idc.set_cmt failed",
                })

        applied_records.append({
            "ea": ea,
            "expected_name": applied_name,
            "expected_cmt": comment if (want_cmt and comment) else None,
            "name_ok": name_ok,
        })

    # Live readback verification
    for rec in applied_records:
        ea = rec["ea"]
        actual_name = ida_name.get_name(ea) or ""
        if rec["name_ok"]:
            if actual_name == rec["expected_name"]:
                counts["verified_name_ok"] += 1
            else:
                failures.append({
                    "ea": f"0x{ea:08X}",
                    "field": "name",
                    "expected": rec["expected_name"],
                    "actual": actual_name,
                })
        if rec["expected_cmt"] is not None:
            actual_cmt = idc.get_cmt(ea, 1) or ""
            if actual_cmt == rec["expected_cmt"]:
                counts["verified_cmt_ok"] += 1
            else:
                failures.append({
                    "ea": f"0x{ea:08X}",
                    "field": "comment",
                    "expected": rec["expected_cmt"][:120],
                    "actual": actual_cmt[:120],
                })

    ida_auto.auto_wait()
    after_stats = _ida_collect_stats()

    idb_path = idc.get_idb_path()
    save_ok = bool(ida_loader.save_database(idb_path, 0))

    report = {
        "target": job["target"],
        "i64_path": job["i64_path"],
        "save_ok": save_ok,
        "before": before_stats,
        "after": after_stats,
        "counts": counts,
        "collisions": collisions,
        "failures": failures,
        "skipped_samples": skipped_details[:30],
    }
    report_path.parent.mkdir(parents=True, exist_ok=True)
    report_path.write_text(json.dumps(report, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
    idc.qexit(0 if save_ok else 1)


if __name__ == "__main__":
    if IN_IDA:
        try:
            ida_worker_main()
        except Exception as exc:
            import traceback

            traceback.print_exc()
            print(f"[apply_globals_to_ida] FATAL: {exc}")
            idc.qexit(1)
    else:
        sys.exit(cli_main())
