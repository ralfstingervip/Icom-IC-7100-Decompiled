#!/usr/bin/env python3
"""
Extract all 8,528 verified function symbols and documented RAM/MMIO/ROM global symbols
from Rev Eng/<target>/*.md (plus curated hardware register names from Phase 1 names.json)
into:
  - Rev Eng/headers/symbols.json
  - Rev Eng/headers/<target>.h (all 9 targets)
  - Rev Eng/headers/README.md

All generated identifiers are guaranteed valid C99 identifiers, valid IDA Pro 9.1
non-dummy user names (no reserved IDA prefixes, no C keywords), and collision-free
within each target across both functions and globals.
"""

from __future__ import annotations

import collections
import json
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
DECOMPILED_DIR = ROOT / "decompiled"
REV_ENG_DIR = ROOT / "Rev Eng"
HEADERS_DIR = REV_ENG_DIR / "headers"
EXTRA_FUNCS_PATH = REV_ENG_DIR / "extra_functions.json"

# Reuse exact function-parsing & duplicate-resolution logic from apply_names_to_ida.py
sys.path.insert(0, str(Path(__file__).resolve().parent))
import apply_names_to_ida as func_namer  # noqa: E402

TARGETS = func_namer.TARGETS

TARGET_ARCH_LABELS = {
    "main_cpu": "Renesas RX610 (RXv1, 32-bit, BE data / SW4 code)",
    "main_loader": "Renesas RX610 RAM Flash Loader",
    "controller_cpu": "STMicroelectronics STM32F101VF (ARM Cortex-M3 Thumb-2)",
    "controller_loader": "STM32F101VF RAM Flash Loader",
    "sub_cpu": "Renesas H8S/20102 (H8S/2000 Advanced Mode, 24-bit BE)",
    "sub_loader": "Renesas H8S/20102 RAM Flash Loader",
    "dv_dsp": "TI TMS320C55x (C5517-class, 16-bit fixed-point, byte-addressed in IDA)",
    "dv_dsp_boot": "TI TMS320C55x Stage-1 Bootloader",
    "if_dsp": "TI TMS320C6745 (C674x 32-bit VLIW floating-point DSP)",
}

ADDR_HDR_RE = re.compile(
    r"^(?:address(?:es)?(?:\s*\(byte\)|\s*/\s*offset)?|addr|ram|register(?:s)?|mmio|ea|location)$",
    re.I,
)
RANGE_RE = re.compile(
    r"\.\.|\u2013|\u2014|\bto\b|\bthru\b|(?<=[0-9A-Fa-f`])\s*-\s*(?=`?(?:0x)?[0-9A-Fa-f])",
    re.I,
)
VALID_C_IDENT_RE = re.compile(r"^[A-Za-z_][A-Za-z0-9_]*$")

# Auto-generated IDA labels to ignore when importing curated HW/MMIO names from Phase 1 names.json
IDA_AUTO_LABEL_RE = re.compile(
    r"^(?:sub|nullsub|loc|locret|def|jpt|unk|off|byte|word|dword|qword|oword|tbyte|"
    r"flt|dbl|asc|stru|algn|seg|a[A-Z0-9]|__tmp_)_[0-9A-Fa-f]+$|^(?:a[A-Z][A-Za-z0-9_]*|loc_[0-9A-Fa-f]+|def_[0-9A-Fa-f]+|jpt_[0-9A-Fa-f]+)$"
)

C_KEYWORDS = {
    "auto", "break", "case", "char", "const", "continue", "default", "do",
    "double", "else", "enum", "extern", "float", "for", "goto", "if",
    "inline", "int", "long", "register", "restrict", "return", "short",
    "signed", "sizeof", "static", "struct", "switch", "typedef", "union",
    "unsigned", "void", "volatile", "while", "_Bool", "_Complex", "_Imaginary",
}

STOPWORDS = {
    "a", "an", "the", "of", "for", "in", "on", "to", "by", "is", "are",
    "be", "as", "at", "or", "and", "with", "that", "this", "from", "its",
    "into", "when", "if", "not", "all", "each", "one", "per", "also",
    "used", "holds", "stores", "stored", "contains", "keeps", "sets",
}

