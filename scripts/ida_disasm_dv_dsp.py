#!/usr/bin/env python3
"""
IDAPython 9.1 Full Disassembly & Export Script for ICOM IC-7100 DV DSP Firmware
(Texas Instruments TMS320VC5505 / TMS320C5515, processor module: TMS32055).

Supports both C55x SPI boot tables extracted in extracted/manifest.json:
  - "app"   -> decompiled/dv_dsp/       (Application firmware, 10 sections)
  - "boot0" -> decompiled/dv_dsp_boot/  (Stage-1 Bootloader, 5 sections)

Usage (headless IDA Pro 9.1):
  idat.exe -A -c -pTMS32055 -o"<out_dir>/<target>.i64" \
      -S"scripts/ida_disasm_dv_dsp.py <app|boot0>" \
      "<seed_binary>"
"""

import json
import struct
import sys
from pathlib import Path

import ida_auto
import ida_bytes
import ida_entry
import ida_funcs
import ida_ida
import ida_idaapi
import ida_lines
import ida_name
import ida_nalt
import ida_segment
import ida_ua
import ida_xref
import idautils
import idc

ROOT_DIR = Path(__file__).resolve().parent.parent
SCRIPTS_DIR = ROOT_DIR / "scripts"
if str(SCRIPTS_DIR) not in sys.path:
    sys.path.insert(0, str(SCRIPTS_DIR))

from ida_export_common import export_full_database


# Verified TMS320VC5505 / TMS320C5515 interrupt vector table (IVPD/IVPH, 32 x 8 bytes)
C5505_VECTORS = [
    (0,  "RESET",   "Hardware/Software Reset (SINT0)"),
    (1,  "NMI",     "Non-Maskable Interrupt (SINT1)"),
    (2,  "INT0",    "External User Interrupt 0 (SINT2)"),
    (3,  "INT1",    "External User Interrupt 1 (SINT3)"),
    (4,  "TINT",    "Timer Aggregated Interrupt (SINT4)"),
    (5,  "PROG0",   "Programmable Interrupt 0 - I2S0 TX / MMC0 (SINT5)"),
    (6,  "UART",    "UART Interrupt (SINT6)"),
    (7,  "PROG1",   "Programmable Interrupt 1 - I2S0 RX / MMC0 SDIO (SINT7)"),
    (8,  "DMA",     "DMA Aggregated Interrupt (SINT8)"),
    (9,  "PROG2",   "Programmable Interrupt 2 - I2S1 TX / MMC1 (SINT9)"),
    (10, "CoProc",  "Coprocessor / Reserved (SINT10)"),
    (11, "PROG3",   "Programmable Interrupt 3 - I2S1 RX / MMC1 SDIO (SINT11)"),
    (12, "LCD",     "LCD Controller Interrupt (SINT12)"),
    (13, "SARADC",  "SAR ADC Interrupt (SINT13)"),
    (14, "XMT2",    "I2S2 Transmit Interrupt (SINT14)"),
    (15, "RCV2",    "I2S2 Receive Interrupt (SINT15)"),
    (16, "XMT3",    "I2S3 Transmit Interrupt (SINT16)"),
    (17, "RCV3",    "I2S3 Receive Interrupt (SINT17)"),
    (18, "RTC",     "Real-Time Clock Interrupt (SINT18)"),
    (19, "SPI",     "SPI Interrupt (SINT19)"),
    (20, "USB",     "USB Interrupt (SINT20)"),
    (21, "GPIO",    "GPIO Aggregated Interrupt (SINT21)"),
    (22, "EMIF",    "EMIF Error Interrupt (SINT22)"),
    (23, "I2C",     "I2C Interrupt (SINT23)"),
    (24, "BERR",    "Bus Error Interrupt (SINT24)"),
    (25, "DLOG",    "Emulation Data Log Interrupt (SINT25)"),
    (26, "RTOS",    "Emulation RTOS Interrupt (SINT26)"),
    (27, "RTDXRCV", "RTDX Receive Interrupt (SINT27)"),
    (28, "RTDXXMT", "RTDX Transmit Interrupt (SINT28)"),
    (29, "EMUINT",  "Emulation Interrupt (SINT29)"),
    (30, "SINT30",  "Software Interrupt 30"),
    (31, "SINT31",  "Software Interrupt 31"),
]

