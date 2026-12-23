#!/usr/bin/env python3
"""
Propagate verified function names, one-line descriptions, and global/MMIO/ROM
symbols from Rev Eng/<target>/*.md and Rev Eng/headers/symbols.json into:

  1. Readable named C pseudocode under Rev Eng/pseudocode_named/<target>/
     for the 7 non-C55x targets:
       main_cpu, main_loader, controller_cpu, controller_loader,
       sub_cpu, sub_loader, if_dsp
     (Never touches dv_dsp / dv_dsp_boot or original Rev Eng/pseudocode/.)

  2. Named callgraphs under Rev Eng/callgraphs/<target>_callgraph.json for all
     9 targets plus Rev Eng/callgraphs/README.md with hub analysis & stats.

Usage:
  py -3.14 scripts/propagate_names_to_pseudocode.py
  py -3.14 scripts/propagate_names_to_pseudocode.py --targets main_cpu if_dsp
  py -3.14 scripts/propagate_names_to_pseudocode.py --callgraphs-only
  py -3.14 scripts/propagate_names_to_pseudocode.py --require-symbols
"""

from __future__ import annotations

import argparse
import collections
import json
import re
import sys
from pathlib import Path


ROOT = Path(__file__).resolve().parents[1]
REV_ENG_DIR = ROOT / "Rev Eng"
DECOMPILED_DIR = ROOT / "decompiled"
PSEUDOCODE_SRC_DIR = REV_ENG_DIR / "pseudocode"
PSEUDOCODE_DST_DIR = REV_ENG_DIR / "pseudocode_named"
CALLGRAPHS_DIR = REV_ENG_DIR / "callgraphs"
EXTRA_FUNCS_PATH = REV_ENG_DIR / "extra_functions.json"
DEFAULT_SYMBOLS_PATH = REV_ENG_DIR / "headers" / "symbols.json"

