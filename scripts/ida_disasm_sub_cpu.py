#!/usr/bin/env python3
"""
IDA Pro 9.1 IDAPython script for ICOM IC-7100 SUB CPU Firmware (06_sub_fw.bin).
MCU: Renesas H8S/20102 (R4F20102NFA), H8S/2000 Core, Advanced Mode (24-bit), Big-Endian.
Processor: -ph8s300a
Load base: 0x000000..0x018000 (96 KB Flash)
"""

import os
import sys
import traceback
from collections import defaultdict
from pathlib import Path

import ida_auto
import ida_bytes
import ida_entry
import ida_funcs
import ida_ida
import ida_idaapi
import ida_lines
import ida_loader
import ida_nalt
import ida_name
import ida_offset
import ida_segment
import ida_ua
import ida_xref
import idautils
import idc

ROOT_DIR = Path(__file__).resolve().parent.parent
SCRIPTS_DIR = str(ROOT_DIR / "scripts")
if SCRIPTS_DIR not in sys.path:
    sys.path.insert(0, SCRIPTS_DIR)

from ida_export_common import export_full_database

OUT_DIR = str(ROOT_DIR / "decompiled" / "sub_cpu")
DB_PATH = os.path.join(OUT_DIR, "sub_cpu.i64")
LOG_PATH = os.path.join(OUT_DIR, "analysis_log.txt")

ROM_START = 0x000000
ROM_END = 0x018000
NUM_VECTORS = 113
BOOT_VEC_BASE = 0x000000
APP_VEC_BASE = 0x004000

log_lines = []


def log(msg: str):
    print(msg)
    log_lines.append(msg)


def setup_segments():
    """Configure H8S/20102 memory map segments."""
    rom_seg = ida_segment.getseg(ROM_START)
    bitness = rom_seg.bitness if rom_seg else 2
    log(f"[*] Initial ROM seg: start=0x{rom_seg.start_ea:08X} end=0x{rom_seg.end_ea:08X} "
        f"name={ida_segment.get_segm_name(rom_seg)} class={ida_segment.get_segm_class(rom_seg)} "
        f"bitness={bitness} ({16 << bitness}-bit)")

    if rom_seg:
        ida_segment.set_segm_name(rom_seg, "ROM")
        ida_segment.set_segm_class(rom_seg, "CODE")
        rom_seg.perm = ida_segment.SEGPERM_READ | ida_segment.SEGPERM_EXEC
        rom_seg.update()

    extra_segs = [
        ("IO_EXT", 0xFF0000, 0xFF0800, "DATA", ida_segment.SEGPERM_READ | ida_segment.SEGPERM_WRITE),
        ("RAM",    0xFFD000, 0xFFEFC0, "BSS",  ida_segment.SEGPERM_READ | ida_segment.SEGPERM_WRITE | ida_segment.SEGPERM_EXEC),
        ("IO_REG", 0xFFFE80, 0x1000000, "DATA", ida_segment.SEGPERM_READ | ida_segment.SEGPERM_WRITE),
    ]
    for name, start, end, sclass, perm in extra_segs:
        existing = ida_segment.getseg(start)
        if existing:
            log(f"[*] Segment at 0x{start:08X} already exists: {ida_segment.get_segm_name(existing)}")
            continue
        s = ida_segment.segment_t()
        s.start_ea = start
        s.end_ea = end
        s.bitness = bitness
        s.align = ida_segment.saRelByte
        s.comb = ida_segment.scPub
        s.perm = perm
        ok = ida_segment.add_segm_ex(s, name, sclass, ida_segment.ADDSEG_OR_DIE)
        log(f"[*] Created segment {name}: 0x{start:08X}..0x{end:08X} ({sclass}) ok={ok}")


def check_and_clean_default_names():
    """Check if h8.cfg injected H8/3644 register names into 0x00F770..0x00FFFF (inside our ROM!)."""
    cleaned = 0
    for ea, name in list(idautils.Names()):
        if 0x00F700 <= ea <= 0x00FFFF:
            # Verify bytes are 0xFF (erased flash)
            if ida_bytes.get_byte(ea) == 0xFF:
                ida_name.set_name(ea, "", ida_name.SN_NOWARN)
                cleaned += 1
    log(f"[*] Cleaned {cleaned} bogus default H8/3644 names in erased ROM 0x00F700..0x00FFFF")