# Verified TMS320C55x CPU Memory-Mapped Registers (word addr * 2 = byte addr in MMR 0x0000..0x00BF)
# Cross-checked directly against IDA Pro 9.1 TMS32055 processor module & TI SPRU371F Table 3-1
C55X_MMRS = {
    0x00: "MMR_IER0",
    0x02: "MMR_IFR0",
    0x04: "MMR_ST0_55",
    0x06: "MMR_ST1_55",
    0x08: "MMR_ST3_55",
    0x10: "MMR_AC0L",
    0x12: "MMR_AC0H",
    0x14: "MMR_AC0G",
    0x16: "MMR_AC1L",
    0x18: "MMR_AC1H",
    0x1A: "MMR_AC1G",
    0x1E: "MMR_TRN0",
    0x20: "MMR_AR0",
    0x22: "MMR_AR1",
    0x24: "MMR_AR2",
    0x26: "MMR_AR3",
    0x28: "MMR_AR4",
    0x2A: "MMR_AR5",
    0x2C: "MMR_AR6",
    0x2E: "MMR_AR7",
    0x32: "MMR_BK03",
    0x34: "MMR_BRC0",
    0x40: "MMR_T0",
    0x42: "MMR_T1",
    0x44: "MMR_T2",
    0x46: "MMR_T3",
    0x48: "MMR_AC2L",
    0x4A: "MMR_AC2H",
    0x4C: "MMR_AC2G",
    0x4E: "MMR_CDP",
    0x50: "MMR_AC3L",
    0x52: "MMR_AC3H",
    0x54: "MMR_AC3G",
    0x60: "MMR_BK47",
    0x62: "MMR_BKC",
    0x64: "MMR_BSA01",
    0x66: "MMR_BSA23",
    0x68: "MMR_BSA45",
    0x6A: "MMR_BSA67",
    0x6C: "MMR_BSAC",
    0x70: "MMR_TRN1",
    0x72: "MMR_BRC1",
    0x74: "MMR_BRS1",
    0x76: "MMR_CSR",
    0x78: "MMR_RSA0H",
    0x7A: "MMR_RSA0L",
    0x7C: "MMR_REA0H",
    0x7E: "MMR_REA0L",
    0x80: "MMR_RSA1H",
    0x82: "MMR_RSA1L",
    0x84: "MMR_REA1H",
    0x86: "MMR_REA1L",
    0x88: "MMR_RPTC",
    0x8A: "MMR_IER1",
    0x8C: "MMR_IFR1",
    0x8E: "MMR_DBIER0",
    0x90: "MMR_DBIER1",
    0x92: "MMR_IVPD",
    0x94: "MMR_IVPH",
    0x96: "MMR_ST2_55",
    0x98: "MMR_SSP",
    0x9A: "MMR_SP",
    0x9C: "MMR_SPH",
    0x9E: "MMR_CDPH",
}

# Section classification for each boot table: (seg_name, seg_class, role)
SECTION_SPECS = {
    "app": {
        0: ("app_sec00_ver",        "DATA", "version_strings"),
        1: ("app_sec01_vecs",       "DATA", "vector_table"),
        2: ("app_sec02_const",      "DATA", "const_words"),
        3: ("app_sec03_text_daram", "CODE", "code"),
        4: ("app_sec04_switch",     "DATA", "switch_table"),
        5: ("app_sec05_text",       "CODE", "code"),
        6: ("app_sec06_const",      "DATA", "const_words"),
        7: ("app_sec07_rts",        "CODE", "code"),
        8: ("app_sec08_cinit",      "DATA", "cinit"),
        9: ("app_sec09_vocoder",    "CODE", "code"),
    },
    "boot0": {
        0: ("boot0_sec00_text",     "CODE", "code"),
        1: ("boot0_sec01_rts",      "CODE", "code"),
        2: ("boot0_sec02_const",    "DATA", "const_words"),
        3: ("boot0_sec03_cinit",    "DATA", "cinit"),
        4: ("boot0_sec04_vecs",     "DATA", "vector_table"),
    },
}

