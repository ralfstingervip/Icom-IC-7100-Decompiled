#!/usr/bin/env python3
"""
IDA Pro 9.1 IDAPython script for ICOM IC-7100 SUB CPU RAM Flash Loader (03_sub_loader.bin).
MCU: Renesas H8S/20102 (R4F20102NFA), H8S/2000 Core, Advanced Mode (24-bit), Big-Endian.
Processor: -ph8s300a
Exact RAM load address: 0x00FFE0FC..0x00FFE5AA (1,198 bytes / 0x4AE)
Entry point: 0x00FFE0FC (confirmed from sub_cpu bootloader sub_1674 @ 0x00001698 / 0x000016C4)
"""

import os
import sys
import traceback
from pathlib import Path

import ida_auto
import ida_bytes
import ida_entry
import ida_funcs
import ida_ida
import ida_lines
import ida_loader
import ida_name
import ida_segment
import ida_ua
import idautils
import idc

ROOT_DIR = Path(__file__).resolve().parent.parent
SCRIPTS_DIR = str(ROOT_DIR / "scripts")
if SCRIPTS_DIR not in sys.path:
    sys.path.insert(0, SCRIPTS_DIR)

from ida_export_common import export_full_database

BIN_PATH = str(ROOT_DIR / "extracted" / "03_sub_loader.bin")
OUT_DIR = str(ROOT_DIR / "decompiled" / "sub_loader")
DB_PATH = os.path.join(OUT_DIR, "sub_loader.i64")
LOG_PATH = os.path.join(OUT_DIR, "analysis_log.txt")

LOADER_START = 0x00FFE0FC
LOADER_END = 0x00FFE5AA

log_lines = []


def log(msg: str):
    print(msg)
    log_lines.append(msg)


def setup_exact_memory_map():
    """Replace initial 0x0-based temp segment with exact H8S/20102 RAM/IO map at 0x00FFE0FC."""
    ida_auto.enable_auto(False)

    orig_seg = ida_segment.get_first_seg()
    bitness = orig_seg.bitness if orig_seg else 1
    log(f"[*] Initial seg: start=0x{orig_seg.start_ea:08X} end=0x{orig_seg.end_ea:08X} "
        f"bitness={bitness} ({16 << bitness}-bit)")

    # Delete all initial temporary segments (loaded at 0x0)
    for seg_ea in list(idautils.Segments()):
        ok = ida_segment.del_segm(seg_ea, ida_segment.SEGMOD_KILL)
        log(f"[*] Deleted initial temp segment @ 0x{seg_ea:08X}: ok={ok}")

    # Create exact H8S/20102 memory map
    segs = [
        ("IO_EXT", 0x00FF0000, 0x00FF0800, "DATA", ida_segment.SEGPERM_READ | ida_segment.SEGPERM_WRITE),
        ("RAM_LO", 0x00FFD000, 0x00FFE0FC, "BSS",  ida_segment.SEGPERM_READ | ida_segment.SEGPERM_WRITE | ida_segment.SEGPERM_EXEC),
        ("LOADER", LOADER_START, LOADER_END, "CODE", ida_segment.SEGPERM_READ | ida_segment.SEGPERM_WRITE | ida_segment.SEGPERM_EXEC),
        ("RAM_HI", 0x00FFE5AA, 0x00FFEFC0, "BSS",  ida_segment.SEGPERM_READ | ida_segment.SEGPERM_WRITE),
        ("IO_REG", 0x00FFFE80, 0x01000000, "DATA", ida_segment.SEGPERM_READ | ida_segment.SEGPERM_WRITE),
    ]
    for name, start, end, sclass, perm in segs:
        s = ida_segment.segment_t()
        s.start_ea = start
        s.end_ea = end
        s.bitness = bitness
        s.align = ida_segment.saRelByte
        s.comb = ida_segment.scPub
        s.perm = perm
        ok = ida_segment.add_segm_ex(s, name, sclass, ida_segment.ADDSEG_OR_DIE)
        log(f"[*] Created segment {name}: 0x{start:08X}..0x{end:08X} ({sclass}) ok={ok}")

    # Load exact raw bytes at 0x00FFE0FC
    raw = Path(BIN_PATH).read_bytes()
    assert len(raw) == (LOADER_END - LOADER_START), (
        f"Size mismatch: {len(raw)} != {LOADER_END - LOADER_START}"
    )
    ida_bytes.put_bytes(LOADER_START, raw)
    verify = ida_bytes.get_bytes(LOADER_START, 16)
    log(f"[*] Loaded {len(raw)} bytes at 0x{LOADER_START:08X}; first 16B = {verify.hex().upper()}")

    ida_auto.enable_auto(True)


