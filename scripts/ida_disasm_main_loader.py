#!/usr/bin/env python3
"""
IDAPython 9.1 Full Disassembly & Export Script for ICOM IC-7100 MAIN CPU RAM Flash Loader.
Target: extracted/01_main_loader.bin (880 bytes, loaded at 0x0000027C..0x000005EC)
MCU:    Renesas RX610 (R5F56106WNBG), RXv1 core, Big-Endian data mode (MDE=0).

NOTE ON RX BIG-ENDIAN INSTRUCTION ENCODING:
On Renesas RX600 family MCUs in Big-Endian mode (MDE=0), instruction fetches always read
32-bit words in little-endian byte order, so Big-Endian firmware images store CODE sections
with every 32-bit aligned word byte-reversed (SW4: [b0,b1,b2,b3] -> [b3,b2,b1,b0]), while
DATA sections (strings, constants, vectors) are stored in standard Big-Endian byte order.
IDA's `rx` processor decodes sequential RX instruction bytes with little-endian immediates
(`inf_is_be() == False`). Therefore, CODE segments are loaded 32-bit word-swapped (SW4).
"""

import json
import sys
from pathlib import Path

ROOT_DIR = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT_DIR / "scripts"))

import ida_auto
import ida_bytes
import ida_entry
import ida_funcs
import ida_ida
import ida_idaapi
import ida_name
import ida_segment
import ida_ua
import idautils
import idc

from ida_export_common import export_full_database

BIN_PATH = ROOT_DIR / "extracted" / "01_main_loader.bin"
OUT_DIR = ROOT_DIR / "decompiled" / "main_loader"

LOAD_BASE = 0x0000027C
LOAD_END = 0x000005EC


def swap32_words(data: bytes) -> bytes:
    assert len(data) % 4 == 0, f"Code section length {len(data)} not 4-byte aligned"
    out = bytearray(len(data))
    for i in range(0, len(data), 4):
        out[i] = data[i + 3]
        out[i + 1] = data[i + 2]
        out[i + 2] = data[i + 1]
        out[i + 3] = data[i]
    return bytes(out)


def add_seg(start: int, end: int, name: str, sclass: str, perm: int):
    seg = ida_segment.segment_t()
    seg.start_ea = start
    seg.end_ea = end
    seg.bitness = 1  # 32-bit
    seg.perm = perm
    seg.align = ida_segment.saRelByte
    seg.comb = ida_segment.scPub
    if not ida_segment.add_segm_ex(seg, name, sclass, ida_segment.ADDSEG_OR_DIE):
        raise RuntimeError(f"Failed to add segment {name} (0x{start:08X}..0x{end:08X})")


def collapse_uninit_segment(start: int, end: int, keep_eas):
    """Turn large unreferenced runs in uninitialized segments into byte arrays so flat .asm stays compact."""
    cuts = sorted({e for e in keep_eas if start < e < end})
    pts = [start] + cuts + [end]
    for a, b in zip(pts, pts[1:]):
        if a in keep_eas:
            ida_bytes.create_byte(a, 1)
            if b - a > 1:
                ida_bytes.create_byte(a + 1, b - a - 1)
        else:
            ida_bytes.create_byte(a, b - a)