# Known semantic ISR / runtime names
KNOWN_NAMES = {
    "app": {
        0x019A1C: "_c_int00",
        0x019883: "_auto_init",
        0x019A73: "__TI_stub_ret",
        0x016DCB: "isr_INT0",
        0x015D28: "isr_PROG0_I2S0_TX",
        0x015FAD: "isr_PROG1_I2S0_RX",
        0x01668A: "isr_PROG2_3_I2S1",
        0x016E1C: "isr_unhandled",
    },
    "boot0": {
        0x00F2AA: "_c_int00",
        0x00F1D4: "_auto_init",
        0x00F301: "__TI_stub_ret",
        0x00EEC8: "isr_PROG2_3_I2S1",
        0x00F1CF: "isr_unhandled",
    },
}


def set_name_safe(ea: int, name: str):
    ida_name.set_name(ea, name, ida_name.SN_NOCHECK | ida_name.SN_NOWARN | ida_name.SN_FORCE)


def add_segment(start_ea: int, end_ea: int, name: str, sclass: str, perm: int):
    seg = ida_segment.segment_t()
    seg.start_ea = start_ea
    seg.end_ea = end_ea
    seg.bitness = 0  # 16-bit segment bitness (matches IDA TMS32055 default)
    seg.perm = perm
    ok = ida_segment.add_segm_ex(seg, name, sclass, ida_segment.ADDSEG_OR_DIE)
    if not ok:
        raise RuntimeError(f"Failed to add segment {name} @ 0x{start_ea:06X}..0x{end_ea:06X}")
    return ida_segment.getseg(start_ea)


def setup_mmr_segment():
    add_segment(0x000000, 0x0000C0, "MMR", "DATA", ida_segment.SEGPERM_READ | ida_segment.SEGPERM_WRITE)
    for off in range(0, 0xC0, 2):
        ida_bytes.create_word(off, 2)
    for ea, nm in C55X_MMRS.items():
        set_name_safe(ea, nm)


def format_version_section(ba: int, data: bytes):
    """app_sec00: two 10-word UTF-16BE version strings ('1.00-0000' and '2.00-0000')."""
    # Try IDA UTF-16BE string literals or fallback to words with comments
    for idx, (off, label) in enumerate([(0, "g_dv_dsp_ver_1"), (20, "g_dv_dsp_ver_2")]):
        ea = ba + off
        chunk = data[off:off + 20]
        text = chunk.decode("utf-16-be", errors="replace").rstrip("\x00")
        ida_bytes.del_items(ea, ida_bytes.DELIT_SIMPLE, 20)
        # Create as UTF-16 string literal if supported, else 16-bit words
        created = ida_bytes.create_strlit(ea, 20, ida_nalt.STRTYPE_C_16)
        if not created:
            for w in range(0, 20, 2):
                ida_bytes.create_word(ea + w, 2)
        set_name_safe(ea, label)
        idc.set_cmt(ea, f"DV DSP version string {idx + 1} (UTF-16BE): {text!r}", 1)


def format_vector_table(ba: int, data: bytes, mode: str):
    """Format C55x 32x8-byte interrupt vector table, add xrefs, and return unique target EAs."""
    targets = set()
    known = KNOWN_NAMES.get(mode, {})
    for vec_idx, vec_name, vec_desc in C5505_VECTORS:
        ea = ba + vec_idx * 8
        slot = data[vec_idx * 8:(vec_idx + 1) * 8]
        tag = slot[0]
        target = (slot[1] << 16) | (slot[2] << 8) | slot[3]
        tail = struct.unpack(">I", slot[4:8])[0]

        ida_bytes.del_items(ea, ida_bytes.DELIT_SIMPLE, 8)
        ida_bytes.create_dword(ea, 4)
        ida_bytes.create_dword(ea + 4, 4)
        set_name_safe(ea, f"ivec_{vec_idx:02d}_{vec_name}")

        tname = known.get(target, f"sub_{target:X}")
        idc.set_cmt(
            ea,
            f"C55x Vector #{vec_idx} {vec_name}: {vec_desc} | tag=0x{tag:02X} -> 0x{target:06X} ({tname}), tail=0x{tail:08X} (NOP_16 || NOP_16)",
            1,
        )
        # Add code xref from vector slot to target handler
        ida_xref.add_cref(ea, target, ida_xref.fl_JF)
        targets.add(target)
    return sorted(targets)


