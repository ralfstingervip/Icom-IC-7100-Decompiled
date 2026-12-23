"""Generate structured, symbol-named C pseudocode for the TMS320C55x DV DSP targets.

Reads:
  - decompiled/dv_dsp/functions/*.asm and decompiled/dv_dsp_boot/functions/*.asm
  - scripts/lift_c55x.py (reusing its opcode decoding and hidden parallel-pair table)
  - Rev Eng/dv_dsp/*.md and Rev Eng/dv_dsp_boot/*.md (verified function names,
    descriptions, and Key data symbol annotations)

Writes (UTF-8 without BOM):
  - Rev Eng/pseudocode_named/dv_dsp/<subsystem>.c + index.json
  - Rev Eng/pseudocode_named/dv_dsp_boot/dv_dsp_boot.c + index.json

Never modifies Rev Eng/pseudocode/ or decompiled/.
"""
from __future__ import annotations

import collections
import json
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "scripts"))
import lift_c55x  # noqa: E402

ENTRY_RE = re.compile(
    r"^- \*\*`(0x[0-9A-Fa-f]{1,8})`\*\* `([^`]+)` (?:\(`([^`]+)`\) )?[-\u2013\u2014]+ (.+?) \[(high|med|low)\]\s*$"
)
KEYDATA_ROW_RE = re.compile(r"^\|\s*`?(0x[0-9A-Fa-f]+)`?\s*\|\s*([^|]+?)\s*\|")

# Known TMS320C5517 I/O port register names (SPRS727C / SPRUH16)
IOPORT_NAMES = {
    0x0001: "ICR",
    0x1930: "RTCPMGT",
    0x1C00: "EBSR",
    0x1C02: "PCGCR1",
    0x1C03: "PCGCR2",
    0x1C04: "PSRCR",
    0x1C05: "PRCR",
    0x1C06: "GPIO_IODIR1",
    0x1C07: "GPIO_IODIR2",
    0x1C08: "GPIO_IOINDATA1",
    0x1C09: "GPIO_IOINDATA2",
    0x1C0A: "GPIO_IODATAOUT1",
    0x1C0B: "GPIO_IODATAOUT2",
    0x1C15: "McSPI_SYS_INTFLG",
    0x1C17: "PDINHIBR1",
    0x1C18: "PDINHIBR2",
    0x1C19: "PDINHIBR3",
    0x1C1F: "CCR2",
    0x1C20: "CGCR1",
    0x1C21: "CGCR2",
    0x1C22: "CGCR3",
    0x1C23: "CGCR4",
    0x1C3A: "CLKSTOP1",
    0x1C3B: "CLKSTOP2",
    0x1C3D: "McSPI_SYS_INTEN",
    0x2800: "I2S0_SCTRL",
    0x2804: "I2S0_SRATE",
    0x2808: "I2S0_TXLT0",
    0x2809: "I2S0_TXLT1",
    0x280C: "I2S0_TXRT0",
    0x280D: "I2S0_TXRT1",
    0x2810: "I2S0_INTFL",
    0x2814: "I2S0_INTMASK",
    0x2828: "I2S0_RXLT0",
    0x2829: "I2S0_RXLT1",
    0x282C: "I2S0_RXRT0",
    0x282D: "I2S0_RXRT1",
    0x3000: "SPI_SPICDR",
    0x3001: "SPI_SPICCR",
    0x3002: "SPI_SPIDCR1",
    0x3003: "SPI_SPIDCR2",
    0x3004: "SPI_SPICMD1",
    0x3005: "SPI_SPICMD2",
    0x3006: "SPI_SPISTAT1",
    0x3007: "SPI_SPISTAT2",
    0x3008: "SPI_SPIDAT1",
    0x3009: "SPI_SPIDAT2",
    0x3510: "McSPI_SYSCONFIG",
    0x3514: "McSPI_SYSSTATUS",
    0x3518: "McSPI_IRQSTATUS_L",
    0x3519: "McSPI_IRQSTATUS_H",
    0x351C: "McSPI_IRQENABLE_L",
    0x351D: "McSPI_IRQENABLE_H",
    0x3520: "McSPI_WAKEUPENABLE",
    0x3528: "McSPI_MODULCTRL",
    0x352C: "McSPI_CH0CONF_L",
    0x352D: "McSPI_CH0CONF_H",
    0x3534: "McSPI_CH0CTRL",
    0x3538: "McSPI_TX0",
    0x353C: "McSPI_RX0",
    0x4008: "McBSP_SPCRL",
    0x4009: "McBSP_SPCRU",
    0x4024: "McBSP_PCRL",
    0x7004: "LDOCNTL",
    0x7012: "SARCTRL",
    0x7014: "SARDATA",
    0x7016: "SARCLKCTRL",
    0x7018: "SARPINCTRL",
    0x701A: "SARGPOCTRL",
}