def can_decode_clean_block(start_ea: int, limit_ea: int) -> bool:
    ea = start_ea
    insns = 0
    while ea < limit_ea and insns < 64:
        if ea & 1:
            return False
        if ida_bytes.is_code(ida_bytes.get_flags(ea)):
            return insns >= 1
        insn = ida_ua.insn_t()
        sz = ida_ua.decode_insn(insn, ea)
        if sz <= 0 or (sz & 1):
            return False
        insns += 1
        mnem = insn.get_canon_mnem()
        if mnem in ("rts", "rte", "bra", "jmp"):
            return True
        ea += sz
    return insns >= 2


def disassemble_loader():
    """Disassemble 100% of sub_loader starting from confirmed entry point 0x00FFE0FC."""
    ida_entry.add_entry(LOADER_START, LOADER_START, "SubLoader_Entry", True)
    ida_ua.create_insn(LOADER_START)
    ida_funcs.add_func(LOADER_START)
    ida_name.set_name(LOADER_START, "SubLoader_Entry", ida_name.SN_NOCHECK | ida_name.SN_FORCE)

    ida_auto.plan_and_wait(LOADER_START, LOADER_END)
    ida_auto.auto_wait()

    for iteration in range(1, 10):
        new_items = 0

        # Pass A: Contiguous functions right after existing function ends
        for fea in list(idautils.Functions(LOADER_START, LOADER_END)):
            f = ida_funcs.get_func(fea)
            if not f:
                continue
            cand = (f.end_ea + 1) & ~1
            if cand < LOADER_END and ida_bytes.is_unknown(ida_bytes.get_flags(cand)):
                if can_decode_clean_block(cand, LOADER_END):
                    if ida_ua.create_insn(cand) > 0:
                        if ida_funcs.add_func(cand):
                            new_items += 1
                            ida_auto.auto_wait()

        # Pass B: Any remaining unexplored even addresses that decode cleanly
        if new_items == 0:
            ea = LOADER_START
            while ea < LOADER_END:
                if ida_bytes.is_unknown(ida_bytes.get_flags(ea)) and (ea & 1) == 0:
                    if can_decode_clean_block(ea, LOADER_END):
                        if ida_ua.create_insn(ea) > 0:
                            if ida_funcs.add_func(ea):
                                new_items += 1
                                ida_auto.auto_wait()
                                f = ida_funcs.get_func(ea)
                                if f and f.end_ea > ea:
                                    ea = (f.end_ea + 1) & ~1
                                    continue
                ea += 2

        # Pass C: Wrap any orphan code instructions into functions
        orphans_fixed = 0
        for head in idautils.Heads(LOADER_START, LOADER_END):
            if ida_bytes.is_code(ida_bytes.get_flags(head)) and ida_funcs.get_func(head) is None:
                if ida_funcs.add_func(head):
                    orphans_fixed += 1
                    new_items += 1

        ida_auto.auto_wait()
        log(f"[*] Discovery iter {iteration}: new_items={new_items}, orphans_fixed={orphans_fixed}, "
            f"total_funcs={len(list(idautils.Functions(LOADER_START, LOADER_END)))}")
        if new_items == 0:
            break

    # Ensure entry point name persists after auto-analysis
    ida_name.set_name(LOADER_START, "SubLoader_Entry", ida_name.SN_NOCHECK | ida_name.SN_FORCE)
    ida_auto.auto_wait()

    # Report any remaining unexplored bytes in LOADER
    log("\n=== Remaining Unexplored Bytes in LOADER (0xFFE0FC..0xFFE5AA) ===")
    ea = LOADER_START
    while ea < LOADER_END:
        if ida_bytes.is_unknown(ida_bytes.get_flags(ea)):
            g_start = ea
            while ea < LOADER_END and ida_bytes.is_unknown(ida_bytes.get_flags(ea)):
                ea += 1
            raw = ida_bytes.get_bytes(g_start, ea - g_start) or b""
            log(f"  0x{g_start:06X}..0x{ea:06X} ({ea - g_start} bytes): {raw.hex().upper()}")
        else:
            ea += 1


def main():
    Path(OUT_DIR).mkdir(parents=True, exist_ok=True)
    log(f"[*] Starting sub_loader analysis. proc={ida_ida.inf_get_procname()}")

    ida_auto.auto_wait()
    setup_exact_memory_map()
    disassemble_loader()

    target_meta = {
        "name": "sub_loader",
        "source_file": r"extracted\03_sub_loader.bin",
        "source_size": 1198,
        "target_id": "ICOM3393S",
        "mcu": "Renesas H8S/20102 (R4F20102NFA)",
        "arch": "Renesas H8S/2000 Advanced Mode (24-bit, Big-Endian)",
        "version": "RAM-loader",
        "load_base": "0x00FFE0FC",
        "load_end": "0x00FFE5AA",
        "entry_point": "0x00FFE0FC",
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
