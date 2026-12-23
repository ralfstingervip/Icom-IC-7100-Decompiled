#!/usr/bin/env python3
"""
Shared IDAPython 9.1 Full Disassembly, Xref, Callgraph, String & Pseudocode Exporter.
Imported by per-target IDA analysis scripts to produce a uniform, exhaustive output
structure under decompiled/<target_name>/.
"""

import json
import os
import re
from collections import defaultdict
from pathlib import Path

import ida_auto
import ida_bytes
import ida_funcs
import ida_ida
import ida_idaapi
import ida_lines
import ida_nalt
import ida_name
import ida_segment
import ida_ua
import ida_xref
import idautils
import idc


# Map IDA xref type integers to readable names
XREF_TYPE_NAMES = {
    ida_xref.fl_CF: "Code_Far_Call",
    ida_xref.fl_CN: "Code_Near_Call",
    ida_xref.fl_JF: "Code_Far_Jump",
    ida_xref.fl_JN: "Code_Near_Jump",
    ida_xref.fl_USobsolete: "Code_User",
    ida_xref.fl_F: "Code_Ordinary_Flow",
    ida_xref.dr_O: "Data_Offset",
    ida_xref.dr_W: "Data_Write",
    ida_xref.dr_R: "Data_Read",
    ida_xref.dr_T: "Data_Text",
    ida_xref.dr_I: "Data_Informational",
    ida_xref.dr_S: "Data_Symbolic",
}


def sanitize_filename(name: str, max_len: int = 80) -> str:
    safe = re.sub(r"[^A-Za-z0-9_.\-]", "_", name)
    if len(safe) > max_len:
        safe = safe[:max_len]
    return safe or "unnamed"


def xref_type_name(xtype: int) -> str:
    base = xtype & 0x1F
    return XREF_TYPE_NAMES.get(base, f"Type_{base}")


def get_func_name_at(ea: int):
    f = ida_funcs.get_func(ea)
    if not f:
        return None, None
    name = ida_funcs.get_func_name(f.start_ea) or f"sub_{f.start_ea:X}"
    return f.start_ea, name