def load_doc_metadata(target: str):
    """Parse verified function names, descriptions, subsystem docs, and Key data notes."""
    doc_dir = ROOT / "Rev Eng" / target
    funcs_meta = {}  # ea -> dict(name, orig, desc, conf, doc)
    key_data = {}    # byte_addr -> short meaning

    for md_path in sorted(doc_dir.glob("*.md")):
        txt = md_path.read_text(encoding="utf-8")
        in_keydata = False
        for line in txt.splitlines():
            if line.startswith("## "):
                in_keydata = line.strip().lower() == "## key data"
            if in_keydata:
                km = KEYDATA_ROW_RE.match(line)
                if km:
                    try:
                        addr = int(km[1], 16)
                        meaning = re.sub(r"\s+", " ", km[2]).strip()
                        if len(meaning) > 72:
                            meaning = meaning[:69] + "..."
                        key_data.setdefault(addr, meaning)
                    except ValueError:
                        pass
            m = ENTRY_RE.match(line)
            if m:
                ea = int(m[1], 16)
                funcs_meta[ea] = {
                    "ea": ea,
                    "name": m[2],
                    "orig": m[3] or f"sub_{ea:X}",
                    "desc": m[4],
                    "conf": m[5],
                    "doc": md_path.stem,
                }

    # Disambiguate any duplicate C identifiers deterministically (e.g. fec_encode_frame)
    counts = collections.Counter(v["name"] for v in funcs_meta.values())
    for ea, meta in funcs_meta.items():
        if counts[meta["name"]] > 1:
            meta["c_name"] = f"{meta['name']}_{ea:06X}"
        else:
            meta["c_name"] = meta["name"]

    return funcs_meta, key_data


def negate_cond(expr: str) -> str:
    expr = expr.strip()
    if expr.startswith("!(") and expr.endswith(")"):
        return expr[2:-1]
    if expr.startswith("!"):
        return expr[1:]
    for op, neg in [
        (" == ", " != "),
        (" != ", " == "),
        (" <= ", " > "),
        (" >= ", " < "),
        (" < ", " >= "),
        (" > ", " <= "),
    ]:
        if op in expr and "&&" not in expr and "||" not in expr:
            lhs, rhs = expr.split(op, 1)
            return f"{lhs}{neg}{rhs}"
    if re.fullmatch(r"[A-Za-z_]\w*", expr):
        return f"!{expr}"
    return f"!({expr})"


def clean_bit_immediates(stmt: str) -> str:
    """Fix lift_c55x quirk where bset/bclr/btst bit index @N was formatted as SP[N]."""
    stmt = re.sub(r"\b1 << SP\[(0x[0-9a-fA-F]+|\d+)\]", r"1 << \1", stmt)
    stmt = re.sub(r">> SP\[(0x[0-9a-fA-F]+|\d+)\]", r">> \1", stmt)
    stmt = stmt.replace("IOPORT[SAMPLE]", "IOPORT[0x0001]")
    return stmt


def annotate_symbols(stmt: str, orig_to_cname: dict[str, str], key_data: dict[int, str]) -> str:
    """Replace sub_*/isr_* calls with verified names and append concise hardware/RAM notes."""
    # Replace function call/reference names
    def repl_fn(m):
        tok = m.group(0)
        return orig_to_cname.get(tok, tok)

    stmt = re.sub(r"\b(?:sub_[0-9A-Fa-f]+|nullsub_\d+|isr_\w+|_auto_init|_c_int00|__TI_stub_ret|C\$\$EXIT_loop)\b", repl_fn, stmt)

    notes = []
    # Annotate I/O ports
    for pm in re.finditer(r"IOPORT\[(0x[0-9a-fA-F]+|\d+)\]", stmt):
        port = int(pm.group(1), 0)
        if port in IOPORT_NAMES:
            tag = IOPORT_NAMES[port]
            if tag not in notes:
                notes.append(tag)

    # Annotate known RAM/ROM globals from Key data
    for gm in re.finditer(r"\b(?:word|dword|byte|unk)_([0-9A-Fa-f]+)\b", stmt):
        addr = int(gm.group(1), 16)
        if addr in key_data:
            note = f"0x{addr:X}: {key_data[addr]}"
            if note not in notes:
                notes.append(note)

    if notes:
        if "/*" in stmt:
            return f"{stmt}  /* {'; '.join(notes)} */"
        return f"{stmt}  /* {'; '.join(notes)} */"
    return stmt