def format_switch_table(ba: int, data: bytes):
    """Format app_sec04 (.switch): 42 x 32-bit big-endian code byte addresses."""
    targets = []
    # 3 descending switch tables in app_sec04: offsets 0x00 (17), 0x44 (14), 0x7C (11)
    table_starts = {0x00: "jpt_switch_0", 0x44: "jpt_switch_1", 0x7C: "jpt_switch_2"}
    for off in range(0, len(data), 4):
        ea = ba + off
        val = struct.unpack_from(">I", data, off)[0]
        ida_bytes.del_items(ea, ida_bytes.DELIT_SIMPLE, 4)
        ida_bytes.create_dword(ea, 4)
        if off in table_starts:
            set_name_safe(ea, table_starts[off])
        idc.set_cmt(ea, f"Switch target -> 0x{val:06X}", 0)
        if 0x000100 <= val < 0x050000:
            ida_xref.add_cref(ea, val, ida_xref.fl_JF)
            targets.append(val)
    return targets


def format_cinit_table(ba: int, data: bytes):
    """Parse and annotate TI C55x .cinit auto-initialization table."""
    set_name_safe(ba, "_cinit_table")
    words = struct.unpack(f">{len(data) // 2}H", data)
    code_ptrs = []
    # Format all words first
    ida_bytes.del_items(ba, ida_bytes.DELIT_SIMPLE, len(data))
    for off in range(0, len(data), 2):
        ida_bytes.create_word(ba + off, 2)

    i = 0
    rec_idx = 0
    while i < len(words):
        rec_ea = ba + i * 2
        cnt = words[i]
        i += 1
        if cnt == 0:
            idc.set_cmt(rec_ea, ".cinit terminator (count = 0)", 0)
            break
        if i + 2 + cnt > len(words):
            break
        w1 = words[i]
        w2 = words[i + 1]
        i += 2
        dst_word = (w1 << 8) | (w2 >> 8)
        dst_byte = dst_word * 2
        flags = w2 & 0xFF
        vals = words[i:i + cnt]
        i += cnt
        vals_hex = " ".join(f"{v:04X}" for v in vals)
        idc.set_cmt(
            rec_ea,
            f".cinit[{rec_idx}]: count={cnt} words -> word 0x{dst_word:06X} (byte 0x{dst_byte:06X}), flags=0x{flags:02X} | data=[{vals_hex}]",
            0,
        )
        # Add data xref to destination RAM address
        if 0x0000C0 <= dst_byte < 0x050000:
            ida_xref.add_dref(rec_ea, dst_byte, ida_xref.dr_O)
        # Detect 32-bit code pointer initializers (e.g., __TI_cleanup_ptr / __TI_dtors_ptr)
        if cnt == 2:
            val32 = (vals[0] << 16) | vals[1]
            if 0x00E000 <= val32 < 0x02B636:
                seg = ida_segment.getseg(val32)
                if seg and ida_segment.get_segm_class(seg) == "CODE":
                    code_ptrs.append(val32)
        rec_idx += 1
    return code_ptrs


def format_const_words(ba: int, length: int):
    """Format pure constant data section as 16-bit words."""
    ida_bytes.del_items(ba, ida_bytes.DELIT_SIMPLE, length)
    for off in range(0, length - 1, 2):
        ida_bytes.create_word(ba + off, 2)
    if length & 1:
        ida_bytes.create_byte(ba + length - 1, 1)


def is_padding_bytes(raw: bytes) -> bool:
    """Detect pure inter-function C55x alignment padding sequences (NOP/NOP_16/0x00)."""
    if not raw:
        return True
    i = 0
    n = len(raw)
    while i < n:
        if raw[i] in (0x20, 0x21, 0x00):
            i += 1
        elif i + 1 < n and raw[i] == 0x5E and raw[i + 1] == 0x80:
            i += 2
        elif i + 1 < n and raw[i] == 0x5F and raw[i + 1] == 0x80:
            i += 2
        else:
            return False
    return True