GENERIC_SLUGS = {
    "flag", "flags", "state", "status", "mode", "count", "counter", "index",
    "buffer", "buf", "data", "value", "table", "ptr", "pointer", "entry",
    "bits", "bit", "mask", "byte", "word", "field", "work", "temp", "tmp",
    "copy", "shadow", "cache", "pending", "active", "current", "selected",
    "register", "reg", "registers", "struct", "record", "array", "list",
    "same", "other", "next", "prev", "last", "first", "start", "end",
    "size", "len", "length", "pos", "position", "offset", "addr", "address",
    "timer", "delay", "wait", "retry", "step", "stage", "phase", "level",
    "code", "id", "type", "kind", "num", "number", "result", "error",
    "in", "out", "rx", "tx", "ram", "rom", "flash",
}

# Explicit corrections documented in Rev Eng/NOTES.md & Rev Eng/main_loader/main_loader.md
CURATED_OVERRIDES: dict[tuple[str, int], tuple[str, str]] = {
    ("main_cpu", 0x0008C289): ("FLASH_FWEPROR", "FWEPROR flash write/erase protection (Phase 1 listing misnamed FLASH_FASTAT)"),
    ("main_loader", 0x0008C289): ("FLASH_FWEPROR", "FWEPROR flash write/erase protection (Phase 1 listing misnamed FLASH_FASTAT)"),
    ("main_cpu", 0x007FC410): ("FCU_FASTAT", "FASTAT flash access status register (Phase 1 listing: FCU_FSTATR_BASE)"),
    ("main_loader", 0x007FC410): ("FCU_FASTAT", "FASTAT flash access status register (Phase 1 listing: FCU_FSTATR_BASE)"),
}


def classify_region(target: str, ea: int, segments: list[dict]) -> tuple[str, str | None, bool]:
    """Return (region, segment_name, in_ida_segments) where region in {ram, ext_ram, mmio, rom}."""
    for seg in segments:
        lo = int(seg["start_ea"], 16)
        hi = int(seg["end_ea"], 16)
        if lo <= ea < hi:
            sname = seg["name"]
            sclass = seg.get("class", "")
            sn_up = sname.upper()
            if any(k in sn_up for k in ("IO", "PERIPH", "PPB", "SCB", "FCU", "MMR", "MMIO", "FLASH_PE")):
                return "mmio", sname, True
            if any(k in sn_up for k in ("RAM", "BSS", "STACK", "FAR_BSS")):
                return "ram", sname, True
            if any(k in sn_up for k in ("FLASH", "ROM", "BOOT", "APP", "CONST", "VECT", "VEC", "SWITCH", "CINIT", "PINIT", "TEXT", "SEC", "LOADER")):
                return "rom", sname, True
            if sclass == "BSS":
                return "ram", sname, True
            return "rom", sname, True

    if target == "main_cpu" and 0x07000000 <= ea < 0x08000000:
        return "ext_ram", "EXT_RAM", False
    return "unknown", None, False


def parse_address_cell(cell: str, valid_ranges: list[tuple[int, int]]) -> tuple[list[int], str | None] | None:
    """Parse a clean single address or comma/slash list of explicit addresses; return None on ranges/offsets/prose."""
    raw = cell.strip()
    if not raw or "+" in raw or "[" in raw or "]" in raw or "(" in raw or RANGE_RE.search(raw):
        return None
    clean = raw.replace("`", "").replace("**", "").strip()
    if not clean:
        return None

    if "/" in clean and "," not in clean:
        sep = "/"
        parts = [p.strip() for p in clean.split("/") if p.strip()]
    elif "," in clean and "/" not in clean:
        sep = ","
        parts = [p.strip() for p in clean.split(",") if p.strip()]
    elif "," not in clean and "/" not in clean:
        sep = None
        parts = [clean]
    else:
        return None

    if not parts or len(parts) > 12:
        return None

    addrs: list[int] = []
    base_hex = None
    for idx, p in enumerate(parts):
        m = re.fullmatch(r"(?:0[xX])?([0-9A-Fa-f]{1,8})", p)
        if not m:
            return None
        hx = m.group(1)
        has_0x = p.lower().startswith("0x")
        if idx == 0:
            if not has_0x and len(hx) < 3:
                return None
            val = int(hx, 16)
            base_hex = hx
        else:
            if not has_0x and base_hex is not None and len(hx) < len(base_hex) and len(hx) <= 4:
                merged = base_hex[:-len(hx)] + hx
                val = int(merged, 16)
            else:
                if not has_0x and len(hx) < 3:
                    return None
                val = int(hx, 16)
                base_hex = hx
        if not any(lo <= val < hi for lo, hi in valid_ranges):
            return None
        addrs.append(val)

    return addrs, sep