def lift_function_items(asm_path: Path, hidden_counter: list[int]):
    """Lift one function into structured IR items while tracking hidden parallel pairs."""
    name = asm_path.stem[9:]
    lines = asm_path.read_text(encoding="utf-8", errors="replace").splitlines()
    items = []  # list of dicts: kind='label'|'stmt'|'rpt'|'rptb', text, ...
    good = 0
    total = 0
    hidden_here = []

    for i, l in enumerate(lines):
        lab = re.match(r"^([A-Za-z_]\w*):$", l)
        if lab:
            if lab[1] != name:
                items.append({"kind": "label", "name": lab[1]})
            continue
        m = lift_c55x.LINE.match(l)
        if not m:
            continue
        ea_s, hexs = m[1], m[2]
        raw_text = re.split(r"\s*;", m[3])[0].strip()
        total += 1
        par = raw_text.startswith("||")
        body = raw_text.lstrip("| ").strip()
        b = bytes.fromhex(hexs)
        shown = (
            0x88 <= b[0] <= 0x8F
            and i + 1 < len(lines)
            and (x := lift_c55x.LINE.match(lines[i + 1]))
            and x[3].startswith("||")
        )
        hid = None if par or shown else lift_c55x.hidden_half(b)
        if not par and not lift_c55x.xy_pair(b):
            body = lift_c55x.fix_operands(body, hexs)
        elif par and i and (x := lift_c55x.LINE.match(lines[i - 1])) and lift_c55x.xy_pair(bytes.fromhex(x[2] + hexs)):
            pass
        elif par:
            body = lift_c55x.fix_operands(body, hexs)
        mn, _, rest = body.partition(" ")

        if mn in ("xcc", "xccpart") and hexs[:2] in ("9E", "9F") and items and items[-1]["kind"] == "stmt":
            prev = items[-1]["text"]
            good += 1
            if prev.count(";") > 1:
                prev = "{ " + prev + " }"
            items[-1]["text"] = f"if ({lift_c55x.cond(rest.strip())}) {prev}"
            items[-1]["par"] = False
            continue

        if mn == "mant" and hexs[:2] in ("10", "11") and hexs[3] == "9":
            a = lift_c55x.split(rest)
            items.append({
                "kind": "stmt",
                "text": f"T{(int(hexs[4:6], 16) >> 4) & 3} = -EXP({a[0]});",
                "par": False,
                "ea": ea_s,
            })

        try:
            c = lift_c55x.lift(mn, lift_c55x.split(rest))
        except (IndexError, KeyError):
            c = None

        if c == "":
            items.append({"kind": "nop"})
            good += 1
            continue
        if c is None:
            c = f'asm("{re.sub(r" +", " ", body)}");'
        else:
            good += 1

        if hid:
            total += 1
            hidden_counter[0] += 1
            hid_idx = hidden_counter[0]
            hmn, _, hrest = hid[1].partition(" ")
            h = lift_c55x.lift(hmn, lift_c55x.split(hrest))
            first = hid[0] and not re.search(rf"\*[-+(]*{re.escape(hrest.split()[-1])}\b", body)
            good += h is not None
            h_stmt = h or f'asm("{hid[1]}");'
            h_note = f"/* [HIDDEN PARALLEL #{hid_idx} @ 0x{ea_s} {hexs}] {hid[1]} */"
            hidden_here.append((hid_idx, ea_s, hexs, raw_text, hid[1], first))
            if first:
                items.append({"kind": "stmt", "text": f"{h_stmt}  {h_note}", "par": False, "ea": ea_s})
                items.append({"kind": "stmt", "text": c, "par": True, "ea": ea_s})
            else:
                items.append({"kind": "stmt", "text": c, "par": False, "ea": ea_s})
                items.append({"kind": "stmt", "text": f"{h_stmt}  {h_note}", "par": True, "ea": ea_s})
        else:
            items.append({"kind": "stmt", "text": c, "par": par, "ea": ea_s})

    items = [it for it in items if it["kind"] != "nop"]
    return items, good, total, hidden_here