def parse_vector_table(base_ea: int, prefix: str, tbl_name: str):
    """Parse 113-entry BE uint32 H8S Advanced Mode vector table."""
    ida_name.set_name(base_ea, tbl_name, ida_name.SN_NOCHECK | ida_name.SN_FORCE)
    target_to_vecs = defaultdict(list)

    for i in range(NUM_VECTORS):
        vec_ea = base_ea + i * 4
        val = ida_bytes.get_dword(vec_ea)
        target = val & 0x00FFFFFF

        ida_bytes.del_items(vec_ea, ida_bytes.DELIT_SIMPLE, 4)
        ida_bytes.create_dword(vec_ea, 4, True)

        if ROM_START <= target < ROM_END and (target & 1) == 0 and val != 0xFFFFFFFF and val != 0:
            ida_offset.op_plain_offset(vec_ea, 0, 0)
            ida_bytes.set_cmt(vec_ea, f"{prefix} Vector {i:03d} -> 0x{target:06X}", False)
            target_to_vecs[target].append(i)
        else:
            ida_bytes.set_cmt(vec_ea, f"{prefix} Vector {i:03d} (unused: 0x{val:08X})", False)

    log(f"[*] Parsed {tbl_name} @ 0x{base_ea:06X}: {len(target_to_vecs)} unique valid targets")

    # Create instructions, functions, and clean names for every vector target
    for target, vec_indices in sorted(target_to_vecs.items()):
        if 0 in vec_indices:
            fname = f"{prefix}_Vec_000_Reset"
        elif len(vec_indices) == 1:
            fname = f"{prefix}_Vec_{vec_indices[0]:03d}"
        elif len(vec_indices) <= 4:
            joined = "_".join(f"{idx:03d}" for idx in vec_indices)
            fname = f"{prefix}_Vec_{joined}"
        else:
            fname = f"{prefix}_Vec_Default"

        ida_ua.create_insn(target)
        ida_funcs.add_func(target)
        ida_name.set_name(target, fname, ida_name.SN_NOCHECK | ida_name.SN_FORCE)
        if 0 in vec_indices:
            ida_entry.add_entry(target, target, fname, True)
        # Ensure code/data xref from vector table to handler
        for idx in vec_indices:
            vec_ea = base_ea + idx * 4
            ida_xref.add_cref(vec_ea, target, ida_xref.fl_JN | ida_xref.XREF_USER)

    return target_to_vecs