def clean_markdown_text(text: str) -> str:
    """Strip markdown emphasis/links while keeping readable plain text for C/IDA comments."""
    s = re.sub(r"\[([^\]]+)\]\([^)]+\)", r"\1", text)
    s = s.replace("**", "").replace("`", "")
    s = re.sub(r"\s+", " ", s).strip()
    return s


def make_safe_c_ida_ident(candidate: str, fallback_prefix: str, ea: int) -> str:
    """Ensure candidate is a legal C99 identifier and legal IDA non-dummy user name."""
    s = re.sub(r"[^A-Za-z0-9_]", "_", candidate)
    s = re.sub(r"_+", "_", s).strip("_")
    if not s or s[0].isdigit():
        s = f"{fallback_prefix}_{s}" if s else f"{fallback_prefix}_{ea:X}"
    if s in C_KEYWORDS or func_namer.IDA_RESERVED_PREFIX_RE.match(s) or func_namer.IDA_DUMMY_NAME_RE.match(s):
        s = f"{fallback_prefix}_{s}"
    if not VALID_C_IDENT_RE.match(s):
        s = f"{fallback_prefix}_{ea:X}"
    return s


def synthesize_global_name(
    meaning: str,
    region: str,
    ea: int,
    file_stem: str,
    existing_hw_name: str | None = None,
) -> str:
    """Derive a concise, meaningful, valid C/IDA identifier for a documented global/MMIO/ROM address."""
    plain = clean_markdown_text(meaning)
    prefix = {"ram": "g", "ext_ram": "ext", "mmio": "mmio", "rom": "rom"}.get(region, "g")

    # 1. For MMIO registers: prefer explicit uppercase register token (e.g., FSTATR0, FLASH_CR, FLMCR1)
    #    or preserve existing curated IDA HW register name (e.g., SCI2_TDR, SYSTEM_MSTPCRA).
    if region == "mmio":
        m_reg = re.match(r"^([A-Z][A-Z0-9_]{2,28})(?:\b|\s|,|:|\()", plain)
        if m_reg and not m_reg.group(1).isdigit():
            tok = m_reg.group(1)
            # If existing IDA name is already more specific (e.g., FCU_FSTATR0 vs FSTATR0), keep it
            if existing_hw_name and existing_hw_name.upper().endswith("_" + tok.upper()):
                return make_safe_c_ida_ident(existing_hw_name, "REG", ea)
            return make_safe_c_ida_ident(tok, "REG", ea)
        if existing_hw_name and not IDA_AUTO_LABEL_RE.match(existing_hw_name):
            return make_safe_c_ida_ident(existing_hw_name, "REG", ea)

    # 2. If meaning starts with an explicit snake_case or ALL_CAPS identifier in backticks
    m_bt = re.match(r"^\*?\*?`([A-Za-z_][A-Za-z0-9_]{2,40})`\*?\*?(?:\s|[,:;.(\u2014\u2013-]|$)", meaning.strip())
    if m_bt:
        ident = m_bt.group(1)
        if not re.fullmatch(r"0[xX][0-9A-Fa-f]+|[0-9A-Fa-f]{4,8}", ident):
            if region == "mmio":
                return make_safe_c_ida_ident(ident, "REG", ea)
            if not ident.startswith(prefix + "_"):
                return make_safe_c_ida_ident(f"{prefix}_{ident.lower()}", prefix, ea)
            return make_safe_c_ida_ident(ident.lower(), prefix, ea)

    # 3. Extract a clean slug from the leading descriptive clause
    head = re.sub(r"\([^)]*\)", " ", plain)
    # Cut at first strong delimiter
    head = re.split(r"[:;.\u2014\u2013]| - ", head, maxsplit=1)[0].strip()
    # If head starts with bitfield list like "b7 transmitting, b6 RIT on" or "7/6/5 enable..."
    if re.match(r"^(?:b\d\b|bit\s*\d\b|\d(?:/\d)+)", head, re.I):
        # Use subsystem context from file stem + "flags"
        subsys = re.sub(r"^(?:M\d+|X\d+|[ABC])_", "", file_stem).lower()
        sub_words = [w for w in re.findall(r"[a-z0-9]+", subsys) if w not in STOPWORDS][:2]
        slug = "_".join(sub_words + ["flags"]) if sub_words else "flags"
        return make_safe_c_ida_ident(f"{prefix}_{slug}_{ea:X}", prefix, ea)

    # Strip leading hex/number noise if followed by words
    words_raw = re.findall(r"[A-Za-z0-9]+", head.lower())
    # Drop pure hex/numeric tokens at the start or filler stopwords
    words: list[str] = []
    for w in words_raw:
        if w in STOPWORDS:
            continue
        if len(w) == 1 and w not in ("x", "y", "a", "b", "i", "q"):
            continue
        if re.fullmatch(r"0x[0-9a-f]+", w):
            continue
        words.append(w)
        if len(words) >= 4:
            break

    if not words:
        subsys = re.sub(r"^(?:M\d+|X\d+|[ABC])_", "", file_stem).lower()
        sub_words = [w for w in re.findall(r"[a-z0-9]+", subsys) if w not in STOPWORDS][:2]
        slug = "_".join(sub_words + ["data"]) if sub_words else "data"
        return make_safe_c_ida_ident(f"{prefix}_{slug}_{ea:X}", prefix, ea)

    slug = "_".join(words)
    if len(slug) > 38:
        slug = "_".join(words[:3])[:38].rstrip("_")

    if slug in GENERIC_SLUGS:
        subsys = re.sub(r"^(?:M\d+|X\d+|[ABC])_", "", file_stem).lower()
        sub_words = [w for w in re.findall(r"[a-z0-9]+", subsys) if w not in STOPWORDS][:1]
        if sub_words and sub_words[0] not in words:
            slug = f"{sub_words[0]}_{slug}"

    return make_safe_c_ida_ident(f"{prefix}_{slug}", prefix, ea)