def fix_auto_init_port_qualifier(auto_init_ea: int):
    """
    TI C55x RTS _auto_init contains:
      rpt CSR               (48 00)
      mov *AR0+, port(*AR6+) (80 07 14 9A)
      b   loc_loop          (4A 57)
    IDA's TMS32055 processor module decodes 80 07 14 (3 bytes) and leaves the
    1-byte port() qualifier 0x9A undecoded. Annotate 0x9A cleanly and decode
    the following branch so the entire _auto_init routine is properly modeled.
    """
    # Search for pattern 48 00 80 07 14 9A 4A 57 inside [auto_init_ea, auto_init_ea + 0x50]
    pat = bytes.fromhex("48008007149a4a57")
    blob = ida_bytes.get_bytes(auto_init_ea, 0x50) or b""
    idx = blob.find(pat)
    if idx < 0:
        return None
    qual_ea = auto_init_ea + idx + 5  # the 0x9A byte
    branch_ea = qual_ea + 1           # the 4A 57 (b loc_loop)
    ida_bytes.del_items(qual_ea, ida_bytes.DELIT_SIMPLE, 1)
    ida_bytes.create_byte(qual_ea, 1)
    idc.set_cmt(qual_ea, "C55x port() qualifier byte (0x9A) for preceding mov *AR0+, port(*AR6+)", 1)
    ida_ua.create_insn(branch_ea)
    ida_auto.auto_wait()
    return qual_ea


def fix_parallel_branch_slots(code_ranges):
    """
    In TI C55x, a short/long branch (e.g. 'b loc_xxx') can execute a 2-byte
    instruction in parallel ('|| mov ...') sitting immediately after the branch.
    IDA's auto-analyzer stops linear flow at unconditional 'b' and leaves those
    2-byte parallel instructions undecoded. Find and decode them cleanly.
    """
    decoded = 0
    for start_ea, end_ea in code_ranges:
        ea = start_ea
        while ea < end_ea:
            flags = ida_bytes.get_flags(ea)
            isz = max(1, ida_bytes.get_item_size(ea))
            if ida_bytes.is_code(flags):
                mnem = idc.print_insn_mnem(ea) or ""
                nxt = ea + isz
                if mnem == "b" and nxt + 2 <= end_ea:
                    nflags = ida_bytes.get_flags(nxt)
                    if not ida_bytes.is_code(nflags):
                        # Check if exactly 2 bytes sit between 'b' and the next code head
                        # and aren't pure nop/padding
                        raw2 = ida_bytes.get_bytes(nxt, 2) or b""
                        if not is_padding_bytes(raw2):
                            insn_len = ida_ua.create_insn(nxt)
                            if insn_len == 2:
                                dis = ida_lines.tag_remove(idc.generate_disasm_line(nxt, 0) or "")
                                if "||" in dis or (nxt + 2 < end_ea and ida_bytes.is_code(ida_bytes.get_flags(nxt + 2))):
                                    decoded += 1
                                    # Attach to owning function if inside one
                                    f = ida_funcs.get_func(ea)
                                    if f and ida_funcs.get_func(nxt) is None:
                                        ida_funcs.append_func_tail(f, nxt, nxt + insn_len)
                                else:
                                    ida_bytes.del_items(nxt, ida_bytes.DELIT_SIMPLE, insn_len)
            ea += isz
    return decoded


def discover_gap_functions(code_ranges, skip_eas):
    """
    Iteratively discover all remaining unreached/indirectly-called functions
    inside verified CODE segments, skipping alignment padding and known special bytes.
    """
    total_added = 0
    for _pass in range(8):
        added_this_pass = 0
        for start_ea, end_ea in code_ranges:
            ea = start_ea
            while ea < end_ea:
                flags = ida_bytes.get_flags(ea)
                if ida_bytes.is_code(flags):
                    ea += max(1, ida_bytes.get_item_size(ea))
                    continue
                if ea in skip_eas:
                    ea += max(1, ida_bytes.get_item_size(ea))
                    continue

                # Measure gap to next code item or skip_ea
                gap_start = ea
                cur = ea
                while cur < end_ea and cur not in skip_eas and not ida_bytes.is_code(ida_bytes.get_flags(cur)):
                    cur += 1
                gap_end = cur
                gap_sz = gap_end - gap_start
                raw = ida_bytes.get_bytes(gap_start, gap_sz) or b""

                # Skip pure padding gaps
                if gap_sz < 2 or is_padding_bytes(raw):
                    ea = gap_end
                    continue

                # Skip leading padding bytes within a gap before code starts
                scan = gap_start
                while scan < gap_end:
                    b0 = ida_bytes.get_byte(scan)
                    if b0 in (0x20, 0x21, 0x00):
                        scan += 1
                    elif scan + 1 < gap_end and b0 in (0x5E, 0x5F) and ida_bytes.get_byte(scan + 1) == 0x80:
                        scan += 2
                    else:
                        break
                if scan >= gap_end:
                    ea = gap_end
                    continue

                # Skip C$$EXIT software breakpoint sequence (16 00 0C 4A 7E) at end of RTS
                if gap_end - scan >= 5 and (ida_bytes.get_bytes(scan, 5) or b"") == bytes.fromhex("16000c4a7e"):
                    ida_bytes.del_items(scan, ida_bytes.DELIT_SIMPLE, 3)
                    ida_bytes.create_byte(scan, 1)
                    ida_bytes.create_word(scan + 1, 2)
                    idc.set_cmt(scan, "C$$EXIT / TI RTS software breakpoint trap (16 00 0C)", 1)
                    ida_auto.auto_make_proc(scan + 3)  # 4A 7E = b $ (infinite exit loop)
                    ida_auto.auto_wait()
                    set_name_safe(scan + 3, "C$$EXIT_loop")
                    added_this_pass += 1
                    ea = gap_end
                    continue

                # Clear false data items created by auto-analysis inside CODE segments
                # (e.g. XSSP = #7000h creating word_E000 over sub_E000's 'psh T2')
                if ida_bytes.is_data(ida_bytes.get_flags(scan)):
                    ida_bytes.del_items(scan, ida_bytes.DELIT_SIMPLE, gap_end - scan)

                # Test-decode first instruction before committing
                isz = ida_ua.create_insn(scan)
                if isz > 0:
                    ida_auto.auto_make_proc(scan)
                    ida_auto.auto_wait()
                    added_this_pass += 1
                    # Advance past newly decoded code
                    ea = scan + isz
                else:
                    ea = scan + 1

        total_added += added_this_pass
        if added_this_pass == 0:
            break
    return total_added