def define_known_metadata():
    """Define known strings, I/O pointer tables, and trailer pointers."""
    # Trailer at 0x017FF0
    ida_bytes.del_items(0x017FF0, ida_bytes.DELIT_SIMPLE, 16)
    ida_bytes.create_strlit(0x017FF0, 9, ida_nalt.STRTYPE_C)
    ida_name.set_name(0x017FF0, "Firmware_Signature_Str", ida_name.SN_NOCHECK | ida_name.SN_FORCE)

    ida_bytes.create_dword(0x017FFC, 4, True)
    ida_offset.op_plain_offset(0x017FFC, 0, 0)
    ida_name.set_name(0x017FFC, "App_VectorTable_Ptr", ida_name.SN_NOCHECK | ida_name.SN_FORCE)

    # Bootloader strings (0x000500..0x000548) and flash block table (0x00054A..0x000571)
    boot_strs = [
        (0x000500, 10, "aCtcssAgc_0"),
        (0x000518, 10, "aPScanOn"),
        (0x000522, 10, "aCtcssAgc_1"),
        (0x00052C, 10, "aMskTrain"),
        (0x000536, 10, "aIcom3393s"),
        (0x000540, 9,  "aIcomInc"),
    ]
    for ea, slen, sname in boot_strs:
        ida_bytes.del_items(ea, ida_bytes.DELIT_SIMPLE, slen)
        ida_bytes.create_strlit(ea, slen, ida_nalt.STRTYPE_C)
        ida_name.set_name(ea, sname, ida_name.SN_NOCHECK | ida_name.SN_FORCE)

    ida_name.set_name(0x00054A, "Flash_EraseBlock_Tbl", ida_name.SN_NOCHECK | ida_name.SN_FORCE)

    # App version strings right after App vector table (0x0041C4..0x0041D5)
    ida_bytes.del_items(0x0041C4, ida_bytes.DELIT_SIMPLE, 18)
    ida_bytes.create_strlit(0x0041C4, 9, ida_nalt.STRTYPE_C)
    ida_name.set_name(0x0041C4, "App_Version_Str", ida_name.SN_NOCHECK | ida_name.SN_FORCE)
    ida_bytes.create_strlit(0x0041CD, 9, ida_nalt.STRTYPE_C)
    ida_name.set_name(0x0041CD, "App_SubVersion_Str", ida_name.SN_NOCHECK | ida_name.SN_FORCE)

    # App I/O register pointer table (0x0061D4..0x0061EB)
    ida_name.set_name(0x0061D4, "App_IO_RegPtr_Tbl", ida_name.SN_NOCHECK | ida_name.SN_FORCE)
    for ea in range(0x0061D4, 0x0061EC, 4):
        ida_bytes.del_items(ea, ida_bytes.DELIT_SIMPLE, 4)
        ida_bytes.create_dword(ea, 4, True)
        ida_offset.op_plain_offset(ea, 0, 0)

    # App banner string at 0x0062DE ("3393 SUB V3.41-E001.00-E00\0")
    ida_bytes.del_items(0x0062DE, ida_bytes.DELIT_SIMPLE, 27)
    ida_bytes.create_strlit(0x0062DE, 27, ida_nalt.STRTYPE_C)
    ida_name.set_name(0x0062DE, "App_Banner_Str", ida_name.SN_NOCHECK | ida_name.SN_FORCE)


def try_apply_flirt():
    """Try applying available H8 FLIRT signatures."""
    for sig in ("gnu", "coff"):
        try:
            res = ida_funcs.plan_to_apply_idasgn(sig)
            log(f"[*] FLIRT signature '{sig}': plan_to_apply_idasgn -> {res}")
        except Exception as e:
            log(f"[!] FLIRT '{sig}' error: {e}")


def is_all_ff(ea: int, length: int = 8) -> bool:
    bs = ida_bytes.get_bytes(ea, length)
    return bs is not None and all(b == 0xFF for b in bs)


def looks_like_h8s_prologue(ea: int) -> bool:
    """Check if bytes at ea match common H8S/2000 (Renesas H8C/GCC) function prologues."""
    if ea & 1:
        return False
    b0 = ida_bytes.get_byte(ea)
    b1 = ida_bytes.get_byte(ea + 1)
    b2 = ida_bytes.get_byte(ea + 2)
    b3 = ida_bytes.get_byte(ea + 3)
    w0 = (b0 << 8) | b1
    w1 = (b2 << 8) | b3

    # stm.l (erX-erY), @-er7 -> 01 10 6D F*, 01 20 6D F*, 01 30 6D F*
    if b0 == 0x01 and b1 in (0x10, 0x20, 0x30) and b2 == 0x6D and (b3 & 0xF0) == 0xF0:
        return True
    # push.l erX (mov.l erX, @-er7) -> 01 00 6D F0..F6
    if w0 == 0x0100 and b2 == 0x6D and 0xF0 <= b3 <= 0xF6:
        return True
    # push.w rX (mov.w rX, @-er7) -> 6D F0..F6 / 6D F8..FE
    if b0 == 0x6D and (b1 & 0xF0) == 0xF0 and (b1 & 0x07) != 7:
        return True
    # sub.l #imm, er7 -> 7A 37 xxxx xxxx, or sub.w #imm, r7 -> 79 37 xxxx, or subs #1/#2/#4, er7 -> 1B 07 / 1B 87 / 1B 97
    if w0 in (0x7A37, 0x7937, 0x1B07, 0x1B87, 0x1B97):
        return True
    return False