def pick_meaning_column(header_cols: list[str]) -> list[tuple[int, int]]:
    """Return list of (addr_col_idx, meaning_col_idx) pairs for a markdown address table."""
    low = [c.lower().strip() for c in header_cols]
    # Special 2-up paired table: | RAM | Item | Default | Max | RAM | Item | Default | Max |
    if len(low) >= 8 and low[0] == "ram" and low[4] == "ram":
        return [(0, 1), (4, 5)]
    if not low or not ADDR_HDR_RE.match(low[0]):
        return []
    # Prefer columns explicitly named meaning/content/contents/field/use/shows/task/description/item
    for idx, col in enumerate(low[1:], start=1):
        if col in ("meaning", "content", "contents", "field", "use", "shows", "task", "description", "item", "purpose", "name"):
            return [(0, idx)]
    if len(low) >= 2:
        return [(0, 1)]
    return []


def extract_target_symbols(target: str, extra_map: dict[str, list[str]]) -> dict:
    """Extract all functions and collision-free global/MMIO/ROM symbols for one target."""
    func_plan = func_namer.build_target_plan(target, extra_map)
    dec_dir = DECOMPILED_DIR / target
    rev_dir = REV_ENG_DIR / target

    segments = json.loads((dec_dir / "segments.json").read_text(encoding="utf-8"))
    valid_ranges = [(int(s["start_ea"], 16), int(s["end_ea"], 16)) for s in segments]
    if target == "main_cpu":
        valid_ranges.append((0x07000000, 0x08000000))

    names_json = json.loads((dec_dir / "names.json").read_text(encoding="utf-8"))
    existing_nonfunc_by_ea: dict[int, str] = {
        int(n["ea"], 16): n["name"] for n in names_json if not n["is_func_start"]
    }

    func_entries = func_plan["entries"]
    func_eas = {e["ea"] for e in func_entries}
    used_names: set[str] = {e["final_name"] for e in func_entries}

    functions_out = [
        {
            "ea": e["ea_hex"],
            "ea_int": e["ea"],
            "name": e["final_name"],
            "doc_name": e["raw_name"],
            "is_extra": e["is_extra"],
            "confidence": e["confidence"],
            "description": e["description"],
            "source": f"{e['source_file']}:{e['source_line']}",
        }
        for e in func_entries
    ]

    # Collect raw documented globals keyed by EA (merging descriptions if documented in multiple files)
    raw_doc_globals: dict[int, dict] = {}
    skipped_counts = collections.Counter()

    for md_path in sorted(rev_dir.glob("*.md")):
        lines = md_path.read_text(encoding="utf-8").splitlines()
        in_table = False
        col_pairs: list[tuple[int, int]] = []
        for line_no, line in enumerate(lines, 1):
            if not line.startswith("|"):
                in_table = False
                col_pairs = []
                continue
            cols = [c.strip() for c in line.strip().strip("|").split("|")]
            if not in_table:
                in_table = True
                col_pairs = pick_meaning_column(cols)
                continue
            if not col_pairs:
                continue
            if cols and set(cols[0].replace("-", "").replace(":", "").strip()) == set():
                continue

            for addr_idx, mean_idx in col_pairs:
                if addr_idx >= len(cols) or mean_idx >= len(cols):
                    continue
                addr_cell = cols[addr_idx]
                meaning_cell = cols[mean_idx]
                if not addr_cell or not meaning_cell:
                    continue

                parsed = parse_address_cell(addr_cell, valid_ranges)
                if parsed is None:
                    skipped_counts["range_offset_or_prose"] += 1
                    continue

                addrs, sep = parsed
                if len(addrs) == 1:
                    paired = [(addrs[0], meaning_cell)]
                else:
                    mparts = [x.strip() for x in meaning_cell.split(sep)] if sep else []
                    if len(mparts) == len(addrs) and all(mparts):
                        paired = list(zip(addrs, mparts))
                    else:
                        # Shared meaning across a small explicit address list (e.g., 8A3D, 8A3E)
                        paired = [(a, meaning_cell) for a in addrs]

                for ea, desc_raw in paired:
                    if ea in func_eas:
                        skipped_counts["function_address"] += 1
                        continue
                    region, seg_name, in_ida = classify_region(target, ea, segments)
                    if region == "unknown":
                        skipped_counts["unknown_segment"] += 1
                        continue
                    desc_clean = clean_markdown_text(desc_raw)
                    if not desc_clean:
                        continue

                    if ea not in raw_doc_globals:
                        raw_doc_globals[ea] = {
                            "ea": ea,
                            "region": region,
                            "segment": seg_name,
                            "in_ida_segments": in_ida,
                            "raw_meaning": desc_raw,
                            "description": desc_clean,
                            "file_stem": md_path.stem,
                            "source": f"{md_path.name}:{line_no}",
                            "source_kind": "doc",
                            "existing_ida_name": existing_nonfunc_by_ea.get(ea),
                        }
                    else:
                        # Prefer the longer / more descriptive entry if documented in multiple files
                        prev = raw_doc_globals[ea]
                        if len(desc_clean) > len(prev["description"]) + 10:
                            prev["raw_meaning"] = desc_raw
                            prev["description"] = desc_clean
                            prev["file_stem"] = md_path.stem
                            prev["source"] = f"{md_path.name}:{line_no}"

    # Apply explicit NOTES.md curated corrections (e.g., FLASH_FWEPROR, FCU_FASTAT)
    for (ov_target, ov_ea), (ov_name, ov_desc) in CURATED_OVERRIDES.items():
        if ov_target != target:
            continue
        region, seg_name, in_ida = classify_region(target, ov_ea, segments)
        raw_doc_globals[ov_ea] = {
            "ea": ov_ea,
            "region": region,
            "segment": seg_name,
            "in_ida_segments": in_ida,
            "raw_meaning": f"`{ov_name}`",
            "description": ov_desc,
            "file_stem": "NOTES",
            "source": "Rev Eng/NOTES.md",
            "source_kind": "doc",
            "existing_ida_name": existing_nonfunc_by_ea.get(ov_ea),
            "forced_name": ov_name,
        }

    # Import curated Phase 1 HW/MMIO register symbols from names.json when not already covered by docs
    hw_globals: dict[int, dict] = {}
    for ea, nm in sorted(existing_nonfunc_by_ea.items()):
        if ea in func_eas or ea in raw_doc_globals:
            continue
        if IDA_AUTO_LABEL_RE.match(nm):
            continue
        if not VALID_C_IDENT_RE.match(nm):
            continue
        region, seg_name, in_ida = classify_region(target, ea, segments)
        if region != "mmio":
            continue
        safe_nm = make_safe_c_ida_ident(nm, "REG", ea)
        hw_globals[ea] = {
            "ea": ea,
            "region": region,
            "segment": seg_name,
            "in_ida_segments": in_ida,
            "raw_meaning": safe_nm,
            "description": f"Hardware MMIO register {safe_nm} ({seg_name})",
            "file_stem": "ida_hw",
            "source": f"decompiled/{target}/names.json",
            "source_kind": "ida_hw",
            "existing_ida_name": nm,
            "forced_name": safe_nm,
        }

    # Synthesize initial names for all globals, then disambiguate any duplicates or function collisions
    combined_raw = {**hw_globals, **raw_doc_globals}
    prelim_names: dict[int, str] = {}
    name_to_eas: dict[str, list[int]] = collections.defaultdict(list)

    for ea in sorted(combined_raw):
        rec = combined_raw[ea]
        if "forced_name" in rec:
            cand = rec["forced_name"]
        else:
            cand = synthesize_global_name(
                rec["raw_meaning"],
                rec["region"],
                ea,
                rec["file_stem"],
                rec["existing_ida_name"],
            )
        prelim_names[ea] = cand
        name_to_eas[cand].append(ea)

    globals_out: list[dict] = []
    for ea in sorted(combined_raw):
        rec = combined_raw[ea]
        cand = prelim_names[ea]
        # Disambiguate if cand collides with a function name or another global in this target
        if cand in used_names or len(name_to_eas[cand]) > 1:
            addr_sfx = f"{ea:04X}" if ea <= 0xFFFF else f"{ea:08X}"
            if not cand.endswith(f"_{addr_sfx}") and not cand.endswith(f"_{ea:X}"):
                cand = f"{cand}_{addr_sfx}"
            idx = 1
            base_cand = cand
            while cand in used_names:
                cand = f"{base_cand}_{idx}"
                idx += 1
        used_names.add(cand)

        globals_out.append({
            "ea": f"0x{ea:08X}",
            "ea_int": ea,
            "name": cand,
            "region": rec["region"],
            "segment": rec["segment"],
            "in_ida_segments": rec["in_ida_segments"],
            "source_kind": rec["source_kind"],
            "existing_ida_name": rec["existing_ida_name"],
            "description": rec["description"],
            "source": rec["source"],
        })

    doc_count = sum(1 for g in globals_out if g["source_kind"] == "doc")
    hw_count = sum(1 for g in globals_out if g["source_kind"] == "ida_hw")
    region_counts = collections.Counter(g["region"] for g in globals_out)

    return {
        "target": target,
        "arch": TARGET_ARCH_LABELS[target],
        "function_count": len(functions_out),
        "global_count": len(globals_out),
        "doc_global_count": doc_count,
        "hw_mmio_global_count": hw_count,
        "region_counts": dict(sorted(region_counts.items())),
        "skipped_table_rows": dict(sorted(skipped_counts.items())),
        "segments": [
            {"name": s["name"], "class": s["class"], "start_ea": s["start_ea"], "end_ea": s["end_ea"]}
            for s in segments
        ],
        "functions": functions_out,
        "globals": globals_out,
    }