def export_full_database(out_dir: str, target_meta: dict, try_decompile: bool = False):
    """
    Export EVERY function, xref, callgraph, string, name, segment, full flat .asm,
    per-function .asm (with full incoming/outgoing xrefs), and optional Hex-Rays .c pseudocode.
    """
    out_path = Path(out_dir)
    out_path.mkdir(parents=True, exist_ok=True)
    funcs_dir = out_path / "functions"
    funcs_dir.mkdir(parents=True, exist_ok=True)

    target_name = target_meta.get("name", out_path.name)
    ida_auto.auto_wait()

    # 1. Segments
    segments = []
    total_bytes = 0
    code_bytes = 0
    data_bytes = 0
    unknown_bytes = 0
    insn_count = 0

    for seg_ea in idautils.Segments():
        seg = ida_segment.getseg(seg_ea)
        if not seg:
            continue
        seg_name = ida_segment.get_segm_name(seg)
        seg_class = ida_segment.get_segm_class(seg)
        seg_size = seg.end_ea - seg.start_ea
        total_bytes += seg_size

        seg_code = 0
        seg_data = 0
        seg_unk = 0
        seg_insns = 0
        ea = seg.start_ea
        while ea < seg.end_ea:
            flags = ida_bytes.get_flags(ea)
            item_sz = ida_bytes.get_item_size(ea)
            if item_sz <= 0:
                item_sz = 1
            if ida_bytes.is_code(flags):
                seg_code += item_sz
                seg_insns += 1
            elif ida_bytes.is_data(flags):
                seg_data += item_sz
            else:
                seg_unk += item_sz
            ea += item_sz

        code_bytes += seg_code
        data_bytes += seg_data
        unknown_bytes += seg_unk
        insn_count += seg_insns

        segments.append({
            "name": seg_name,
            "class": seg_class,
            "start_ea": f"0x{seg.start_ea:08X}",
            "end_ea": f"0x{seg.end_ea:08X}",
            "size": seg_size,
            "bitness": (16 << seg.bitness),
            "perm": seg.perm,
            "code_bytes": seg_code,
            "data_bytes": seg_data,
            "unknown_bytes": seg_unk,
            "instruction_count": seg_insns,
        })

    (out_path / "segments.json").write_text(json.dumps(segments, indent=2), encoding="utf-8")

    # 2. Strings
    strings_list = []
    strings_by_ea = {}
    sc = idautils.Strings(default_setup=False)
    sc.setup(
        strtypes=[ida_nalt.STRTYPE_C, ida_nalt.STRTYPE_C_16],
        minlen=4,
        only_7bit=True,
        ignore_instructions=False,
        display_only_existing_strings=False,
    )
    sc.refresh()
    for s in sc:
        val = str(s)
        xrefs_to = []
        for xr in idautils.XrefsTo(s.ea, 0):
            f_ea, f_name = get_func_name_at(xr.frm)
            xrefs_to.append({
                "from": f"0x{xr.frm:08X}",
                "type": xref_type_name(xr.type),
                "from_func": f_name,
                "from_func_ea": f"0x{f_ea:08X}" if f_ea is not None else None,
            })
        s_obj = {
            "ea": f"0x{s.ea:08X}",
            "length": s.length,
            "strtype": s.strtype,
            "value": val,
            "xrefs_to": xrefs_to,
        }
        strings_list.append(s_obj)
        strings_by_ea[s.ea] = val

    (out_path / "strings.json").write_text(json.dumps(strings_list, indent=2), encoding="utf-8")

    # 3. Named symbols
    names_list = []
    for ea, name in idautils.Names():
        f_ea, _ = get_func_name_at(ea)
        names_list.append({
            "ea": f"0x{ea:08X}",
            "name": name,
            "is_func_start": (f_ea == ea),
        })
    (out_path / "names.json").write_text(json.dumps(names_list, indent=2), encoding="utf-8")

    # 4. Complete Xref Extraction across ALL defined heads (excluding ordinary fallthrough flow)
    all_xrefs = []
    xrefs_from_func = defaultdict(list)
    xrefs_to_func = defaultdict(list)
    code_xref_count = 0
    data_xref_count = 0

    for seg_ea in idautils.Segments():
        seg = ida_segment.getseg(seg_ea)
        if not seg:
            continue
        for head in idautils.Heads(seg.start_ea, seg.end_ea):
            for xr in idautils.XrefsFrom(head, ida_xref.XREF_NOFLOW):
                is_code = bool(xr.iscode)
                if is_code:
                    code_xref_count += 1
                else:
                    data_xref_count += 1
                src_f_ea, src_f_name = get_func_name_at(xr.frm)
                dst_f_ea, dst_f_name = get_func_name_at(xr.to)
                rec = {
                    "from": f"0x{xr.frm:08X}",
                    "to": f"0x{xr.to:08X}",
                    "type": xref_type_name(xr.type),
                    "is_code": is_code,
                    "from_func": src_f_name,
                    "from_func_ea": f"0x{src_f_ea:08X}" if src_f_ea is not None else None,
                    "to_func": dst_f_name,
                    "to_func_ea": f"0x{dst_f_ea:08X}" if dst_f_ea is not None else None,
                }
                all_xrefs.append(rec)
                if src_f_ea is not None:
                    xrefs_from_func[src_f_ea].append(rec)
                if dst_f_ea is not None:
                    xrefs_to_func[dst_f_ea].append(rec)

    (out_path / "xrefs_all.json").write_text(json.dumps(all_xrefs, indent=2), encoding="utf-8")

    # 5. Functions, Call Graph & Per-Function Disassembly
    functions_meta = []
    callgraph = {}
    dot_edges = set()

    func_eas = sorted(idautils.Functions())
    for fea in func_eas:
        f = ida_funcs.get_func(fea)
        if not f:
            continue
        fname = ida_funcs.get_func_name(fea) or f"sub_{fea:X}"
        safe_fname = sanitize_filename(fname)
        asm_rel = f"functions/{fea:08X}_{safe_fname}.asm"

        # Collect chunks (handles non-contiguous / tail-chunk functions!)
        chunks = list(idautils.Chunks(fea))
        total_fsize = sum(end - start for start, end in chunks)

        # Callers, callees, data refs, string refs
        callers = []
        callees = []
        data_refs_out = []
        string_refs = []
        seen_callers = set()
        seen_callees = set()
        seen_data = set()
        seen_strings = set()

        for xr in xrefs_to_func.get(fea, []):
            if xr["is_code"] and xr["from_func_ea"] != f"0x{fea:08X}":
                key = (xr["from"], xr["from_func"], xr["type"])
                if key not in seen_callers:
                    seen_callers.add(key)
                    callers.append({
                        "from": xr["from"],
                        "func": xr["from_func"],
                        "func_ea": xr["from_func_ea"],
                        "type": xr["type"],
                    })

        for xr in xrefs_from_func.get(fea, []):
            to_int = int(xr["to"], 16)
            if xr["is_code"] and xr["to_func_ea"] != f"0x{fea:08X}":
                key = (xr["to"], xr["to_func"], xr["type"])
                if key not in seen_callees:
                    seen_callees.add(key)
                    callees.append({
                        "to": xr["to"],
                        "func": xr["to_func"],
                        "func_ea": xr["to_func_ea"],
                        "type": xr["type"],
                    })
                    if xr["to_func"]:
                        dot_edges.add((fname, xr["to_func"]))
            elif not xr["is_code"]:
                key = (xr["from"], xr["to"], xr["type"])
                if key not in seen_data:
                    seen_data.add(key)
                    xref_target_name = ida_name.get_name(to_int) or None
                    data_refs_out.append({
                        "from": xr["from"],
                        "to": xr["to"],
                        "type": xr["type"],
                        "target_name": xref_target_name,
                    })
                if to_int in strings_by_ea and to_int not in seen_strings:
                    seen_strings.add(to_int)
                    string_refs.append({"ea": f"0x{to_int:08X}", "value": strings_by_ea[to_int]})

        # Disassemble every instruction/item in all chunks of this function
        lines = []
        lines.append(f"; ============================================================================")
        lines.append(f"; Function: {fname}")
        lines.append(f"; Address:  0x{f.start_ea:08X} - 0x{f.end_ea:08X} (size={total_fsize} bytes, chunks={len(chunks)})")
        if callers:
            lines.append(f"; Callers ({len(callers)}):")
            for c in callers[:50]:
                lines.append(f";   <- {c['from']} ({c['func'] or 'non-func'}) [{c['type']}]")
            if len(callers) > 50:
                lines.append(f";   ... ({len(callers) - 50} more callers)")
        if callees:
            lines.append(f"; Callees ({len(callees)}):")
            for c in callees[:50]:
                lines.append(f";   -> {c['to']} ({c['func'] or 'unknown'}) [{c['type']}]")
            if len(callees) > 50:
                lines.append(f";   ... ({len(callees) - 50} more callees)")
        if string_refs:
            lines.append(f"; Strings referenced ({len(string_refs)}):")
            for sr in string_refs:
                lines.append(f";   {sr['ea']}: {sr['value']!r}")
        lines.append(f"; ============================================================================")
        lines.append("")

        f_insn_count = 0
        for c_start, c_end in chunks:
            if len(chunks) > 1:
                lines.append(f"; --- Chunk 0x{c_start:08X}..0x{c_end:08X} ---")
            for head in idautils.Heads(c_start, c_end):
                # Emit label if present
                lbl = ida_name.get_name(head)
                if lbl:
                    lines.append(f"{lbl}:")
                # Emit incoming xrefs to this address
                in_xrs = list(idautils.XrefsTo(head, ida_xref.XREF_NOFLOW))
                if in_xrs:
                    xr_desc = ", ".join(
                        f"0x{x.frm:08X}({xref_type_name(x.type)})" for x in in_xrs[:8]
                    )
                    if len(in_xrs) > 8:
                        xr_desc += f", ... (+{len(in_xrs) - 8})"
                    lines.append(f"  ; XREF IN: {xr_desc}")
                # Disassembly line + raw bytes
                disasm = ida_lines.tag_remove(idc.generate_disasm_line(head, 0) or "")
                item_sz = ida_bytes.get_item_size(head)
                raw = ida_bytes.get_bytes(head, min(item_sz, 8)) or b""
                raw_hex = raw.hex().upper()
                # Outgoing non-flow xrefs
                out_xrs = list(idautils.XrefsFrom(head, ida_xref.XREF_NOFLOW))
                out_note = ""
                if out_xrs:
                    parts = []
                    for x in out_xrs[:4]:
                        tname = ida_name.get_name(x.to)
                        if tname:
                            parts.append(f"0x{x.to:08X}:{tname}")
                        else:
                            parts.append(f"0x{x.to:08X}")
                    out_note = "  ; XREF OUT: " + ", ".join(parts)
                lines.append(f"  {head:08X}  {raw_hex:<16s}  {disasm}{out_note}")
                if ida_bytes.is_code(ida_bytes.get_flags(head)):
                    f_insn_count += 1

        (out_path / asm_rel).write_text("\n".join(lines) + "\n", encoding="utf-8")

        functions_meta.append({
            "ea": f"0x{fea:08X}",
            "end_ea": f"0x{f.end_ea:08X}",
            "size": total_fsize,
            "chunks": [[f"0x{a:08X}", f"0x{b:08X}"] for a, b in chunks],
            "instruction_count": f_insn_count,
            "name": fname,
            "asm_file": asm_rel,
            "caller_count": len(callers),
            "callee_count": len(callees),
            "data_ref_count": len(data_refs_out),
            "callers": callers,
            "callees": callees,
            "data_refs": data_refs_out,
            "strings": string_refs,
        })

        callgraph[fname] = {
            "ea": f"0x{fea:08X}",
            "callers": sorted({c["func"] for c in callers if c["func"]}),
            "callees": sorted({c["func"] for c in callees if c["func"]}),
        }

    (out_path / "functions.json").write_text(json.dumps(functions_meta, indent=2), encoding="utf-8")
    (out_path / "callgraph.json").write_text(json.dumps(callgraph, indent=2), encoding="utf-8")

    # Graphviz DOT call graph
    dot_lines = ["digraph CallGraph {", '  rankdir=LR;', '  node [shape=box, fontname="Consolas"];']
    for src, dst in sorted(dot_edges):
        s_esc = src.replace('"', '\\"')
        d_esc = dst.replace('"', '\\"')
        dot_lines.append(f'  "{s_esc}" -> "{d_esc}";')
    dot_lines.append("}")
    (out_path / "callgraph.dot").write_text("\n".join(dot_lines) + "\n", encoding="utf-8")

    # Human-readable functions.md
    md_lines = [
        f"# {target_name} — Function Directory ({len(functions_meta)} functions)",
        "",
        "| Address | End | Size | Insns | Callers | Callees | Name | File |",
        "|---|---|---:|---:|---:|---:|---|---|",
    ]
    for fm in functions_meta:
        md_lines.append(
            f"| `{fm['ea']}` | `{fm['end_ea']}` | {fm['size']} | {fm['instruction_count']} "
            f"| {fm['caller_count']} | {fm['callee_count']} | `{fm['name']}` | `{fm['asm_file']}` |"
        )
    (out_path / "functions.md").write_text("\n".join(md_lines) + "\n", encoding="utf-8")

    # 6. Full flat IDA .asm listing (every single address in the database)
    flat_asm_path = out_path / f"{target_name}.asm"
    idc.gen_file(idc.OFILE_ASM, str(flat_asm_path), 0, ida_idaapi.BADADDR, 0)

    # 7. Optional Hex-Rays Decompilation (ARM / x86 / MIPS / PPC / RV / ARC)
    decompiled_count = 0
    decompile_failed = 0
    hexrays_available = False
    if try_decompile:
        try:
            import ida_hexrays
            if ida_hexrays.init_hexrays_plugin():
                hexrays_available = True
                pseudo_dir = out_path / "pseudocode"
                pseudo_dir.mkdir(parents=True, exist_ok=True)
                combined_c = [
                    f"// ============================================================================",
                    f"// Hex-Rays Decompiled Pseudocode: {target_name}",
                    f"// Total Functions Attempted: {len(func_eas)}",
                    f"// ============================================================================\n",
                ]
                for fea in func_eas:
                    fname = ida_funcs.get_func_name(fea) or f"sub_{fea:X}"
                    safe_fname = sanitize_filename(fname)
                    try:
                        cfunc = ida_hexrays.decompile(fea)
                        if cfunc is not None:
                            code_str = str(cfunc)
                            header = f"// Function: {fname} @ 0x{fea:08X}\n"
                            (pseudo_dir / f"{fea:08X}_{safe_fname}.c").write_text(
                                header + code_str + "\n", encoding="utf-8"
                            )
                            combined_c.append(header + code_str + "\n")
                            decompiled_count += 1
                        else:
                            decompile_failed += 1
                    except Exception:
                        decompile_failed += 1
                (pseudo_dir / f"{target_name}_all.c").write_text(
                    "\n".join(combined_c), encoding="utf-8"
                )
        except Exception as exc:
            print(f"[!] Hex-Rays check error: {exc}")

    # 8. Orphan code check (instructions not inside any function)
    orphan_code_insns = 0
    for seg_ea in idautils.Segments():
        seg = ida_segment.getseg(seg_ea)
        if not seg:
            continue
        for head in idautils.Heads(seg.start_ea, seg.end_ea):
            if ida_bytes.is_code(ida_bytes.get_flags(head)) and ida_funcs.get_func(head) is None:
                orphan_code_insns += 1

    # 9. Summary JSON
    summary = {
        **target_meta,
        "ida_processor": ida_ida.inf_get_procname(),
        "segment_count": len(segments),
        "total_bytes": total_bytes,
        "code_bytes": code_bytes,
        "data_bytes": data_bytes,
        "unknown_bytes": unknown_bytes,
        "instruction_count": insn_count,
        "function_count": len(functions_meta),
        "orphan_code_instructions": orphan_code_insns,
        "total_xrefs": len(all_xrefs),
        "code_xrefs": code_xref_count,
        "data_xrefs": data_xref_count,
        "callgraph_edges": len(dot_edges),
        "string_count": len(strings_list),
        "named_symbol_count": len(names_list),
        "hexrays_available": hexrays_available,
        "hexrays_decompiled_functions": decompiled_count,
        "hexrays_failed_functions": decompile_failed,
        "flat_asm_file": str(flat_asm_path.name),
        "flat_asm_size_bytes": flat_asm_path.stat().st_size if flat_asm_path.exists() else 0,
    }
    (out_path / "summary.json").write_text(json.dumps(summary, indent=2), encoding="utf-8")
    print(f"[EXPORT DONE] {target_name}: {len(functions_meta)} funcs, {insn_count} insns, "
          f"{len(all_xrefs)} xrefs, {len(strings_list)} strings, "
          f"hexrays={decompiled_count}/{len(func_eas)}, orphan_insns={orphan_code_insns}")
    return summary