def can_decode_clean_block(start_ea: int, limit_ea: int, min_insns: int = 2) -> bool:
    """Dry-run decode from start_ea to see if it decodes cleanly to a branch/return."""
    ea = start_ea
    insns = 0
    while ea < limit_ea and insns < 64:
        if ea & 1:
            return False
        if ida_bytes.is_code(ida_bytes.get_flags(ea)):
            return insns >= 1
        if is_all_ff(ea, 4):
            return False
        insn = ida_ua.insn_t()
        sz = ida_ua.decode_insn(insn, ea)
        if sz <= 0 or (sz & 1):
            return False
        insns += 1
        mnem = insn.get_canon_mnem()
        if mnem in ("rts", "rte", "bra", "jmp"):
            return insns >= min_insns or mnem in ("rts", "rte")
        ea += sz
    return insns >= min_insns


def aggressive_discovery():
    """Iteratively discover functions, code gaps, pointer tables, and adopt orphan code."""
    ida_auto.auto_wait()

    # Check active non-FF regions for reporting
    scan_ranges = [
        (0x0001C4, 0x004000),
        (0x0041C4, 0x017FF0),
    ]

    for iteration in range(1, 12):
        new_items = 0

        # Pass A: Scan for 32-bit code pointer tables in unexplored/data areas
        for r_start, r_end in scan_ranges:
            ea = r_start
            while ea + 4 <= r_end:
                flags = ida_bytes.get_flags(ea)
                if not ida_bytes.is_code(flags) and not is_all_ff(ea, 4):
                    val = ida_bytes.get_dword(ea)
                    # Candidate 24-bit pointer into active code zones
                    if ((0x000572 <= val < 0x0018E0) or (0x0041D6 <= val < 0x006410)) and (val & 1) == 0:
                        # Check if target is already a function or looks like code
                        if ida_funcs.get_func(val) or looks_like_h8s_prologue(val):
                            # Check alignment and whether surrounded by valid pointers or data
                            if (ea & 1) == 0 and ida_bytes.is_unknown(flags):
                                # Only convert if target is already known code OR prologue
                                if ida_bytes.is_code(ida_bytes.get_flags(val)) or looks_like_h8s_prologue(val):
                                    ida_bytes.create_dword(ea, 4, True)
                                    ida_offset.op_plain_offset(ea, 0, 0)
                                    if not ida_bytes.is_code(ida_bytes.get_flags(val)):
                                        if ida_ua.create_insn(val) > 0:
                                            ida_funcs.add_func(val)
                                            new_items += 1
                                    ea += 4
                                    continue
                ea += 2

        # Pass B: Check immediately after every function end (rts/rte/bra/jmp) for contiguous next function
        # (Run to fixpoint before mid-gap prologue scan so functions with inner push.l loops stay intact!)
        contig_added = 0
        for fea in list(idautils.Functions()):
            f = ida_funcs.get_func(fea)
            if not f:
                continue
            cand = (f.end_ea + 1) & ~1
            if cand >= 0x017FF0:
                continue
            if ida_bytes.is_unknown(ida_bytes.get_flags(cand)) and not is_all_ff(cand, 4):
                in_code_zone = (0x000572 <= cand < 0x0018E0) or (0x0041D6 <= cand < 0x0061BC) or (0x006324 <= cand < 0x006410)
                if in_code_zone and can_decode_clean_block(cand, ROM_END, min_insns=1):
                    if ida_ua.create_insn(cand) > 0:
                        if ida_funcs.add_func(cand):
                            contig_added += 1
                            new_items += 1
                            ida_auto.auto_wait()

        # Pass C: Only if Pass B made no progress, scan for function prologues in remaining unexplored code regions
        if contig_added == 0:
            for r_start, r_end in scan_ranges:
                ea = r_start
                while ea < r_end:
                    flags = ida_bytes.get_flags(ea)
                    if ida_bytes.is_unknown(flags) and (ea & 1) == 0 and not is_all_ff(ea, 4):
                        if looks_like_h8s_prologue(ea) and can_decode_clean_block(ea, r_end, min_insns=2):
                            if ida_ua.create_insn(ea) > 0:
                                ida_funcs.add_func(ea)
                                new_items += 1
                                ida_auto.auto_wait()
                                f = ida_funcs.get_func(ea)
                                if f and f.end_ea > ea:
                                    ea = (f.end_ea + 1) & ~1
                                    continue
                    ea += 2

        # Pass D: Wrap any orphan code instructions into functions
        orphans_fixed = 0
        for head in idautils.Heads(ROM_START, ROM_END):
            if ida_bytes.is_code(ida_bytes.get_flags(head)) and ida_funcs.get_func(head) is None:
                if ida_funcs.add_func(head):
                    orphans_fixed += 1
                    new_items += 1

        ida_auto.auto_wait()
        log(f"[*] Discovery iter {iteration}: new_items={new_items}, orphans_fixed={orphans_fixed}, "
            f"total_funcs={len(list(idautils.Functions()))}")
        if new_items == 0:
            break