def structure_items(items: list[dict], orig_to_cname: dict[str, str], key_data: dict[int, str]) -> list[str]:
    """Fold safe basic-block structured loops and conditionals while preserving exact semantics."""
    # First clean bit immediates and annotate symbols on every statement
    for it in items:
        if it["kind"] == "stmt":
            s = clean_bit_immediates(it["text"])
            s = annotate_symbols(s, orig_to_cname, key_data)
            it["text"] = s

    # Count references to each label
    label_pos = {it["name"]: idx for idx, it in enumerate(items) if it["kind"] == "label"}
    label_refs: dict[str, list[int]] = collections.defaultdict(list)
    for idx, it in enumerate(items):
        if it["kind"] != "stmt":
            continue
        for lm in re.finditer(r"\b(loc(?:ret)?_[0-9A-Fa-f]+)\b", it["text"]):
            label_refs[lm.group(1)].append(idx)

    def emit_range(start: int, end: int, indent: int) -> list[str]:
        pad = "    " * indent
        out = []
        i = start
        while i < end:
            it = items[i]
            if it["kind"] == "label":
                lab = it["name"]
                # Check for simple do-while backward loop: label only referenced by one trailing conditional goto
                refs = label_refs.get(lab, [])
                if len(refs) == 1 and i < refs[0] < end:
                    j = refs[0]
                    bm = re.fullmatch(rf"if \((.+)\) goto {re.escape(lab)};(?:\s*/\*.*\*/)?", items[j]["text"])
                    # Ensure no inner labels targeted from outside [i, j]
                    inner_ok = bm is not None and not any(
                        items[k]["kind"] == "label"
                        and any(r < i or r > j for r in label_refs.get(items[k]["name"], []))
                        for k in range(i + 1, j)
                    )
                    if inner_ok:
                        out.append(f"{pad}do {{")
                        out.extend(emit_range(i + 1, j, indent + 1))
                        out.append(f"{pad}}} while ({bm.group(1)});")
                        i = j + 1
                        continue
                out.append(f"{lab}:")
                i += 1
                continue

            txt = it["text"]

            # 1. Fold BLOCK_REPEAT(BRC + 1, loc_X) ... loc_X: <final_stmt>
            rm = re.match(r"BLOCK_REPEAT\(BRC \+ 1, (loc_[0-9A-Fa-f]+)\)", txt)
            if rm and rm.group(1) in label_pos:
                target_lab = rm.group(1)
                tpos = label_pos[target_lab]
                # Final instruction of hardware repeat block is the statement right after target_lab
                end_pos = tpos + 1
                while end_pos < end and items[end_pos]["kind"] == "stmt" and items[end_pos].get("par"):
                    end_pos += 1
                # Include the statement at tpos+1 and any parallel partner following it
                if tpos > i and tpos + 1 < end and items[tpos + 1]["kind"] == "stmt":
                    blk_end = tpos + 2
                    while blk_end < end and items[blk_end]["kind"] == "stmt" and items[blk_end].get("par"):
                        blk_end += 1
                    # Safe to fold if no external jump jumps into (i, blk_end) except jumps to target_lab inside the loop
                    ext_refs = [
                        r for k in range(i + 1, blk_end)
                        if items[k]["kind"] == "label"
                        for r in label_refs.get(items[k]["name"], [])
                        if r < i or r >= blk_end
                    ]
                    if not ext_refs and len([r for r in label_refs.get(target_lab, []) if r != i]) == 0:
                        out.append(f"{pad}for (int _brc = 0; _brc < BRC0 + 1; _brc++) {{  /* hardware RPTB through {target_lab} */")
                        # Emit body up to tpos, skipping label tpos itself, then final instruction(s)
                        out.extend(emit_range(i + 1, tpos, indent + 1))
                        for k in range(tpos + 1, blk_end):
                            p = "|| " if items[k].get("par") else ""
                            out.append(f"{pad}    {p}{items[k]['text']}")
                        out.append(f"{pad}}}")
                        i = blk_end
                        continue

            # 2. Fold single-instruction REPEAT(N) /* next instruction */
            sm = re.match(r"REPEAT\((.+?)\)  /\* next instruction \*/", txt)
            if sm and i + 1 < end and items[i + 1]["kind"] == "stmt":
                blk_end = i + 2
                while blk_end < end and items[blk_end]["kind"] == "stmt" and items[blk_end].get("par"):
                    blk_end += 1
                out.append(f"{pad}for (int _rpt = 0; _rpt < ({sm.group(1)}); _rpt++) {{")
                for k in range(i + 1, blk_end):
                    p = "|| " if items[k].get("par") else ""
                    out.append(f"{pad}    {p}{items[k]['text']}")
                out.append(f"{pad}}}")
                i = blk_end
                continue

            # 3. Fold simple forward if (cond) goto loc_X; <body without goto out/in> loc_X:
            fm = re.fullmatch(r"if \((.+)\) goto (loc_[0-9A-Fa-f]+);(?:\s*/\*.*\*/)?", txt)
            if fm and fm.group(2) in label_pos and not it.get("par"):
                target_lab = fm.group(2)
                tpos = label_pos[target_lab]
                refs = label_refs.get(target_lab, [])
                if i < tpos < end and len(refs) == 1 and (tpos - i) <= 24:
                    # Check no labels inside (i, tpos) are referenced from outside (i, tpos)
                    inner_labels_ok = not any(
                        items[k]["kind"] == "label"
                        and any(r <= i or r >= tpos for r in label_refs.get(items[k]["name"], []))
                        for k in range(i + 1, tpos)
                    )
                    # Check no trailing unconditional goto to after tpos (that would be an if-else, keep goto or handle simple)
                    if inner_labels_ok:
                        out.append(f"{pad}if ({negate_cond(fm.group(1))}) {{")
                        out.extend(emit_range(i + 1, tpos, indent + 1))
                        out.append(f"{pad}}}")
                        i = tpos + 1
                        continue

            # 3b. Fold unpaired xcc: if (cond) /* next instruction */ + next statement
            xm = re.fullmatch(r"if \((.+)\)  /\* next instruction(?:; address phase always runs)? \*/", txt)
            if xm and i + 1 < end and items[i + 1]["kind"] == "stmt" and not items[i + 1].get("par"):
                out.append(f"{pad}if ({xm.group(1)}) {items[i + 1]['text']}")
                i += 2
                continue

            prefix = "|| " if it.get("par") else ""
            out.append(f"{pad}{prefix}{txt}")
            i += 1
        return out

    return emit_range(0, len(items), 1)