def main():
    raw = BIN_PATH.read_bytes()
    assert len(raw) == (LOAD_END - LOAD_BASE), f"Unexpected size {len(raw)}"
    sw4 = swap32_words(raw)

    # RX instruction stream & immediates are always little-endian in IDA's rx module
    ida_ida.inf_set_be(False)

    # Clear IDA's auto-created default binary segment
    for seg_ea in list(idautils.Segments()):
        ida_segment.del_segm(seg_ea, ida_segment.SEGMOD_KILL)

    RW = ida_segment.SEGPERM_READ | ida_segment.SEGPERM_WRITE
    RWX = RW | ida_segment.SEGPERM_EXEC
    RO = ida_segment.SEGPERM_READ

    # RX610 Memory Map for RAM Flash Loader
    add_seg(0x00000000, LOAD_BASE, "RAM_LO", "BSS", RWX)
    add_seg(LOAD_BASE, LOAD_END, "RAM_LOADER", "CODE", RWX)
    add_seg(LOAD_END, 0x00020000, "RAM_HI", "BSS", RW)
    add_seg(0x00080000, 0x00100000, "IO_REG", "DATA", RW)
    add_seg(0x007FC000, 0x00800000, "FCU_REG", "DATA", RW)
    add_seg(0x00F00000, 0x01000000, "FLASH_PE", "DATA", RW)
    add_seg(0xFFF00000, 0x100000000, "FLASH_READ", "DATA", RO)

    # Load SW4 code bytes into RAM_LOADER
    ida_bytes.put_bytes(LOAD_BASE, sw4)

    # Name key RX610 hardware registers referenced by loader
    hw_names = {
        0x00000000: "ram_verify_fail_hook",
        0x00088028: "WDT_TCSR_WINA",
        0x0008802A: "WDT_RSTCSR_WINA",
        0x00088250: "SCI2_SMR",
        0x00088252: "SCI2_SCR",
        0x00088253: "SCI2_TDR",
        0x00088254: "SCI2_SSR",
        0x00088255: "SCI2_RDR",
        0x0008C003: "PORT3_BASE",
        0x0008C043: "PORT3_PORT",
        0x0008C288: "FLASH_FMODR",
        0x0008C289: "FLASH_FASTAT",
        0x007FC410: "FCU_FSTATR_BASE",
        0x007FFFB0: "FCU_FSTATR0",
        0x007FFFB1: "FCU_FSTATR1",
        0x007FFFB2: "FCU_FENTRYR",
        0x007FFFB4: "FCU_FPROTR",
        0x007FFFB6: "FCU_FRESETR",
        0x00F00000: "FLASH_PE_CMD_BASE",
        0xFFF00000: "FLASH_ROM_READ_BASE",
    }
    for ea, nm in hw_names.items():
        ida_name.set_name(ea, nm, ida_name.SN_NOCHECK | ida_name.SN_NOWARN)

    # Seed entry point and known function starts in RAM_LOADER
    known_funcs = [
        (0x0000027C, "loader_main"),
        (0x00000320, "sci_send_byte"),
        (0x00000341, "delay_ms"),
        (0x00000359, "cmd_dispatch"),
        (0x0000040C, "verify_flash_page"),
        (0x00000460, "fcu_reset"),
        (0x00000480, "fcu_wait_ready"),
        (0x000004F9, "fcu_enter_read_mode"),
        (0x0000051E, "fcu_enter_pe_mode"),
        (0x0000053D, "fcu_program_256b"),
        (0x00000597, "flash_program_and_verify"),
    ]

    ida_entry.add_entry(0x0000027C, 0x0000027C, "loader_main", True)

    # Linearly decode every instruction in RAM_LOADER first
    ea = LOAD_BASE
    while ea < LOAD_END:
        sz = ida_ua.create_insn(ea)
        ea += sz if sz > 0 else 1

    ida_auto.auto_wait()

    # Create all functions cleanly
    for fea, fname in known_funcs:
        ida_funcs.add_func(fea)
        ida_name.set_name(fea, fname, ida_name.SN_NOCHECK | ida_name.SN_NOWARN)

    # Mark timeout constant 0x1599A (88,474 loop ticks) at 0x00000586 as a plain number, not RAM offset
    idc.op_num(0x00000586, 0)
    ida_auto.auto_wait()

    # Verify no orphan instructions remain
    for head in idautils.Heads(LOAD_BASE, LOAD_END):
        if ida_bytes.is_code(ida_bytes.get_flags(head)) and ida_funcs.get_func(head) is None:
            ida_funcs.add_func(head)
    ida_auto.auto_wait()

    # Collapse uninitialized context segments into compact arrays around named/xref'd EAs
    keep_eas = set(hw_names.keys())
    for seg_ea in idautils.Segments():
        seg = ida_segment.getseg(seg_ea)
        if not seg or seg.start_ea == LOAD_BASE:
            continue
        for ea_n, _ in idautils.Names():
            if seg.start_ea <= ea_n < seg.end_ea:
                keep_eas.add(ea_n)
        collapse_uninit_segment(seg.start_ea, seg.end_ea, keep_eas)

    ida_auto.auto_wait()

    target_meta = {
        "name": "main_loader",
        "role": "MAIN CPU RAM Flash Loader",
        "target_id": "ICOM3393M",
        "mcu": "Renesas RX610 (R5F56106WNBG)",
        "arch": "Renesas RXv1 (Big-Endian data, SW4 code)",
        "source_bin": str(BIN_PATH),
        "load_base": f"0x{LOAD_BASE:08X}",
        "load_end": f"0x{LOAD_END:08X}",
        "binary_size": len(raw),
        "code_byte_order": "32-bit word-swapped (SW4) for RX610 Big-Endian instruction fetch",
    }

    summary = export_full_database(str(OUT_DIR), target_meta, try_decompile=False)

    # Work around ida_export_common.py line 278 shadowing `target_name` for the flat .asm filename
    expected_asm = OUT_DIR / "main_loader.asm"
    actual_asm = OUT_DIR / summary["flat_asm_file"]
    if actual_asm.exists() and actual_asm != expected_asm:
        if expected_asm.exists():
            expected_asm.unlink()
        actual_asm.rename(expected_asm)
        summary["flat_asm_file"] = expected_asm.name
        summary["flat_asm_size_bytes"] = expected_asm.stat().st_size
        (OUT_DIR / "summary.json").write_text(json.dumps(summary, indent=2), encoding="utf-8")

    idc.qexit(0)


if __name__ == "__main__":
    main()