def dump_unexplored_active_gaps():
    """Report any remaining unexplored non-0xFF ranges so we can audit 100% of active bytes."""
    log("\n=== Remaining Unexplored Non-0xFF Gaps ===")
    ea = ROM_START
    while ea < ROM_END:
        if ida_bytes.is_unknown(ida_bytes.get_flags(ea)) and ida_bytes.get_byte(ea) != 0xFF:
            g_start = ea
            while ea < ROM_END and ida_bytes.is_unknown(ida_bytes.get_flags(ea)) and ida_bytes.get_byte(ea) != 0xFF:
                ea += 1
            raw = ida_bytes.get_bytes(g_start, min(ea - g_start, 32)) or b""
            log(f"  0x{g_start:06X}..0x{ea:06X} ({ea - g_start:4d} bytes): {raw.hex().upper()}")
        else:
            ea += 1


def dump_orphan_insns():
    """Report any remaining orphan code instructions."""
    orphans = []
    for head in idautils.Heads(ROM_START, ROM_END):
        if ida_bytes.is_code(ida_bytes.get_flags(head)) and ida_funcs.get_func(head) is None:
            dis = ida_lines.tag_remove(idc.generate_disasm_line(head, 0) or "")
            orphans.append((head, dis))
    log(f"\n=== Remaining Orphan Code Instructions ({len(orphans)}) ===")
    for ea, dis in orphans[:50]:
        log(f"  0x{ea:06X}: {dis}")


def main():
    Path(OUT_DIR).mkdir(parents=True, exist_ok=True)
    log(f"[*] Starting sub_cpu analysis. proc={ida_ida.inf_get_procname()}")

    ida_auto.auto_wait()
    setup_segments()
    check_and_clean_default_names()
    try_apply_flirt()

    define_known_metadata()
    parse_vector_table(BOOT_VEC_BASE, "Boot", "Boot_VecTbl")
    parse_vector_table(APP_VEC_BASE, "App", "App_VecTbl")

    aggressive_discovery()
    dump_unexplored_active_gaps()
    dump_orphan_insns()

    target_meta = {
        "name": "sub_cpu",
        "source_file": r"extracted\06_sub_fw.bin",
        "source_size": 98304,
        "target_id": "ICOM3393S",
        "mcu": "Renesas H8S/20102 (R4F20102NFA)",
        "arch": "Renesas H8S/2000 Advanced Mode (24-bit, Big-Endian)",
        "version": "1.00-E00",
        "load_base": "0x00000000",
        "bootloader_reset": "0x000010D2",
        "app_reset": "0x00006324",
    }

    summary = export_full_database(OUT_DIR, target_meta, try_decompile=False)
    log(f"[*] Summary: {summary}")

    ida_loader.save_database(DB_PATH, 0)
    log(f"[*] Saved database to {DB_PATH}")
    Path(LOG_PATH).write_text("\n".join(log_lines) + "\n", encoding="utf-8")


if __name__ == "__main__":
    try:
        main()
    except Exception:
        Path(OUT_DIR).mkdir(parents=True, exist_ok=True)
        Path(LOG_PATH).write_text("\n".join(log_lines) + "\nERROR:\n" + traceback.format_exc(), encoding="utf-8")
        raise
    finally:
        idc.qexit(0)