def resolve_orphan_code(code_ranges, auto_init_ea, qual_ea):
    """Ensure every real code instruction belongs to a function and padding stays data."""
    # First, explicitly build _auto_init function if it is still orphan (due to 0x9A port qualifier)
    if auto_init_ea is not None and ida_funcs.get_func(auto_init_ea) is None:
        if qual_ea is not None:
            # Find the ret of _auto_init after qual_ea
            ret_ea = None
            cur = qual_ea + 1
            while cur < auto_init_ea + 0x80:
                if ida_bytes.is_code(ida_bytes.get_flags(cur)):
                    if (idc.print_insn_mnem(cur) or "") == "ret":
                        ret_ea = cur + ida_bytes.get_item_size(cur)
                        break
                    cur += max(1, ida_bytes.get_item_size(cur))
                else:
                    cur += 1
            # Create first chunk [auto_init_ea .. qual_ea)
            ok = ida_funcs.add_func(auto_init_ea, qual_ea)
            if ok and ret_ea is not None:
                f = ida_funcs.get_func(auto_init_ea)
                if f:
                    ida_funcs.append_func_tail(f, qual_ea + 1, ret_ea)
            ida_auto.auto_wait()

    # Second, handle any remaining orphan instructions
    for _ in range(4):
        changed = False
        for start_ea, end_ea in code_ranges:
            ea = start_ea
            while ea < end_ea:
                flags = ida_bytes.get_flags(ea)
                isz = max(1, ida_bytes.get_item_size(ea))
                if ida_bytes.is_code(flags) and ida_funcs.get_func(ea) is None:
                    raw = ida_bytes.get_bytes(ea, isz) or b""
                    mnem = (idc.print_insn_mnem(ea) or "").lower()
                    # If pure alignment NOP between functions, convert to data byte/word so it's not an orphan insn
                    if mnem in ("nop", "nop_16") and is_padding_bytes(raw):
                        ida_bytes.del_items(ea, ida_bytes.DELIT_SIMPLE, isz)
                        if isz == 2:
                            ida_bytes.create_word(ea, 2)
                        else:
                            for k in range(isz):
                                ida_bytes.create_byte(ea + k, 1)
                        idc.set_cmt(ea, "alignment pad (NOP)", 0)
                        changed = True
                        ea += isz
                        continue

                    # Check if this orphan is a 2-byte parallel-with-branch slot right after a function chunk
                    prev_ea = ida_bytes.prev_head(ea, start_ea)
                    prev_f = ida_funcs.get_func(prev_ea) if prev_ea != ida_idaapi.BADADDR else None
                    dis = ida_lines.tag_remove(idc.generate_disasm_line(ea, 0) or "")
                    if prev_f and ("||" in dis or (idc.print_insn_mnem(prev_ea) or "") == "b") and isz == 2:
                        if ida_funcs.append_func_tail(prev_f, ea, ea + isz):
                            changed = True
                            ea += isz
                            continue

                    # Otherwise create a function starting here!
                    if ida_funcs.add_func(ea):
                        ida_auto.auto_wait()
                        changed = True
                    else:
                        # Measure contiguous orphan code block and create explicit bounded func
                        blk_end = ea + isz
                        while blk_end < end_ea and ida_bytes.is_code(ida_bytes.get_flags(blk_end)) and ida_funcs.get_func(blk_end) is None:
                            blk_end += max(1, ida_bytes.get_item_size(blk_end))
                        if ida_funcs.add_func(ea, blk_end):
                            ida_auto.auto_wait()
                            changed = True
                        ea = blk_end
                        continue
                ea += isz
        if not changed:
            break

    # Format any remaining non-code alignment padding inside CODE segments cleanly as bytes/words
    for start_ea, end_ea in code_ranges:
        ea = start_ea
        while ea < end_ea:
            flags = ida_bytes.get_flags(ea)
            if ida_bytes.is_unknown(flags):
                raw = ida_bytes.get_bytes(ea, min(2, end_ea - ea)) or b""
                if len(raw) == 2 and raw in (b"\x5e\x80", b"\x5f\x80"):
                    ida_bytes.create_word(ea, 2)
                    idc.set_cmt(ea, "alignment pad (NOP_16)", 0)
                    ea += 2
                else:
                    ida_bytes.create_byte(ea, 1)
                    ea += 1
            else:
                ea += max(1, ida_bytes.get_item_size(ea))