def sanitize_c_comment(text: str) -> str:
    """Ensure text cannot prematurely terminate a C /* ... */ comment."""
    return text.replace("*/", "* /").replace("\r", " ").replace("\n", " ").strip()


def render_c_header(target_data: dict) -> str:
    """Render a clean, compile-safe C99 header file Rev Eng/headers/<target>.h."""
    t = target_data["target"]
    guard = f"IC7100_{t.upper()}_H"
    lines: list[str] = [
        f"/*",
        f" * ICOM IC-7100 Firmware Symbol Header: {t}",
        f" * Architecture: {target_data['arch']}",
        f" * Generated by: scripts/extract_globals_and_headers.py",
        f" * Functions:    {target_data['function_count']:,}",
        f" * Globals:      {target_data['global_count']:,} "
        f"({target_data['doc_global_count']:,} documented + {target_data['hw_mmio_global_count']:,} HW MMIO)",
        f" */",
        f"",
        f"#ifndef {guard}",
        f"#define {guard}",
        f"",
        f"#include <stdint.h>",
        f"",
        f"/* ==========================================================================",
        f" * Memory Segments",
        f" * ========================================================================== */",
    ]
    for s in target_data["segments"]:
        lines.append(f"/* {s['name']:<18} {s['class']:<5} {s['start_ea']} .. {s['end_ea']} */")
    if t == "main_cpu":
        lines.append("/* EXT_RAM            RAM   0x07000000 .. 0x08000000 (external SRAM, not in Phase 1 IDB) */")

    region_titles = [
        ("mmio", "MMIO / Peripheral Registers"),
        ("ram", "Internal RAM Globals"),
        ("ext_ram", "External RAM Globals"),
        ("rom", "ROM Tables, Constants & Vectors"),
    ]
    for reg_key, title in region_titles:
        items = [g for g in target_data["globals"] if g["region"] == reg_key]
        if not items:
            continue
        lines.extend([
            "",
            "/* ==========================================================================",
            f" * {title} ({len(items):,})",
            " * ========================================================================== */",
        ])
        for g in items:
            cmt = sanitize_c_comment(g["description"])
            if len(cmt) > 120:
                cmt = cmt[:117] + "..."
            lines.append(f"#define {g['name']:<44} {g['ea']}UL  /* {cmt} */")

    lines.extend([
        "",
        "/* ==========================================================================",
        f" * Verified Function Addresses ({target_data['function_count']:,})",
        " * ========================================================================== */",
    ])
    for fn in target_data["functions"]:
        cmt = sanitize_c_comment(fn["description"])
        if len(cmt) > 110:
            cmt = cmt[:107] + "..."
        extra_tag = " [extra]" if fn["is_extra"] else ""
        macro = f"FN_{fn['name']}"
        lines.append(f"#define {macro:<48} {fn['ea']}UL  /* [{fn['confidence']}]{extra_tag} {cmt} */")

    lines.extend([
        "",
        f"#endif /* {guard} */",
        "",
    ])
    return "\n".join(lines)


