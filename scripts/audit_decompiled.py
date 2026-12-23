#!/usr/bin/env python3
r"""
Phase 1 Verification Audit for decompiled/
Checks every target's databases, flat listings, per-function disassembly,
xrefs, callgraphs, strings, pseudocode, and header consistency.
"""

import hashlib
import json
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
DECOMPILED = ROOT / "decompiled"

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

REQUIRED_FILES = [
    "summary.json",
    "segments.json",
    "functions.json",
    "functions.md",
    "xrefs_all.json",
    "callgraph.json",
    "callgraph.dot",
    "strings.json",
    "names.json",
]


def main():
    # Verify Firm/ untouched
    exe = ROOT / "Firm" / "7100_fu_release_e5.exe"
    exe_sha = hashlib.sha256(exe.read_bytes()).hexdigest()
    assert exe_sha == "afd492855d6909f1186803b5bdbb742408ade6308223ec60e6a4bd2f6ee924d1", "Firm exe changed!"
    print(f"[OK] Firm\\7100_fu_release_e5.exe untouched (SHA-256={exe_sha[:16]}...)\n")

    totals = {
        "functions": 0,
        "instructions": 0,
        "code_bytes": 0,
        "xrefs": 0,
        "code_xrefs": 0,
        "data_xrefs": 0,
        "callgraph_edges": 0,
        "strings": 0,
        "hexrays": 0,
        "orphans": 0,
    }
    issues = []

    print(
        f"{'Target':<18} {'Proc':<10} {'Funcs':>6} {'Insns':>8} {'CodeB':>8} "
        f"{'Xrefs':>7} {'Edges':>6} {'Strs':>5} {'HexC':>5} {'Orph':>4} {'ASM_MB':>7}"
    )
    print("-" * 98)

    for t in TARGETS:
        tdir = DECOMPILED / t
        if not tdir.is_dir():
            issues.append(f"MISSING DIR: {tdir}")
            continue

        # Check required files
        for rf in REQUIRED_FILES:
            if not (tdir / rf).is_file():
                issues.append(f"{t}: missing {rf}")

        i64 = tdir / f"{t}.i64"
        asm = tdir / f"{t}.asm"
        if not i64.is_file():
            issues.append(f"{t}: missing {i64.name}")
        if not asm.is_file():
            issues.append(f"{t}: missing {asm.name}")

        # Check for stray .asm or unpacked IDB files
        stray_asm = [p.name for p in tdir.glob("*.asm") if p.name != f"{t}.asm"]
        if stray_asm:
            issues.append(f"{t}: stray .asm files: {stray_asm}")
        stray_idb = [p.name for ext in ("*.id0", "*.id1", "*.id2", "*.nam", "*.til") for p in tdir.glob(ext)]
        if stray_idb:
            issues.append(f"{t}: unpacked IDA temp files: {stray_idb}")

        # Read summary
        summary = json.loads((tdir / "summary.json").read_text(encoding="utf-8"))
        if summary.get("flat_asm_file") != f"{t}.asm":
            issues.append(f"{t}: summary.flat_asm_file={summary.get('flat_asm_file')!r} != {t}.asm")

        # Check functions.md header
        fmd_path = tdir / "functions.md"
        fmd_text = fmd_path.read_text(encoding="utf-8")
        expected_prefix = f"# {t} — Function Directory"
        if not fmd_text.startswith(expected_prefix):
            first_line = fmd_text.splitlines()[0] if fmd_text else ""
            issues.append(f"{t}: functions.md header mismatch: {first_line!r}")

        # Check functions/ count
        f_files = list((tdir / "functions").glob("*.asm"))
        fcnt = summary["function_count"]
        if len(f_files) != fcnt:
            issues.append(f"{t}: functions/*.asm count {len(f_files)} != function_count {fcnt}")

        # Check pseudocode if hexrays_available
        hcnt = summary.get("hexrays_decompiled_functions", 0)
        if summary.get("hexrays_available"):
            pdir = tdir / "pseudocode"
            c_files = [p for p in pdir.glob("*.c") if not p.name.endswith("_all.c")]
            all_c = pdir / f"{t}_all.c"
            if len(c_files) != hcnt:
                issues.append(f"{t}: pseudocode/*.c count {len(c_files)} != {hcnt}")
            if not all_c.is_file():
                issues.append(f"{t}: missing {all_c.name}")

        asm_mb = (asm.stat().st_size / (1024 * 1024)) if asm.is_file() else 0.0
        print(
            f"{t:<18} {summary['ida_processor']:<10} {fcnt:>6} {summary['instruction_count']:>8} "
            f"{summary['code_bytes']:>8} {summary['total_xrefs']:>7} {summary['callgraph_edges']:>6} "
            f"{summary['string_count']:>5} {hcnt:>5} {summary['orphan_code_instructions']:>4} {asm_mb:>7.2f}"
        )

        totals["functions"] += fcnt
        totals["instructions"] += summary["instruction_count"]
        totals["code_bytes"] += summary["code_bytes"]
        totals["xrefs"] += summary["total_xrefs"]
        totals["code_xrefs"] += summary["code_xrefs"]
        totals["data_xrefs"] += summary["data_xrefs"]
        totals["callgraph_edges"] += summary["callgraph_edges"]
        totals["strings"] += summary["string_count"]
        totals["hexrays"] += hcnt
        totals["orphans"] += summary["orphan_code_instructions"]

    print("-" * 98)
    print(
        f"{'TOTAL (9 targets)':<29} {totals['functions']:>6} {totals['instructions']:>8} "
        f"{totals['code_bytes']:>8} {totals['xrefs']:>7} {totals['callgraph_edges']:>6} "
        f"{totals['strings']:>5} {totals['hexrays']:>5} {totals['orphans']:>4}"
    )
    print(f"\nCode Xrefs: {totals['code_xrefs']:,} | Data Xrefs: {totals['data_xrefs']:,}")

    if issues:
        print(f"\n[!] {len(issues)} issue(s) found:")
        for iss in issues:
            print(f"  - {iss}")
    else:
        print("\n[OK] ALL 9 TARGETS PASSED EVERY AUDIT CHECK WITH ZERO ISSUES!")


if __name__ == "__main__":
    main()