def main():
    mode = idc.ARGV[1] if len(idc.ARGV) > 1 else "app"
    if mode not in ("app", "boot0"):
        raise ValueError(f"Unknown mode: {mode!r}; expected 'app' or 'boot0'")

    target_name = "dv_dsp" if mode == "app" else "dv_dsp_boot"
    out_dir = ROOT_DIR / "decompiled" / target_name
    out_dir.mkdir(parents=True, exist_ok=True)

    manifest = json.loads((ROOT_DIR / "extracted" / "manifest.json").read_text(encoding="utf-8"))
    dv_blob = [b for b in manifest["blobs"] if b["name"] == "dv_dsp"][0]
    tbl = dv_blob["c55x_boot_tables"][mode]
    entry_ea = int(tbl["entry_addr"])

    # 1. Remove default ROM segment created by idat.exe for the seed binary
    for ea in list(idautils.Segments()):
        ida_segment.del_segm(ea, ida_segment.SEGMOD_KILL)

    # 2. Setup C55x CPU MMR segment (0x000000..0x0000C0)
    setup_mmr_segment()

    # 3. Load all sections at byte_addr = dest_addr * 2
    specs = SECTION_SPECS[mode]
    loaded_sections = []
    code_ranges = []
    occupied = []

    for s in tbl["sections"]:
        idx = s["index"]
        wa = int(s["dest_addr"])
        ba = wa * 2
        data = (ROOT_DIR / s["file"]).read_bytes()
        be = ba + len(data)
        seg_name, seg_class, role = specs[idx]
        perm = (
            (ida_segment.SEGPERM_READ | ida_segment.SEGPERM_EXEC)
            if seg_class == "CODE"
            else (ida_segment.SEGPERM_READ | ida_segment.SEGPERM_WRITE)
        )
        add_segment(ba, be, seg_name, seg_class, perm)
        ida_bytes.put_bytes(ba, data)
        loaded_sections.append((idx, ba, be, wa, role, data, seg_name))
        occupied.append((ba, be))
        if seg_class == "CODE":
            code_ranges.append((ba, be))

    # 4. Create BSS segments for all uninitialized DARAM/SARAM gaps up to 0x050000 (320 KB C5505/C5515 internal RAM)
    occupied.sort()
    cur = 0x0000C0
    gap_idx = 0
    for ba, be in occupied:
        if ba > cur:
            region = "DARAM" if cur < 0x010000 else "SARAM"
            add_segment(
                cur, ba,
                f"{region}_RAM_{gap_idx}",
                "BSS",
                ida_segment.SEGPERM_READ | ida_segment.SEGPERM_WRITE,
            )
            gap_idx += 1
        cur = max(cur, be)
    if cur < 0x050000:
        add_segment(
            cur, 0x050000,
            f"SARAM_RAM_{gap_idx}",
            "BSS",
            ida_segment.SEGPERM_READ | ida_segment.SEGPERM_WRITE,
        )

    # 5. Format structured DATA sections & collect code seeds
    vec_targets = []
    switch_targets = []
    cinit_code_ptrs = []

    for idx, ba, be, wa, role, data, seg_name in loaded_sections:
        if role == "version_strings":
            format_version_section(ba, data)
        elif role == "vector_table":
            vec_targets = format_vector_table(ba, data, mode)
        elif role == "switch_table":
            switch_targets = format_switch_table(ba, data)
        elif role == "cinit":
            cinit_code_ptrs = format_cinit_table(ba, data)
        elif role == "const_words":
            format_const_words(ba, len(data))

    # 6. Seed entry point, vector ISRs, switch targets, and .cinit code pointers
    ida_entry.add_entry(entry_ea, entry_ea, "_c_int00", True)
    ida_auto.auto_make_proc(entry_ea)
    for t in vec_targets:
        ida_auto.auto_make_proc(t)
    for t in cinit_code_ptrs:
        ida_auto.auto_make_proc(t)
    for t in switch_targets:
        ida_auto.auto_make_code(t)

    ida_auto.auto_wait()

    # 7. Fix _auto_init 0x9A port() qualifier byte before gap sweeps
    auto_init_ea = 0x019883 if mode == "app" else 0x00F1D4
    qual_ea = fix_auto_init_port_qualifier(auto_init_ea)
    skip_eas = {qual_ea} if qual_ea is not None else set()

    # 8. Decode parallel-with-branch delay slots
    par_decoded = fix_parallel_branch_slots(code_ranges)
    ida_auto.auto_wait()

    # 9. Iterative gap discovery in verified CODE segments
    gap_added = discover_gap_functions(code_ranges, skip_eas)

    # Second parallel-with-branch pass for newly discovered functions
    par_decoded += fix_parallel_branch_slots(code_ranges)
    ida_auto.auto_wait()

    # 10. Resolve any remaining orphan code instructions & format padding
    resolve_orphan_code(code_ranges, auto_init_ea, qual_ea)
    ida_auto.auto_wait()

    # 11. Apply known semantic names
    for ea, nm in KNOWN_NAMES[mode].items():
        set_name_safe(ea, nm)

    # 12. Export full database via shared exporter
    target_meta = {
        "name": target_name,
        "boot_table": mode,
        "role": (
            "DV DSP Application Firmware (TI C5505/C5515 Boot Table)"
            if mode == "app"
            else "DV DSP Stage-1 Bootloader (TI C5505/C5515 Boot Table)"
        ),
        "target_id": dv_blob["target_id"],
        "mcu": dv_blob["mcu"],
        "arch": dv_blob["arch"],
        "version": dv_blob["version"],
        "entry_point": f"0x{entry_ea:08X}",
        "entry_point_word": f"0x{entry_ea // 2:06X}",
        "addressing_model": "Unified 24-bit byte addressing (byte_addr = C55x_word_addr * 2, big-endian instruction stream)",
        "section_count_loaded": len(loaded_sections),
        "vector_table_addr": "0x000100" if mode == "app" else "0x00FF00",
        "parallel_branch_slots_decoded": par_decoded,
        "gap_functions_seeded": gap_added,
        "source_blob": dv_blob["file"],
        "source_sha256": dv_blob["sha256"],
    }

    summary = export_full_database(str(out_dir), target_meta, try_decompile=False)

    # Work around target_name shadowing in ida_export_common.py (cannot edit common file)
    expected_asm = f"{target_name}.asm"
    actual_asm = summary.get("flat_asm_file", expected_asm)
    if actual_asm and actual_asm != expected_asm:
        src_asm = out_dir / actual_asm
        dst_asm = out_dir / expected_asm
        if src_asm.exists():
            if dst_asm.exists():
                dst_asm.unlink()
            src_asm.rename(dst_asm)
            summary["flat_asm_file"] = expected_asm
            summary["flat_asm_size_bytes"] = dst_asm.stat().st_size
            (out_dir / "summary.json").write_text(json.dumps(summary, indent=2), encoding="utf-8")

    print(f"[DV_DSP COMPLETE] {target_name}: {json.dumps(summary)}")
    idc.qexit(0)


if __name__ == "__main__":
    main()