def render_readme(all_targets: dict[str, dict]) -> str:
    """Render Rev Eng/headers/README.md index."""
    lines = [
        "# IC-7100 Firmware Symbol Headers & Index",
        "",
        "Generated by `py -3.14 scripts/extract_globals_and_headers.py` from `Rev Eng/<target>/*.md`, "
        "`Rev Eng/extra_functions.json`, and curated hardware register names from `decompiled/<target>/names.json`.",
        "",
        "- Machine-readable index for all 9 targets: [symbols.json](symbols.json)",
        "- All identifiers are valid C99 identifiers and valid IDA Pro 9.1 non-dummy user names, collision-free per target across functions and globals.",
        "",
        "| Target | Header | Functions | Globals (Total) | Doc Globals | HW MMIO | RAM / ExtRAM / MMIO / ROM |",
        "|---|---|---:|---:|---:|---:|---|",
    ]
    tot_f = tot_g = tot_d = tot_h = 0
    for t in TARGETS:
        td = all_targets[t]
        rc = td["region_counts"]
        tot_f += td["function_count"]
        tot_g += td["global_count"]
        tot_d += td["doc_global_count"]
        tot_h += td["hw_mmio_global_count"]
        lines.append(
            f"| `{t}` | [{t}.h]({t}.h) | {td['function_count']:,} | {td['global_count']:,} | "
            f"{td['doc_global_count']:,} | {td['hw_mmio_global_count']:,} | "
            f"{rc.get('ram', 0)} / {rc.get('ext_ram', 0)} / {rc.get('mmio', 0)} / {rc.get('rom', 0)} |"
        )
    lines.append(f"| **TOTAL** | **9 headers** | **{tot_f:,}** | **{tot_g:,}** | **{tot_d:,}** | **{tot_h:,}** | |")
    lines.append("")
    return "\n".join(lines)