def process_target(target: str):
    funcs_meta, key_data = load_doc_metadata(target)
    asm_dir = ROOT / "decompiled" / target / "functions"
    funcs_json = json.loads((ROOT / "decompiled" / target / "functions.json").read_text(encoding="utf-8"))
    cg_json = json.loads((ROOT / "decompiled" / target / "callgraph.json").read_text(encoding="utf-8"))

    # Build caller/callee lookup from callgraph.json ({orig_name: {ea, callers: [...], callees: [...]}})
    callers_map = collections.defaultdict(list)
    callees_map = collections.defaultdict(list)
    orig_to_ea = {m["orig"]: ea for ea, m in funcs_meta.items()}
    if isinstance(cg_json, dict):
        for orig_name, entry in cg_json.items():
            if not isinstance(entry, dict) or "ea" not in entry:
                continue
            ea_val = int(entry["ea"], 16)
            for c in entry.get("callers", []):
                if c in orig_to_ea and orig_to_ea[c] not in callers_map[ea_val]:
                    callers_map[ea_val].append(orig_to_ea[c])
            for c in entry.get("callees", []):
                if c in orig_to_ea and orig_to_ea[c] not in callees_map[ea_val]:
                    callees_map[ea_val].append(orig_to_ea[c])

    orig_to_cname = {m["orig"]: m["c_name"] for m in funcs_meta.values()}
    size_by_ea = {int(f["ea"], 16): f["size"] for f in funcs_json}

    out_dir = ROOT / "Rev Eng" / "pseudocode_named" / target
    out_dir.mkdir(parents=True, exist_ok=True)
    for old in out_dir.glob("*.c"):
        old.unlink()

    by_doc: dict[str, list[tuple[int, str]]] = collections.defaultdict(list)
    index = {}
    hidden_counter = [0]
    total_good = 0
    total_insns = 0
    asm_fallbacks = 0
    all_hidden = []

    for asm_path in sorted(asm_dir.glob("*.asm")):
        ea = int(asm_path.name.split("_")[0], 16)
        meta = funcs_meta[ea]
        items, good, total, hidden_here = lift_function_items(asm_path, hidden_counter)
        total_good += good
        total_insns += total
        all_hidden.extend((ea, meta["c_name"], meta["doc"], *h) for h in hidden_here)

        body_lines = structure_items(items, orig_to_cname, key_data)
        body_text = "\n".join(body_lines)
        asm_fallbacks += len(re.findall(r'\basm\("', body_text))

        c_callers = [funcs_meta[c]["c_name"] for c in sorted(callers_map.get(ea, [])) if c in funcs_meta]
        c_callees = [funcs_meta[c]["c_name"] for c in sorted(callees_map.get(ea, [])) if c in funcs_meta]

        hdr_lines = [
            "/*",
            f" * @@ 0x{ea:08X} {meta['c_name']} ({meta['orig']}) | {size_by_ea.get(ea, 0)}B | [{meta['conf']}]",
            f" * Doc: {meta['doc']}.md",
            f" * Summary: {meta['desc']}",
        ]
        if c_callers:
            hdr_lines.append(f" * Callers ({len(c_callers)}): {', '.join(c_callers[:12])}{' ...' if len(c_callers) > 12 else ''}")
        if c_callees:
            hdr_lines.append(f" * Callees ({len(c_callees)}): {', '.join(c_callees[:12])}{' ...' if len(c_callees) > 12 else ''}")
        if hidden_here:
            hdr_lines.append(f" * Hidden parallel pairs decoded: {len(hidden_here)}")
        hdr_lines.append(" */")

        fn_code = "\n".join(hdr_lines) + f"\nvoid {meta['c_name']}(void)\n{{\n{body_text}\n}}\n"
        by_doc[meta["doc"]].append((ea, fn_code))
        index[f"0x{ea:08X}"] = {
            "name": meta["c_name"],
            "orig": meta["orig"],
            "file": f"{meta['doc']}.c",
            "conf": meta["conf"],
            "hidden_parallel": len(hidden_here),
        }

    for doc_name, entries in sorted(by_doc.items()):
        entries.sort(key=lambda x: x[0])
        banner = (
            f"/*\n"
            f" * Structured named C55x pseudocode for {target} / {doc_name}\n"
            f" * Generated by scripts/lift_c55x_structured.py ({len(entries)} functions)\n"
            f" * Conventions: C55x AR/XAR word addressing (byte_addr = word_addr * 2);\n"
            f" *              SP[n] = stack slot (CPL=1); || = parallel execution with preceding op.\n"
            f" */\n\n"
        )
        out_path = out_dir / f"{doc_name}.c"
        out_path.write_text(banner + "\n\n".join(code for _, code in entries) + "\n", encoding="utf-8", newline="\n")

    (out_dir / "index.json").write_text(json.dumps(index, indent=2) + "\n", encoding="utf-8", newline="\n")
    print(
        f"{target}: {len(index)}/{len(funcs_json)} functions -> {len(by_doc)} files | "
        f"{total_good}/{total_insns} insns lifted | {asm_fallbacks} asm() fallbacks | "
        f"{hidden_counter[0]} hidden parallel ops"
    )
    return len(index), len(funcs_json), asm_fallbacks, all_hidden


def main():
    grand_hidden = []
    for target in ("dv_dsp", "dv_dsp_boot"):
        n, tot, bad, hids = process_target(target)
        assert n == tot, f"{target}: coverage mismatch {n} != {tot}"
        assert bad == 0, f"{target}: {bad} asm() fallbacks"
        grand_hidden.extend((target, *h) for h in hids)
    print(f"TOTAL hidden parallel ops decoded across dv_dsp + dv_dsp_boot: {len(grand_hidden)}")


if __name__ == "__main__":
    main()