ALL_TARGETS = [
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

PSEUDOCODE_TARGETS = [
    "main_cpu",
    "main_loader",
    "controller_cpu",
    "controller_loader",
    "sub_cpu",
    "sub_loader",
    "if_dsp",
]

# Exact patterns synced with scripts/apply_names_to_ida.py and scripts/measure_decompiled.py
ENTRY_RE = re.compile(
    r"^- \*\*`(0x[0-9A-Fa-f]{1,8})`\*\* `([^`]+)` (?:\(`[^`]+`\) )?[-\u2013\u2014]+ (.+?) \[(high|med|low)\]\s*$"
)
VALID_C_IDENT_RE = re.compile(r"^[A-Za-z_][A-Za-z0-9_]*$")
VALID_IDA_NAME_RE = re.compile(r"^[A-Za-z_?][A-Za-z0-9_?]*$")
IDA_DUMMY_NAME_RE = re.compile(
    r"^(?:sub|nullsub|loc|locret|unk|off|byte|word|dword|qword|asc|stru|algn|def|jpt)_[0-9A-Fa-f]+$"
)
IDA_RESERVED_PREFIX_RE = re.compile(
    r"^(?:sub|loc|locret|unk|off|byte|word|dword|qword|asc|stru|algn|def|jpt|flt|dbl|tbyte|packreal|oword|ymmword|zmmword|seg)_"
)

C_KEYWORDS = frozenset({
    "auto", "break", "case", "char", "const", "continue", "default", "do",
    "double", "else", "enum", "extern", "float", "for", "goto", "if",
    "inline", "int", "long", "register", "restrict", "return", "short",
    "signed", "sizeof", "static", "struct", "switch", "typedef", "union",
    "unsigned", "void", "volatile", "while", "bool", "true", "false",
    "uint", "uchar", "ushort", "ulong", "byte", "word", "dword", "qword",
    "undefined", "undefined1", "undefined2", "undefined4", "undefined8",
    "__int8", "__int16", "__int32", "__int64", "__fastcall", "__noreturn",
    "__cdecl", "__stdcall", "_BYTE", "_WORD", "_DWORD", "_QWORD",
})

DECOMPILER_LOCAL_RE = re.compile(
    r"^(?:param_\d+|local_[0-9A-Za-z_]+|result|v\d+|a\d+|i|j|k|"
    r"[iubcsfdl]Var\d+|p[iubcsfdl]?Var\d+|uStack_[0-9A-Za-z_]+|"
    r"a[iubcsfdl]?Stack_[0-9A-Za-z_]+|in_[A-Za-z0-9_]+|extraout_[A-Za-z0-9_]+|"
    r"unaff_[A-Za-z0-9_]+)$"
)

# C tokenizer: preserves every single byte of input unless explicitly rewritten
C_TOKEN_RE = re.compile(
    r"(?P<block_cmt>/\*[\s\S]*?\*/)"
    r"|(?P<line_cmt>//[^\n]*)"
    r"|(?P<str>\"(?:\\.|[^\"\\\n])*\")"
    r"|(?P<chr>'(?:\\.|[^'\\\n])*')"
    r"|(?P<ident>[A-Za-z_][A-Za-z0-9_]*)"
    r"|(?P<hex>0[xX][0-9A-Fa-f]+[uUlL]*)"
    r"|(?P<ws>[ \t\r\n]+)"
    r"|(?P<punct>->|<<=|>>=|<<|>>|<=|>=|==|!=|&&|\|\||\+\+|--|[{}()\[\].,;:+\-*/%&|^~!<>?=])"
    r"|(?P<other>[\s\S])"
)

HEADER_CMT_RE = re.compile(
    r"^/\* @@ (0x[0-9A-Fa-f]+) (\S+) \|([\s\S]*?)\*/$"
)
CALLERS_SEG_RE = re.compile(r"(callers\(\d+\): )([^|\n]*?)([ \t]*(?=\||\n|$))")

SUB_FUNC_TOKEN_RE = re.compile(r"^(?:sub|FUN|FUN_ram)_([0-9A-Fa-f]+)$")
UNDERSCORE_SUB_RE = re.compile(r"^_sub_([0-9A-Fa-f]+)$")
PTR_SUB_RE = re.compile(r"^PTR_sub_([0-9A-Fa-f]+)_([0-9A-Fa-f]+)$")
DATA_TOKEN_RE = re.compile(
    r"^(?:_?DAT|DAT_ram|g|byte|word|dword|qword|flt|unk|UNK|UNK_ram|off|PTR_DAT)_([0-9A-Fa-f]+)$"
)
RAM_TOKEN_RE = re.compile(
    r"^(?:(?:p?[ubcsif]|w|d)?Ram|ram0x)([0-9A-Fa-f]{4,8})$"
)


# =============================================================================
# Parsing verified function names (identical rules to apply_names_to_ida.py)
# =============================================================================


def sanitize_ida_name(name: str) -> str:
    if VALID_IDA_NAME_RE.match(name):
        return name
    sanitized = re.sub(r"[^A-Za-z0-9_?]", "_", name)
    if not sanitized or sanitized[0].isdigit():
        sanitized = "_" + sanitized
    return sanitized


def load_verified_functions(target: str, extra_map: dict[str, list[str]]) -> dict:
    """Load and deterministically disambiguate all verified function names for target."""
    rev_dir = REV_ENG_DIR / target
    dec_dir = DECOMPILED_DIR / target

    funcs_list = json.loads((dec_dir / "functions.json").read_text(encoding="utf-8"))
    ida_orig_by_ea = {int(f["ea"], 16): f["name"] for f in funcs_list}
    extra_eas = {int(a, 16) for a in extra_map.get(target, ())}

    parsed_by_ea: dict[int, dict] = {}
    for md_path in sorted(rev_dir.glob("*.md")):
        for line_no, line in enumerate(md_path.read_text(encoding="utf-8").splitlines(), 1):
            if not line.startswith("- **`0x"):
                continue
            m = ENTRY_RE.match(line)
            if not m:
                continue
            ea = int(m.group(1), 16)
            if ea in parsed_by_ea:
                continue
            raw_name = m.group(2)
            desc = m.group(3).strip()
            conf = m.group(4)

            sanitized = sanitize_ida_name(raw_name)
            is_dummy = bool(IDA_DUMMY_NAME_RE.match(sanitized))
            ida_safe = sanitized
            if not is_dummy and IDA_RESERVED_PREFIX_RE.match(sanitized):
                ida_safe = "_" + sanitized

            parsed_by_ea[ea] = {
                "ea": ea,
                "ea_hex": f"0x{ea:08X}",
                "raw_name": raw_name,
                "sanitized_name": ida_safe,
                "final_name": ida_safe,
                "description": desc,
                "confidence": conf,
                "doc_file": md_path.name,
                "doc_line": line_no,
                "is_ida_func": ea in ida_orig_by_ea,
                "is_extra": ea in extra_eas,
                "ida_orig_name": ida_orig_by_ea.get(ea),
            }

    # Exact deterministic duplicate resolution from scripts/apply_names_to_ida.py
    by_name: dict[str, list[int]] = collections.defaultdict(list)
    for ea, rec in parsed_by_ea.items():
        by_name[rec["sanitized_name"]].append(ea)

    used_names: set[str] = {nm for nm, eas in by_name.items() if len(eas) == 1}
    dup_groups: list[dict] = []

    for nm in sorted(by_name):
        eas = sorted(by_name[nm])
        if len(eas) <= 1:
            continue
        group_entries = []
        for ea in eas:
            cand = f"{nm}_{ea:08X}"
            idx = 1
            while cand in used_names:
                cand = f"{nm}_{ea:08X}_{idx}"
                idx += 1
            used_names.add(cand)
            parsed_by_ea[ea]["final_name"] = cand
            group_entries.append({"ea": f"0x{ea:08X}", "final_name": cand})
        dup_groups.append({"base_name": nm, "entries": group_entries})

    return {
        "target": target,
        "by_ea": parsed_by_ea,
        "used_names": used_names,
        "dup_groups": dup_groups,
        "ida_func_count": len(ida_orig_by_ea),
        "extra_func_count": len(extra_eas),
    }


# =============================================================================
# Loading global / MMIO / ROM symbols from Rev Eng/headers/symbols.json
# =============================================================================


def _parse_ea_value(val) -> int | None:
    if isinstance(val, int):
        return val
    if isinstance(val, str):
        s = val.strip()
        try:
            return int(s, 16) if s.lower().startswith("0x") else int(s, 16)
        except ValueError:
            return None
    return None


def _extract_global_items(target_blob) -> list[dict]:
    """Adapt gracefully to structured symbols.json layouts from extract_globals_and_headers.py."""
    items: list[dict] = []
    if not isinstance(target_blob, dict):
        return items

    for key in ("globals", "data", "symbols", "mmio", "registers", "ram", "rom", "tables"):
        val = target_blob.get(key)
        if not val:
            continue
        if isinstance(val, list):
            for entry in val:
                if isinstance(entry, dict):
                    items.append(entry)
        elif isinstance(val, dict):
            for k, entry in val.items():
                if isinstance(entry, dict):
                    merged = dict(entry)
                    if "ea" not in merged and "addr" not in merged and "address" not in merged:
                        merged["ea"] = k
                    items.append(merged)
                elif isinstance(entry, str):
                    items.append({"ea": k, "name": entry, "kind": key})
    return items


def load_global_symbols(
    symbols_path: Path,
    target: str,
    func_names: set[str],
    func_eas: set[int],
) -> tuple[dict[int, dict], dict]:
    """Load non-colliding global/MMIO/ROM symbols for target from symbols.json."""
    stats = {
        "symbols_file_found": symbols_path.is_file(),
        "raw_entries": 0,
        "loaded": 0,
        "skipped_invalid": 0,
        "skipped_collision": 0,
        "skipped_func_ea": 0,
    }
    if not symbols_path.is_file():
        return {}, stats

    data = json.loads(symbols_path.read_text(encoding="utf-8"))
    # Support both {"targets": {target: ...}} and {target: ...}
    if isinstance(data, dict) and "targets" in data and isinstance(data["targets"], dict):
        target_blob = data["targets"].get(target)
    elif isinstance(data, dict):
        target_blob = data.get(target)
    else:
        target_blob = None

    if not target_blob:
        return {}, stats

    raw_items = _extract_global_items(target_blob)
    stats["raw_entries"] = len(raw_items)

    globals_by_ea: dict[int, dict] = {}
    used_global_names: set[str] = set()

    for item in raw_items:
        # Skip function entries if symbols.json has a mixed "symbols" list
        kind = str(item.get("kind") or item.get("type") or item.get("category") or "global").lower()
        if kind in ("function", "func", "code"):
            continue

        ea = _parse_ea_value(item.get("ea", item.get("addr", item.get("address"))))
        name = item.get("ida_name") or item.get("c_name") or item.get("final_name") or item.get("name")
        if ea is None or not isinstance(name, str):
            stats["skipped_invalid"] += 1
            continue

        name = name.strip()
        if (
            not VALID_C_IDENT_RE.match(name)
            or name in C_KEYWORDS
            or DECOMPILER_LOCAL_RE.match(name)
            or IDA_DUMMY_NAME_RE.match(name)
        ):
            stats["skipped_invalid"] += 1
            continue

        if ea in func_eas:
            stats["skipped_func_ea"] += 1
            continue

        if name in func_names or name in used_global_names:
            stats["skipped_collision"] += 1
            continue

        if ea in globals_by_ea:
            continue

        used_global_names.add(name)
        globals_by_ea[ea] = {
            "ea": ea,
            "ea_hex": f"0x{ea:08X}",
            "name": name,
            "kind": kind,
            "description": str(item.get("description") or item.get("comment") or "").strip(),
        }

    stats["loaded"] = len(globals_by_ea)
    return globals_by_ea, stats


# =============================================================================
# Pseudocode rewriting & verification
# =============================================================================


def escape_c_comment(text: str) -> str:
    return text.replace("*/", "* /").replace("\r", " ").replace("\n", " ").strip()


def collect_file_orig_names(src_dir: Path, funcs_by_ea: dict[int, dict]) -> dict[str, str]:
    """Map every original function identifier in /* @@ 0xEA orig | ... */ and functions.json -> final_name."""
    orig_to_final: dict[str, str] = {}
    # Seed from Phase 1 functions.json
    for ea, rec in funcs_by_ea.items():
        orig = rec.get("ida_orig_name")
        if orig:
            orig_to_final[orig] = rec["final_name"]

    # Also scan every /* @@ 0xEA orig | ... */ in pseudocode/*.c
    hdr_scan = re.compile(r"^/\* @@ (0x[0-9A-Fa-f]+) (\S+) \|", re.MULTILINE)
    for cf in sorted(src_dir.glob("*.c")):
        text = cf.read_text(encoding="utf-8")
        for m in hdr_scan.finditer(text):
            ea = int(m.group(1), 16)
            orig = m.group(2)
            if ea in funcs_by_ea:
                orig_to_final[orig] = funcs_by_ea[ea]["final_name"]
    return orig_to_final


def rewrite_callers_segment(
    callers_text: str,
    orig_to_final: dict[str, str],
    funcs_by_ea: dict[int, dict],
) -> str:
    parts = [p.strip() for p in callers_text.split(",")]
    out = []
    for p in parts:
        if not p or p == "?":
            out.append(p)
            continue
        if p in orig_to_final:
            out.append(orig_to_final[p])
            continue
        m = SUB_FUNC_TOKEN_RE.match(p)
        if m:
            ea = int(m.group(1), 16)
            if ea in funcs_by_ea:
                out.append(funcs_by_ea[ea]["final_name"])
                continue
        out.append(p)
    return ", ".join(out)


def rewrite_header_comment(
    cmt: str,
    funcs_by_ea: dict[int, dict],
    orig_to_final: dict[str, str],
) -> tuple[str, int | None, str | None]:
    m = HEADER_CMT_RE.match(cmt)
    if not m:
        return cmt, None, None

    ea_str, orig_name, rest = m.group(1), m.group(2), m.group(3)
    ea = int(ea_str, 16)
    rec = funcs_by_ea.get(ea)
    if rec is None:
        return cmt, ea, orig_name

    final_name = rec["final_name"]
    # Rewrite caller names in the metadata header too
    rest_named = CALLERS_SEG_RE.sub(
        lambda cm: cm.group(1) + rewrite_callers_segment(cm.group(2), orig_to_final, funcs_by_ea) + cm.group(3),
        rest,
    )
    if orig_name != final_name:
        name_part = f"{final_name} (was {orig_name})"
    else:
        name_part = final_name

    desc_safe = escape_c_comment(rec["description"])
    desc_line = f"/* Description [{rec['confidence']}]: {desc_safe} */"
    return f"/* @@ {ea_str} {name_part} |{rest_named}*/\n{desc_line}", ea, orig_name


def rewrite_c_file(
    text: str,
    target: str,
    filename: str,
    funcs_by_ea: dict[int, dict],
    orig_to_final: dict[str, str],
    globals_by_ea: dict[int, dict],
    has_symbols_json: bool,
) -> tuple[str, dict]:
    out_parts: list[str] = [
        f"/* Generated by scripts/propagate_names_to_pseudocode.py from Rev Eng/pseudocode/{target}/{filename} */\n",
        f"/* Symbols: Rev Eng/{target}/*.md"
        + (" + Rev Eng/headers/symbols.json" if has_symbols_json else " (function names only)")
        + " */\n\n",
    ]
    file_stats = {
        "headers_updated": 0,
        "func_tokens_replaced": 0,
        "ptr_sub_replaced": 0,
        "global_tokens_replaced": 0,
        "cast_addr_annotated": 0,
        "file_functions": [],  # list of (ea_hex, orig_name, final_name)
    }

    prev2_sig_kind = ""
    prev2_sig_val = ""
    prev_sig_kind = ""
    prev_sig_val = ""
    at_line_start = True

    for m in C_TOKEN_RE.finditer(text):
        kind = m.lastgroup
        val = m.group(0)

        if kind == "block_cmt":
            if at_line_start and val.startswith("/* @@ "):
                rewritten, ea, orig_name = rewrite_header_comment(val, funcs_by_ea, orig_to_final)
                out_parts.append(rewritten)
                if ea is not None and ea in funcs_by_ea:
                    file_stats["headers_updated"] += 1
                    file_stats["file_functions"].append(
                        (f"0x{ea:08X}", orig_name or "", funcs_by_ea[ea]["final_name"])
                    )
            else:
                out_parts.append(val)
            at_line_start = val.endswith("\n")
            continue

        if kind in ("line_cmt", "str", "chr"):
            out_parts.append(val)
            at_line_start = False
            if kind != "line_cmt":
                prev2_sig_kind, prev2_sig_val = prev_sig_kind, prev_sig_val
                prev_sig_kind, prev_sig_val = kind, val
            continue

        if kind == "ws":
            out_parts.append(val)
            at_line_start = "\n" in val
            continue

        if kind == "ident":
            at_line_start = False
            is_member = prev_sig_kind == "punct" and prev_sig_val in (".", "->")
            replaced = None

            if not is_member:
                # 1. Exact Phase-1 original function name (covers sub_*, nullsub_*, Boot_Vec_*, Loader_Main, etc.)
                if val in orig_to_final:
                    new_nm = orig_to_final[val]
                    if new_nm != val:
                        replaced = new_nm
                        file_stats["func_tokens_replaced"] += 1

                # 2. sub_<HEX> / FUN_<HEX> / FUN_ram_<HEX> (normalized by int EA)
                if replaced is None:
                    ms = SUB_FUNC_TOKEN_RE.match(val)
                    if ms:
                        ea = int(ms.group(1), 16)
                        if ea in funcs_by_ea:
                            new_nm = funcs_by_ea[ea]["final_name"]
                            if new_nm != val:
                                replaced = new_nm
                                file_stats["func_tokens_replaced"] += 1

                # 3. H8S Ghidra (*_sub_<HEX>) or (*_<orig_name>)
                if replaced is None:
                    mu = UNDERSCORE_SUB_RE.match(val)
                    if mu:
                        ea = int(mu.group(1), 16)
                        if ea in funcs_by_ea:
                            replaced = "_" + funcs_by_ea[ea]["final_name"]
                            file_stats["func_tokens_replaced"] += 1
                    elif val.startswith("_") and len(val) > 1 and val[1:] in orig_to_final:
                        new_nm = orig_to_final[val[1:]]
                        if new_nm != val[1:]:
                            replaced = "_" + new_nm
                            file_stats["func_tokens_replaced"] += 1

                # 4. PTR_sub_<FUNC_HEX>_<PTR_HEX>
                if replaced is None:
                    mp = PTR_SUB_RE.match(val)
                    if mp:
                        func_ea = int(mp.group(1), 16)
                        ptr_ea = int(mp.group(2), 16)
                        if ptr_ea in globals_by_ea:
                            g = globals_by_ea[ptr_ea]
                            replaced = f"{g['name']} /* 0x{ptr_ea:08X} */"
                            file_stats["global_tokens_replaced"] += 1
                        elif func_ea in funcs_by_ea:
                            replaced = f"PTR_{funcs_by_ea[func_ea]['final_name']}_{mp.group(2)}"
                            file_stats["ptr_sub_replaced"] += 1

                # 5. Global / MMIO / ROM tokens from symbols.json
                if replaced is None and globals_by_ea:
                    md = DATA_TOKEN_RE.match(val)
                    if md:
                        ea = int(md.group(1), 16)
                        if ea in globals_by_ea:
                            g = globals_by_ea[ea]
                            replaced = f"{g['name']} /* 0x{ea:08X} */"
                            file_stats["global_tokens_replaced"] += 1
                    else:
                        mr = RAM_TOKEN_RE.match(val)
                        if mr:
                            ea = int(mr.group(1), 16)
                            if ea in globals_by_ea:
                                g = globals_by_ea[ea]
                                replaced = f"{g['name']} /* 0x{ea:08X} */"
                                file_stats["global_tokens_replaced"] += 1

            out_parts.append(replaced if replaced is not None else val)
            prev2_sig_kind, prev2_sig_val = prev_sig_kind, prev_sig_val
            prev_sig_kind, prev_sig_val = kind, val
            continue

        # Annotate raw non-NULL pointer-cast addresses: *(type *)0xADDR -> *(type *)0xADDR /* sym_name */
        if (
            kind == "hex"
            and globals_by_ea
            and prev2_sig_kind == "punct"
            and prev2_sig_val == "*"
            and prev_sig_kind == "punct"
            and prev_sig_val == ")"
        ):
            hex_digits = val.rstrip("uUlL")
            try:
                ea = int(hex_digits, 16)
            except ValueError:
                ea = None
            if ea is not None and ea >= 0x100 and len(hex_digits) >= 6 and ea in globals_by_ea:
                out_parts.append(f"{val} /* {globals_by_ea[ea]['name']} */")
                file_stats["cast_addr_annotated"] += 1
                at_line_start = False
                prev2_sig_kind, prev2_sig_val = prev_sig_kind, prev_sig_val
                prev_sig_kind, prev_sig_val = kind, val
                continue

        # hex, punct, other
        out_parts.append(val)
        at_line_start = False
        prev2_sig_kind, prev2_sig_val = prev_sig_kind, prev_sig_val
        prev_sig_kind, prev_sig_val = kind, val

    return "".join(out_parts), file_stats


def _count_delimiters(c_text: str) -> tuple[collections.Counter, int]:
    """Count {}, (), [] outside comments/strings and check for any unclosed /* comment."""
    counts = collections.Counter()
    unclosed_cmt = 0
    for m in C_TOKEN_RE.finditer(c_text):
        k = m.lastgroup
        v = m.group(0)
        if k in ("block_cmt", "line_cmt", "str", "chr", "ws", "ident", "hex"):
            continue
        if v == "/" and m.end() < len(c_text) and c_text[m.end()] == "*":
            unclosed_cmt += 1
        if v in "{}()[]":
            counts[v] += 1
    return counts, unclosed_cmt


def verify_rewritten_c(
    src_text: str,
    dst_text: str,
    funcs_by_ea: dict[int, dict],
    orig_to_final: dict[str, str],
) -> dict:
    """Verify delimiter parity, comment integrity, and 0 leftover known sub_/FUN_/nullsub_ tokens."""
    src_delims, src_unclosed = _count_delimiters(src_text)
    dst_delims, dst_unclosed = _count_delimiters(dst_text)

    delim_mismatch = src_delims != dst_delims
    leftover_known: list[str] = []
    leftover_unknown_sub: set[str] = set()

    for m in C_TOKEN_RE.finditer(dst_text):
        if m.lastgroup != "ident":
            continue
        tok = m.group(0)
        ms = SUB_FUNC_TOKEN_RE.match(tok)
        if ms:
            ea = int(ms.group(1), 16)
            if ea in funcs_by_ea:
                leftover_known.append(tok)
            else:
                leftover_unknown_sub.add(tok)
            continue
        mu = UNDERSCORE_SUB_RE.match(tok)
        if mu:
            ea = int(mu.group(1), 16)
            if ea in funcs_by_ea:
                leftover_known.append(tok)
            continue
        if tok.startswith("nullsub_") and tok in orig_to_final and orig_to_final[tok] != tok:
            leftover_known.append(tok)

    return {
        "delim_mismatch": delim_mismatch,
        "unclosed_block_cmt": dst_unclosed - src_unclosed,
        "leftover_known_count": len(leftover_known),
        "leftover_known_sample": leftover_known[:10],
        "leftover_unknown_sub": sorted(leftover_unknown_sub),
    }


def process_pseudocode_target(
    target: str,
    func_plan: dict,
    symbols_path: Path,
) -> dict:
    src_dir = PSEUDOCODE_SRC_DIR / target
    dst_dir = PSEUDOCODE_DST_DIR / target
    dst_dir.mkdir(parents=True, exist_ok=True)

    funcs_by_ea = func_plan["by_ea"]
    orig_to_final = collect_file_orig_names(src_dir, funcs_by_ea)
    globals_by_ea, sym_stats = load_global_symbols(
        symbols_path,
        target,
        func_plan["used_names"],
        set(funcs_by_ea.keys()),
    )

    src_index_path = src_dir / "index.json"
    src_index = json.loads(src_index_path.read_text(encoding="utf-8")) if src_index_path.is_file() else {}

    named_index: dict[str, dict] = {}
    summary = {
        "target": target,
        "files_processed": 0,
        "headers_updated": 0,
        "expected_functions": len(funcs_by_ea),
        "func_tokens_replaced": 0,
        "ptr_sub_replaced": 0,
        "global_tokens_replaced": 0,
        "cast_addr_annotated": 0,
        "globals_loaded": sym_stats["loaded"],
        "delim_mismatches": 0,
        "unclosed_comments": 0,
        "leftover_known_count": 0,
        "leftover_known_samples": [],
        "leftover_unknown_sub": set(),
    }

    for src_file in sorted(src_dir.glob("*.c")):
        src_text = src_file.read_text(encoding="utf-8")
        dst_text, fstats = rewrite_c_file(
            src_text,
            target,
            src_file.name,
            funcs_by_ea,
            orig_to_final,
            globals_by_ea,
            sym_stats["loaded"] > 0,
        )
        dst_file = dst_dir / src_file.name
        dst_file.write_text(dst_text, encoding="utf-8", newline="\n")

        v = verify_rewritten_c(src_text, dst_text, funcs_by_ea, orig_to_final)
        summary["files_processed"] += 1
        summary["headers_updated"] += fstats["headers_updated"]
        summary["func_tokens_replaced"] += fstats["func_tokens_replaced"]
        summary["ptr_sub_replaced"] += fstats["ptr_sub_replaced"]
        summary["global_tokens_replaced"] += fstats["global_tokens_replaced"]
        summary["cast_addr_annotated"] += fstats["cast_addr_annotated"]
        if v["delim_mismatch"]:
            summary["delim_mismatches"] += 1
        if v["unclosed_block_cmt"] > 0:
            summary["unclosed_comments"] += v["unclosed_block_cmt"]
        summary["leftover_known_count"] += v["leftover_known_count"]
        if v["leftover_known_sample"]:
            summary["leftover_known_samples"].extend(
                f"{src_file.name}:{tok}" for tok in v["leftover_known_sample"]
            )
        summary["leftover_unknown_sub"].update(v["leftover_unknown_sub"])

        for ea_hex, orig_nm, final_nm in fstats["file_functions"]:
            ea_int = int(ea_hex, 16)
            rec = funcs_by_ea[ea_int]
            named_index[ea_hex] = {
                "name": final_nm,
                "orig_name": orig_nm,
                "file": src_file.name,
                "decompiler": src_index.get(ea_hex, src_index.get(f"0x{ea_int:X}", "unknown")),
                "confidence": rec["confidence"],
                "doc_file": rec["doc_file"],
                "description": rec["description"],
            }

    # Write clean named index.json (UTF-8 without BOM)
    (dst_dir / "index.json").write_text(
        json.dumps(named_index, indent=2, ensure_ascii=False) + "\n",
        encoding="utf-8",
        newline="\n",
    )

    summary["leftover_unknown_sub"] = sorted(summary["leftover_unknown_sub"])
    return summary


# =============================================================================
# Named Callgraph Generation (all 9 targets) + README.md
# =============================================================================


def build_named_callgraph(target: str, func_plan: dict) -> dict:
    cg_path = DECOMPILED_DIR / target / "callgraph.json"
    raw_cg = json.loads(cg_path.read_text(encoding="utf-8"))
    funcs_by_ea = func_plan["by_ea"]

    # Map Phase-1 callgraph key -> verified final_name & EA
    key_to_ea: dict[str, int] = {}
    key_to_final: dict[str, str] = {}
    unmapped_nodes: list[str] = []

    for orig_key, node in raw_cg.items():
        ea = int(node["ea"], 16)
        key_to_ea[orig_key] = ea
        if ea in funcs_by_ea:
            key_to_final[orig_key] = funcs_by_ea[ea]["final_name"]
        else:
            unmapped_nodes.append(orig_key)
            key_to_final[orig_key] = orig_key

    nodes: dict[str, dict] = {}
    unmapped_edges: list[str] = []
    total_edges = 0
    orig_edge_count = 0

    for orig_key in sorted(raw_cg, key=lambda k: key_to_ea[k]):
        raw_node = raw_cg[orig_key]
        ea = key_to_ea[orig_key]
        final_name = key_to_final[orig_key]
        rec = funcs_by_ea.get(ea)

        callees_named: list[str] = []
        for c in raw_node.get("callees", []):
            orig_edge_count += 1
            if c in key_to_final:
                callees_named.append(key_to_final[c])
            else:
                unmapped_edges.append(c)
                callees_named.append(c)

        callers_named: list[str] = []
        for c in raw_node.get("callers", []):
            if c in key_to_final:
                callers_named.append(key_to_final[c])
            else:
                unmapped_edges.append(c)
                callers_named.append(c)

        callees_sorted = sorted(set(callees_named))
        callers_sorted = sorted(set(callers_named))
        total_edges += len(callees_sorted)

        nodes[final_name] = {
            "ea": f"0x{ea:08X}",
            "orig_name": orig_key,
            "description": rec["description"] if rec else "",
            "confidence": rec["confidence"] if rec else "",
            "doc_file": rec["doc_file"] if rec else "",
            "in_degree": len(callers_sorted),
            "out_degree": len(callees_sorted),
            "callers": callers_sorted,
            "callees": callees_sorted,
        }

    # Verify caller/callee edge symmetry
    asymmetric_edges = 0
    for nm, nd in nodes.items():
        for callee in nd["callees"]:
            if callee not in nodes or nm not in nodes[callee]["callers"]:
                asymmetric_edges += 1

    roots = sorted(nm for nm, nd in nodes.items() if nd["in_degree"] == 0)
    leaves = sorted(nm for nm, nd in nodes.items() if nd["out_degree"] == 0)
    isolated = sorted(nm for nm, nd in nodes.items() if nd["in_degree"] == 0 and nd["out_degree"] == 0)

    top_callees = sorted(
        (
            {
                "name": nm,
                "ea": nd["ea"],
                "in_degree": nd["in_degree"],
                "out_degree": nd["out_degree"],
                "doc_file": nd["doc_file"],
                "description": nd["description"],
            }
            for nm, nd in nodes.items()
            if nd["in_degree"] > 0
        ),
        key=lambda x: (-x["in_degree"], x["ea"]),
    )[:15]

    top_callers = sorted(
        (
            {
                "name": nm,
                "ea": nd["ea"],
                "out_degree": nd["out_degree"],
                "in_degree": nd["in_degree"],
                "doc_file": nd["doc_file"],
                "description": nd["description"],
            }
            for nm, nd in nodes.items()
            if nd["out_degree"] > 0
        ),
        key=lambda x: (-x["out_degree"], x["ea"]),
    )[:15]

    dummy_remaining = [nm for nm in nodes if IDA_DUMMY_NAME_RE.match(nm)]

    payload = {
        "target": target,
        "summary": {
            "nodes": len(nodes),
            "edges": total_edges,
            "raw_edges": orig_edge_count,
            "documented_functions_total": len(funcs_by_ea),
            "extra_functions_not_in_ida_cg": len(funcs_by_ea) - len(nodes),
            "roots": len(roots),
            "leaves": len(leaves),
            "isolated": len(isolated),
            "duplicate_name_groups": len(func_plan["dup_groups"]),
            "unmapped_nodes": len(unmapped_nodes),
            "unmapped_edges": len(unmapped_edges),
            "asymmetric_edges": asymmetric_edges,
            "dummy_names_remaining": len(dummy_remaining),
        },
        "top_callees": top_callees,
        "top_callers": top_callers,
        "nodes": nodes,
    }

    CALLGRAPHS_DIR.mkdir(parents=True, exist_ok=True)
    out_path = CALLGRAPHS_DIR / f"{target}_callgraph.json"
    out_path.write_text(json.dumps(payload, indent=2, ensure_ascii=False) + "\n", encoding="utf-8", newline="\n")
    return payload


def _md_escape(text: str, max_len: int = 110) -> str:
    s = text.replace("|", "\\|").replace("\n", " ").strip()
    if len(s) > max_len:
        s = s[: max_len - 1].rstrip() + "…"
    return s


def write_callgraphs_readme(cg_payloads: list[dict], plans: dict[str, dict]) -> None:
    lines: list[str] = [
        "# IC-7100 Named Callgraphs",
        "",
        "Generated by `scripts/propagate_names_to_pseudocode.py` from Phase 1 IDA callgraphs (`decompiled/<target>/callgraph.json`) mapped to all **8,528** verified meaningful function names (`Rev Eng/<target>/*.md`), using the exact deterministic `_<8HEX>` disambiguation rules from `scripts/apply_names_to_ida.py`.",
        "",
        "## Overview & Cross-Check Stats",
        "",
        "| Target | File | CG Nodes | Doc Funcs | Extra Funcs | Edges | Roots | Leaves | Isolated | Dup Groups | Unmapped | Dummy Names |",
        "|---|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|",
    ]

    tot = collections.Counter()
    for p in cg_payloads:
        t = p["target"]
        s = p["summary"]
        lines.append(
            f"| `{t}` | [`{t}_callgraph.json`]({t}_callgraph.json) | {s['nodes']:,} | {s['documented_functions_total']:,} | "
            f"{s['extra_functions_not_in_ida_cg']:,} | {s['edges']:,} | {s['roots']:,} | {s['leaves']:,} | "
            f"{s['isolated']:,} | {s['duplicate_name_groups']} | {s['unmapped_nodes'] + s['unmapped_edges']} | {s['dummy_names_remaining']} |"
        )
        for k in ("nodes", "documented_functions_total", "extra_functions_not_in_ida_cg", "edges", "roots", "leaves", "isolated", "duplicate_name_groups"):
            tot[k] += s[k]
        tot["unmapped"] += s["unmapped_nodes"] + s["unmapped_edges"]
        tot["dummy"] += s["dummy_names_remaining"]
        tot["asym"] += s["asymmetric_edges"]

    lines.append(
        f"| **TOTAL (9 targets)** | | **{tot['nodes']:,}** | **{tot['documented_functions_total']:,}** | "
        f"**{tot['extra_functions_not_in_ida_cg']:,}** | **{tot['edges']:,}** | **{tot['roots']:,}** | **{tot['leaves']:,}** | "
        f"**{tot['isolated']:,}** | **{tot['duplicate_name_groups']}** | **{tot['unmapped']}** | **{tot['dummy']}** |"
    )
    lines.extend([
        "",
        f"- **Edge symmetry check:** `{tot['asym']}` asymmetric caller/callee pairs across all `{tot['edges']:,}` edges.",
        "- **Extra functions:** Functions in `Rev Eng/extra_functions.json` (354 total: jump-table handlers, secondary entry points, and tail-shared blocks inside host IDA functions) are documented in `Rev Eng/<target>/*.md` and `Rev Eng/pseudocode_named/`, while IDA's function-level callgraph covers all **8,174** primary IDA function entries.",
        "",
        "## Duplicate-Name Disambiguations (18 groups, synced with `apply_names_to_ida.py`)",
        "",
    ])

    for t in ALL_TARGETS:
        dups = plans[t]["dup_groups"]
        if not dups:
            continue
        lines.append(f"- **`{t}`** ({len(dups)} groups): " + ", ".join(
            f"`{g['base_name']}` -> " + " / ".join(f"`{e['final_name']}`" for e in g["entries"])
            for g in dups
        ))

    lines.extend([
        "",
        "## Top Hub Functions by Target",
        "",
    ])

    for p in cg_payloads:
        t = p["target"]
        s = p["summary"]
        lines.append(f"### `{t}` ({s['nodes']:,} nodes, {s['edges']:,} edges)")
        lines.append("")
        top_in = p["top_callees"][:8]
        top_out = p["top_callers"][:5]

        if top_in:
            lines.append("**Most-called functions (highest in-degree):**")
            lines.append("")
            lines.append("| EA | Function | Callers | Callees | Description |")
            lines.append("|---|---|---:|---:|---|")
            for h in top_in:
                lines.append(
                    f"| `{h['ea']}` | `{h['name']}` | {h['in_degree']} | {h['out_degree']} | {_md_escape(h['description'])} |"
                )
            lines.append("")

        if top_out:
            lines.append("**Largest dispatchers / orchestrators (highest out-degree):**")
            lines.append("")
            lines.append("| EA | Function | Callees | Callers | Description |")
            lines.append("|---|---|---:|---:|---|")
            for h in top_out:
                lines.append(
                    f"| `{h['ea']}` | `{h['name']}` | {h['out_degree']} | {h['in_degree']} | {_md_escape(h['description'])} |"
                )
            lines.append("")

    (CALLGRAPHS_DIR / "README.md").write_text("\n".join(lines).rstrip() + "\n", encoding="utf-8", newline="\n")


# =============================================================================
# CLI Entry Point
# =============================================================================


def main(argv: list[str] | None = None) -> int:
    sys.stdout.reconfigure(encoding="utf-8", errors="replace")

    parser = argparse.ArgumentParser(
        description="Propagate verified function & global names into Rev Eng/pseudocode_named/ and Rev Eng/callgraphs/."
    )
    parser.add_argument(
        "--targets",
        nargs="+",
        default=PSEUDOCODE_TARGETS,
        help=f"Pseudocode targets to process (default: all 7 non-C55x: {', '.join(PSEUDOCODE_TARGETS)}).",
    )
    parser.add_argument(
        "--symbols",
        type=Path,
        default=DEFAULT_SYMBOLS_PATH,
        help=f"Path to symbols.json (default: {DEFAULT_SYMBOLS_PATH}).",
    )
    parser.add_argument(
        "--require-symbols",
        action="store_true",
        help="Fail if Rev Eng/headers/symbols.json does not exist yet.",
    )
    parser.add_argument(
        "--callgraphs-only",
        action="store_true",
        help="Only generate Rev Eng/callgraphs/* (skip pseudocode_named).",
    )
    parser.add_argument(
        "--skip-callgraphs",
        action="store_true",
        help="Skip generating Rev Eng/callgraphs/*.",
    )
    args = parser.parse_args(argv)

    bad_targets = [t for t in args.targets if t not in PSEUDOCODE_TARGETS]
    if bad_targets:
        parser.error(
            f"Unsupported pseudocode target(s): {', '.join(bad_targets)}. "
            f"Only the 7 non-C55x targets are owned here: {', '.join(PSEUDOCODE_TARGETS)}"
        )

    if args.require_symbols and not args.symbols.is_file():
        print(f"[ERROR] Required symbols.json not found: {args.symbols}", file=sys.stderr)
        return 1

    extra_map = json.loads(EXTRA_FUNCS_PATH.read_text(encoding="utf-8"))
    plans = {t: load_verified_functions(t, extra_map) for t in ALL_TARGETS}

    errors = 0

    if not args.callgraphs_only:
        sym_note = f"with {args.symbols}" if args.symbols.is_file() else "WITHOUT symbols.json (function names only)"
        print(f"=== Propagating named pseudocode ({sym_note}) ===")
        hdr = (
            f"{'Target':<18} {'Files':>5} {'Hdrs':>5} {'ExpFn':>5} {'FnRepl':>7} "
            f"{'PtrSub':>6} {'GlbSym':>6} {'GlbRepl':>7} {'CastAnn':>7} {'DelimErr':>8} {'LeftKnw':>7}"
        )
        print(hdr)
        print("-" * len(hdr))
        for t in args.targets:
            s = process_pseudocode_target(t, plans[t], args.symbols)
            print(
                f"{t:<18} {s['files_processed']:>5} {s['headers_updated']:>5} {s['expected_functions']:>5} "
                f"{s['func_tokens_replaced']:>7} {s['ptr_sub_replaced']:>6} {s['globals_loaded']:>6} "
                f"{s['global_tokens_replaced']:>7} {s['cast_addr_annotated']:>7} {s['delim_mismatches']:>8} {s['leftover_known_count']:>7}"
            )
            if (
                s["headers_updated"] != s["expected_functions"]
                or s["delim_mismatches"] > 0
                or s["unclosed_comments"] > 0
                or s["leftover_known_count"] > 0
            ):
                errors += 1
                print(
                    f"  [ERROR] {t}: hdrs={s['headers_updated']}/{s['expected_functions']}, "
                    f"delim={s['delim_mismatches']}, unclosed={s['unclosed_comments']}, "
                    f"leftover_known={s['leftover_known_samples']}"
                )
            if s["leftover_unknown_sub"]:
                print(f"  [info] {t} non-ROM/external FUN_ tokens kept verbatim: {s['leftover_unknown_sub']}")

    if not args.skip_callgraphs:
        print("\n=== Generating named callgraphs (all 9 targets) ===")
        cg_payloads = [build_named_callgraph(t, plans[t]) for t in ALL_TARGETS]
        write_callgraphs_readme(cg_payloads, plans)
        hdr = f"{'Target':<18} {'Nodes':>6} {'Edges':>6} {'Roots':>5} {'Leaves':>6} {'Unmap':>5} {'Asym':>4} {'Dummy':>5}"
        print(hdr)
        print("-" * len(hdr))
        for p in cg_payloads:
            s = p["summary"]
            unmap = s["unmapped_nodes"] + s["unmapped_edges"]
            print(
                f"{p['target']:<18} {s['nodes']:>6} {s['edges']:>6} {s['roots']:>5} "
                f"{s['leaves']:>6} {unmap:>5} {s['asymmetric_edges']:>4} {s['dummy_names_remaining']:>5}"
            )
            if unmap > 0 or s["asymmetric_edges"] > 0 or s["dummy_names_remaining"] > 0:
                errors += 1
                print(f"  [ERROR] {p['target']} callgraph integrity check failed!")

    if errors:
        print(f"\n[FAIL] {errors} verification error(s) detected.", file=sys.stderr)
        return 1

    print("\n[OK] Named pseudocode & callgraphs generated and verified with 0 errors.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