def main() -> int:
    sys.stdout.reconfigure(encoding="utf-8", errors="replace")
    extra_map = json.loads(EXTRA_FUNCS_PATH.read_text(encoding="utf-8"))
    HEADERS_DIR.mkdir(parents=True, exist_ok=True)

    targets_data: dict[str, dict] = {}
    tot_funcs = tot_globals = tot_doc = tot_hw = 0

    print(f"{'Target':<18} {'Funcs':>6} {'GlobTot':>7} {'DocGlob':>7} {'HW_MMIO':>7} {'RAM':>5} {'ExtR':>4} {'MMIO':>5} {'ROM':>4}")
    print("-" * 74)

    for t in TARGETS:
        td = extract_target_symbols(t, extra_map)
        targets_data[t] = td

        # Integrity checks: zero duplicate names across functions + globals, all valid C/IDA identifiers
        all_sym_names = [f["name"] for f in td["functions"]] + [g["name"] for g in td["globals"]]
        assert len(all_sym_names) == len(set(all_sym_names)), f"{t}: duplicate symbol name detected!"
        for g in td["globals"]:
            assert VALID_C_IDENT_RE.match(g["name"]), f"{t}: invalid C ident {g['name']!r}"
            assert g["name"] not in C_KEYWORDS, f"{t}: C keyword {g['name']!r}"
            assert not func_namer.IDA_RESERVED_PREFIX_RE.match(g["name"]), f"{t}: IDA reserved prefix {g['name']!r}"

        header_text = render_c_header(td)
        (HEADERS_DIR / f"{t}.h").write_text(header_text, encoding="utf-8", newline="\n")

        rc = td["region_counts"]
        print(
            f"{t:<18} {td['function_count']:>6} {td['global_count']:>7} {td['doc_global_count']:>7} "
            f"{td['hw_mmio_global_count']:>7} {rc.get('ram', 0):>5} {rc.get('ext_ram', 0):>4} "
            f"{rc.get('mmio', 0):>5} {rc.get('rom', 0):>4}"
        )
        tot_funcs += td["function_count"]
        tot_globals += td["global_count"]
        tot_doc += td["doc_global_count"]
        tot_hw += td["hw_mmio_global_count"]

    print("-" * 74)
    print(f"{'TOTAL':<18} {tot_funcs:>6} {tot_globals:>7} {tot_doc:>7} {tot_hw:>7}")

    symbols_payload = {
        "generated_by": "scripts/extract_globals_and_headers.py",
        "summary": {
            "target_count": len(TARGETS),
            "total_functions": tot_funcs,
            "total_globals": tot_globals,
            "doc_globals": tot_doc,
            "hw_mmio_globals": tot_hw,
        },
        "targets": targets_data,
    }
    (HEADERS_DIR / "symbols.json").write_text(
        json.dumps(symbols_payload, indent=2, ensure_ascii=False) + "\n",
        encoding="utf-8",
        newline="\n",
    )
    (HEADERS_DIR / "README.md").write_text(render_readme(targets_data), encoding="utf-8", newline="\n")

    print(f"\n[OK] Wrote Rev Eng/headers/symbols.json, 9 .h headers, and README.md (0 collisions).")
    return 0


if __name__ == "__main__":
    sys.exit(main())
