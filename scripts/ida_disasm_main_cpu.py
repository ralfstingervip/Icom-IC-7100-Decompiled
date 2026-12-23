r"""
IDAPython 9.1 Full Disassembly & Export Script for ICOM IC-7100 MAIN CPU Firmware.
Target: extracted/04_main_fw.bin (1,048,576 bytes, 0xFFF00000..0xFFFFFFFF)
MCU:    Renesas RX610 (R5F56106WNBG), RXv1 core, Big-Endian data mode (MDE=0),
        Smalight OS for RX600(BIG) Ver3.10, Firmware 1.11-E00.

RX610 BIG-ENDIAN FLASH LAYOUT (verified byte-accurately from binary):
  0xFFF00000..0xFFF00400  APP_RVECT    (RAW BE)  256 application relocatable vectors
  0xFFF00400..0xFFF00480  APP_FVECT    (RAW BE)  32 app fixed-vector proxy slots (slot 31 = 0xFFF030C5)
  0xFFF00480..0xFFF004E4  APP_HDR      (RAW)     Version & Smalight OS banner strings
  0xFFF004E4..0xFFF7CC24  APP_CODE     (SW4)     509,760 B application RXv1 machine code
  0xFFF7CC24..0xFFFA0000  APP_DATA     (RAW BE)  _DTBL/_BTBL, dispatch tables, const data, strings
  0xFFFA0000..0xFFFFBFE8  FLASH_EMPTY  (RAW)     Erased 0xFF flash
  0xFFFFBFE8..0xFFFFC000  BOOT_HDR     (RAW BE)  App vector table pointers + "Icom Inc"
  0xFFFFC000..0xFFFFC134  BOOT_DATA    (RAW BE)  Bootloader strings & flash block erase table
  0xFFFFC134..0xFFFFE354  BOOT_CODE    (SW4)     8,736 B bootloader RXv1 machine code
  0xFFFFE354..0xFFFFFB80  BOOT_EMPTY   (RAW)     Erased 0xFF flash
  0xFFFFFB80..0xFFFFFF80  BOOT_RVECT   (RAW BE)  256 bootloader relocatable vectors (INTB=0xFFFFFB80)
  0xFFFFFF80..0xFFFFFFD0  OPT_MEM      (RAW)     RX610 Option-Setting Memory (MDE/OFS/ID)
  0xFFFFFFD0..0x100000000 FIXED_VECT   (RAW BE)  12 RX610 fixed vectors (Reset @ 0xFFFFFFFC = 0xFFFFC586)

NOTE ON RX BIG-ENDIAN INSTRUCTION ENCODING:
On Renesas RX600 family MCUs in Big-Endian mode (MDE=0), instruction fetches always read
32-bit words in little-endian byte order, so Big-Endian flash images store CODE sections
with every 32-bit aligned word byte-reversed (SW4), while DATA sections (strings, tables,
vectors) remain in normal Big-Endian byte order. IDA's `rx` processor decodes sequential
RX instruction bytes with little-endian immediates (`inf_is_be() == False`). Therefore:
  - APP_CODE and BOOT_CODE are loaded 32-bit word-swapped (SW4) so every RX instruction,
    immediate, and branch displacement decodes 100% accurately.
  - All DATA/VECTOR/HEADER segments remain raw Big-Endian so all strings and data tables
    stay intact, and BE32 pointers are explicitly cross-referenced and annotated.
"""

import json
import struct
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
import ida_nalt
import ida_name
import ida_segment
import ida_ua
import ida_xref
import idautils
import idc

from ida_export_common import export_full_database

BIN_PATH = ROOT_DIR / "extracted" / "04_main_fw.bin"
OUT_DIR = ROOT_DIR / "decompiled" / "main_cpu"

ROM_BASE = 0xFFF00000
ROM_END = 0x100000000

APP_CODE_START = 0xFFF004E4
APP_CODE_END = 0xFFF7CC24
APP_DATA_START = 0xFFF7CC24
APP_DATA_END = 0xFFFA0000

BOOT_DATA_START = 0xFFFFC000
BOOT_DATA_END = 0xFFFFC134
BOOT_CODE_START = 0xFFFFC134
BOOT_CODE_END = 0xFFFFE354

FIXED_VECT_NAMES = {
    0xFFFFFFD0: "vec_UndefinedInst",
    0xFFFFFFD4: "vec_Reserved_D4",
    0xFFFFFFD8: "vec_PrivilegedInst",
    0xFFFFFFDC: "vec_Reserved_DC",
    0xFFFFFFE0: "vec_Reserved_E0",
    0xFFFFFFE4: "vec_Reserved_E4",
    0xFFFFFFE8: "vec_FloatingPoint",
    0xFFFFFFEC: "vec_Reserved_EC",
    0xFFFFFFF0: "vec_Reserved_F0",
    0xFFFFFFF4: "vec_Reserved_F4",
    0xFFFFFFF8: "vec_NMI",
    0xFFFFFFFC: "vec_Reset",
}

FIXED_HANDLER_NAMES = {
    0xFFFFFFD0: "isr_UndefinedInst",
    0xFFFFFFD4: "isr_Reserved_D4",
    0xFFFFFFD8: "isr_PrivilegedInst",
    0xFFFFFFDC: "isr_Reserved_DC",
    0xFFFFFFE0: "isr_Reserved_E0",
    0xFFFFFFE4: "isr_Reserved_E4",
    0xFFFFFFE8: "isr_FloatingPoint",
    0xFFFFFFEC: "isr_Reserved_EC",
    0xFFFFFFF0: "isr_Reserved_F0",
    0xFFFFFFF4: "isr_Reserved_F4",
    0xFFFFFFF8: "isr_NMI",
    0xFFFFFFFC: "boot_reset",
}

TERM_MNEMS = ("rts", "rtsd", "rte", "rtfi", "bra", "bra.s", "bra.b", "bra.w", "bra.a", "jmp")


def swap32_words(data: bytes) -> bytes:
    assert len(data) % 4 == 0, f"Code section length {len(data)} not 4-byte aligned"
    out = bytearray(len(data))
    for i in range(0, len(data), 4):
        out[i] = data[i + 3]
        out[i + 1] = data[i + 2]
        out[i + 2] = data[i + 1]
        out[i + 3] = data[i]
    return bytes(out)


def is_in_code(ea: int) -> bool:
    return (APP_CODE_START <= ea < APP_CODE_END) or (BOOT_CODE_START <= ea < BOOT_CODE_END)


def is_in_ram(ea: int) -> bool:
    return 0x00000000 <= ea < 0x00020000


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


def read_be32(raw: bytes, ea: int) -> int:
    off = ea - ROM_BASE
    return struct.unpack(">I", raw[off:off + 4])[0]


def insn_is_sane(insn: ida_ua.insn_t, ea: int, sz: int, seg_start: int, seg_end: int, is_first: bool) -> bool:
    """Validate that a decoded RX instruction is genuine (no invalid pushm, brk, or OOB branch target)."""
    if sz <= 0 or ea + sz > seg_end:
        return False
    b0 = ida_bytes.get_byte(ea)
    if is_first and b0 in (0x00, 0xFF):
        return False
    mnem = insn.get_canon_mnem() or ""
    if mnem in ("brk", "wait", "int", "rmpa", "swhile", "suntil", "scmpu", "smovu", "smovb", "smovf") and is_first:
        return False
    # Reject invalid pushm/popm where reg_lo > reg_hi or reg_lo == 0 (sp)
    if b0 in (0x6E, 0x6F) and sz == 2:
        b1 = ida_bytes.get_byte(ea + 1)
        r_lo = (b1 >> 4) & 0xF
        r_hi = b1 & 0xF
        if r_lo > r_hi or r_lo == 0:
            return False
    # Validate direct branch/call targets stay within valid code (or RAM for RAM trampolines)
    for op in insn.ops:
        if op.type == ida_ua.o_void:
            break
        if op.type in (ida_ua.o_near, ida_ua.o_far):
            t = op.addr
            if not (seg_start <= t < seg_end or is_in_ram(t)):
                return False
    return True


def validate_rx_sequence(start_ea: int, seg_start: int, seg_end: int, max_insns: int = 80) -> tuple:
    """
    Validate that `start_ea` decodes cleanly as RX instructions up to either a terminating
    flow-control instruction, an existing code head, or `max_insns`.
    Returns (is_valid: bool, end_ea: int, insn_count: int).
    """
    ea = start_ea
    insn = ida_ua.insn_t()
    count = 0
    while ea < seg_end and count < max_insns:
        flags = ida_bytes.get_flags(ea)
        if ida_bytes.is_code(flags):
            # Must align cleanly with an existing instruction head
            if ida_bytes.is_head(flags) and count >= 1:
                return True, ea, count
            return False, ea, count
        sz = ida_ua.decode_insn(insn, ea)
        if not insn_is_sane(insn, ea, sz, seg_start, seg_end, count == 0):
            return False, ea, count
        mnem = insn.get_canon_mnem() or ""
        count += 1
        ea += sz
        if mnem in TERM_MNEMS:
            return True, ea, count
    return (count >= 3), ea, count


def looks_like_strict_prologue(ea: int) -> bool:
    """Strict multi-byte CC-RX function prologue check (used only when scanning inside a gap)."""
    b0 = ida_bytes.get_byte(ea)
    b1 = ida_bytes.get_byte(ea + 1)
    # pushm rA-rB (0x6E, 1 <= rA <= rB)
    if b0 == 0x6E:
        r_lo, r_hi = (b1 >> 4) & 0xF, b1 & 0xF
        if 1 <= r_lo <= r_hi:
            return True
    # push.l r6..r15 (0x7E, 0xA6..0xAF)
    if b0 == 0x7E and (0xA6 <= b1 <= 0xAF):
        return True
    # sub #imm4, sp (0x60, 0x_0, imm4 >= 4)
    if b0 == 0x60 and (b1 & 0x0F) == 0x00 and (b1 >> 4) >= 4:
        return True
    # add #-imm, sp, sp (0x71 0x00 xx, 0x72 0x00 xx xx)
    if b0 in (0x71, 0x72) and b1 == 0x00:
        return True
    # clrpsw / setpsw
    if b0 == 0x7F and (0xA8 <= b1 <= 0xBF):
        return True
    return False


def decode_linear_block(start_ea: int, end_ea: int) -> int:
    """Create instructions linearly from start_ea up to end_ea. Returns number of instructions created."""
    ea = start_ea
    created = 0
    while ea < end_ea:
        if ida_bytes.is_code(ida_bytes.get_flags(ea)):
            break
        sz = ida_ua.create_insn(ea)
        if sz <= 0:
            break
        created += 1
        ea += sz
    return created


def collapse_span_around_names(start: int, end: int, keep_eas: set, max_chunk: int = 1024):
    """
    Collapse large uninitialized or empty-flash spans into compact byte arrays
    (chunked to `max_chunk` bytes so IDA never hits 'Too many lines' on flat .asm export).
    """
    cuts = sorted({e for e in keep_eas if start < e < end})
    pts = [start] + cuts + [end]
    for a, b in zip(pts, pts[1:]):
        cur = a
        if cur in keep_eas:
            ida_bytes.create_byte(cur, 1)
            cur += 1
        while cur < b:
            chunk = min(max_chunk, b - cur)
            ida_bytes.create_byte(cur, chunk)
            cur += chunk


def main():
    raw = BIN_PATH.read_bytes()
    assert len(raw) == (ROM_END - ROM_BASE), f"Unexpected firmware size {len(raw)}"

    # RX instruction stream & immediates are always little-endian in IDA's rx module
    ida_ida.inf_set_be(False)

    # Clear default segment created by IDA binary loader
    for seg_ea in list(idautils.Segments()):
        ida_segment.del_segm(seg_ea, ida_segment.SEGMOD_KILL)

    RW = ida_segment.SEGPERM_READ | ida_segment.SEGPERM_WRITE
    RO = ida_segment.SEGPERM_READ
    RX = ida_segment.SEGPERM_READ | ida_segment.SEGPERM_EXEC

    # 1. Hardware / RAM context segments (uninitialized)
    add_seg(0x00000000, 0x00020000, "RAM", "BSS", RW)
    add_seg(0x00080000, 0x00100000, "IO_REG", "DATA", RW)
    add_seg(0x007FC000, 0x00800000, "FCU_REG", "DATA", RW)
    add_seg(0x00F00000, 0x01000000, "FLASH_PE", "DATA", RW)

    # 2. Flash segments (0xFFF00000..0x100000000)
    flash_segs = [
        (0xFFF00000, 0xFFF00400, "APP_RVECT",   "DATA", RO, False),
        (0xFFF00400, 0xFFF00480, "APP_FVECT",   "DATA", RO, False),
        (0xFFF00480, 0xFFF004E4, "APP_HDR",     "DATA", RO, False),
        (APP_CODE_START, APP_CODE_END, "APP_CODE", "CODE", RX, True),
        (APP_DATA_START, APP_DATA_END, "APP_DATA", "DATA", RO, False),
        (0xFFFA0000, 0xFFFFBFE8, "FLASH_EMPTY", "DATA", RO, False),
        (0xFFFFBFE8, 0xFFFFC000, "BOOT_HDR",    "DATA", RO, False),
        (BOOT_DATA_START, BOOT_DATA_END, "BOOT_DATA", "DATA", RO, False),
        (BOOT_CODE_START, BOOT_CODE_END, "BOOT_CODE", "CODE", RX, True),
        (0xFFFFE354, 0xFFFFFB80, "BOOT_EMPTY",  "DATA", RO, False),
        (0xFFFFFB80, 0xFFFFFF80, "BOOT_RVECT",  "DATA", RO, False),
        (0xFFFFFF80, 0xFFFFFFD0, "OPT_MEM",     "DATA", RO, False),
        (0xFFFFFFD0, 0x100000000, "FIXED_VECT", "DATA", RO, False),
    ]

    for s_start, s_end, s_name, s_class, s_perm, is_sw4 in flash_segs:
        add_seg(s_start, s_end, s_name, s_class, s_perm)
        chunk = raw[s_start - ROM_BASE : s_end - ROM_BASE]
        if is_sw4:
            chunk = swap32_words(chunk)
        ida_bytes.put_bytes(s_start, chunk)

    # 3. Name key RX610 peripheral registers
    hw_names = {
        0x00080000: "SYSTEM_BASE",
        0x00080010: "SYSTEM_MSTPCRA",
        0x00080014: "SYSTEM_MSTPCRB",
        0x00080018: "SYSTEM_MSTPCRC",
        0x00080020: "SYSTEM_SCKCR",
        0x00087000: "ICU_IR_BASE",
        0x00087200: "ICU_IER_BASE",
        0x00087300: "ICU_IPR_BASE",
        0x00088028: "WDT_TCSR_WINA",
        0x0008802A: "WDT_RSTCSR_WINA",
        0x00088240: "SCI0_BASE",
        0x00088248: "SCI1_BASE",
        0x00088250: "SCI2_BASE",
        0x00088258: "SCI3_BASE",
        0x00088260: "SCI4_BASE",
        0x00088268: "SCI5_BASE",
        0x00088270: "SCI6_BASE",
        0x0008C000: "PORT0_DDR",
        0x0008C288: "FLASH_FMODR",
        0x007FFFB0: "FCU_FSTATR0",
        0x007FFFB2: "FCU_FENTRYR",
        0x007FFFB4: "FCU_FPROTR",
        0x007FFFB6: "FCU_FRESETR",
        0x00F00000: "FLASH_PE_CMD_BASE",
    }
    for ea, nm in hw_names.items():
        ida_name.set_name(ea, nm, ida_name.SN_NOCHECK | ida_name.SN_NOWARN)

    seed_funcs = {}  # ea -> optional preferred name

    # 4. Fixed Vector Table (0xFFFFFFD0..0xFFFFFFFC)
    print("[*] Seeding Fixed Vector Table (0xFFFFFFD0..0xFFFFFFFC)...")
    for vec_ea in range(0xFFFFFFD0, 0x100000000, 4):
        target = read_be32(raw, vec_ea)
        vname = FIXED_VECT_NAMES[vec_ea]
        hname = FIXED_HANDLER_NAMES[vec_ea]
        ida_bytes.create_byte(vec_ea, 4)
        ida_name.set_name(vec_ea, vname, ida_name.SN_NOCHECK | ida_name.SN_NOWARN)
        idc.set_cmt(vec_ea, f"BE32 -> 0x{target:08X} ({hname})", 1)
        if is_in_code(target):
            ida_xref.add_cref(vec_ea, target, ida_xref.fl_JN | ida_xref.XREF_USER)
            ida_entry.add_entry(target, target, hname, True)
            seed_funcs[target] = hname

    # 5. Bootloader Header (0xFFFFBFE8..0xFFFFBFFF)
    ida_bytes.create_byte(0xFFFFBFE8, 4)
    ida_name.set_name(0xFFFFBFE8, "ptr_app_fvect_table", ida_name.SN_NOCHECK | ida_name.SN_NOWARN)
    val_bfe8 = read_be32(raw, 0xFFFFBFE8)
    ida_xref.add_dref(0xFFFFBFE8, val_bfe8, ida_xref.dr_O | ida_xref.XREF_USER)
    idc.set_cmt(0xFFFFBFE8, f"BE32 -> 0x{val_bfe8:08X} (app_fvect_table)", 1)

    ida_bytes.create_byte(0xFFFFBFEC, 4)
    ida_name.set_name(0xFFFFBFEC, "ptr_app_rvect_table", ida_name.SN_NOCHECK | ida_name.SN_NOWARN)
    val_bfec = read_be32(raw, 0xFFFFBFEC)
    ida_xref.add_dref(0xFFFFBFEC, val_bfec, ida_xref.dr_O | ida_xref.XREF_USER)
    idc.set_cmt(0xFFFFBFEC, f"BE32 -> 0x{val_bfec:08X} (app_rvect_table)", 1)

    ida_bytes.create_strlit(0xFFFFBFF0, 9, ida_nalt.STRTYPE_C)
    ida_name.set_name(0xFFFFBFF0, "str_boot_vendor_id", ida_name.SN_NOCHECK | ida_name.SN_NOWARN)

    # 6. Bootloader Relocatable Vector Table (0xFFFFFB80..0xFFFFFF7F, 256 entries)
    print("[*] Seeding Bootloader Relocatable Vector Table (0xFFFFFB80..0xFFFFFF7F)...")
    for idx in range(256):
        vec_ea = 0xFFFFFB80 + idx * 4
        target = read_be32(raw, vec_ea)
        ida_bytes.create_byte(vec_ea, 4)
        ida_name.set_name(vec_ea, f"boot_intvec_{idx:03d}", ida_name.SN_NOCHECK | ida_name.SN_NOWARN)
        idc.set_cmt(vec_ea, f"BE32 -> 0x{target:08X}", 1)
        if is_in_code(target):
            ida_xref.add_cref(vec_ea, target, ida_xref.fl_JN | ida_xref.XREF_USER)
            seed_funcs.setdefault(target, f"boot_isr_tramp_{idx:03d}")

    # 7. Application Relocatable Vector Table (0xFFF00000..0xFFF003FF, 256 entries)
    print("[*] Seeding Application Relocatable Vector Table (0xFFF00000..0xFFF003FF)...")
    app_vec_counts = {}
    for idx in range(256):
        t = read_be32(raw, 0xFFF00000 + idx * 4)
        app_vec_counts[t] = app_vec_counts.get(t, 0) + 1
    default_isr = max(app_vec_counts, key=app_vec_counts.get)

    for idx in range(256):
        vec_ea = 0xFFF00000 + idx * 4
        target = read_be32(raw, vec_ea)
        ida_bytes.create_byte(vec_ea, 4)
        ida_name.set_name(vec_ea, f"intvec_{idx:03d}", ida_name.SN_NOCHECK | ida_name.SN_NOWARN)
        idc.set_cmt(vec_ea, f"BE32 -> 0x{target:08X}", 1)
        if is_in_code(target):
            ida_xref.add_cref(vec_ea, target, ida_xref.fl_JN | ida_xref.XREF_USER)
            if target == default_isr:
                seed_funcs.setdefault(target, "isr_default_rte")
            else:
                hname = f"isr_vec_{idx:03d}"
                if target not in seed_funcs:
                    seed_funcs[target] = hname
                    ida_entry.add_entry(target, target, hname, True)

    # 8. Application Fixed-Vector Proxy Table (0xFFF00400..0xFFF0047F, 32 entries)
    print("[*] Seeding Application Fixed-Vector Proxy Table (0xFFF00400..0xFFF0047F)...")
    for idx in range(32):
        vec_ea = 0xFFF00400 + idx * 4
        target = read_be32(raw, vec_ea)
        ida_bytes.create_byte(vec_ea, 4)
        vname = "app_vec_Reset" if idx == 31 else f"app_fvec_{idx:02d}"
        ida_name.set_name(vec_ea, vname, ida_name.SN_NOCHECK | ida_name.SN_NOWARN)
        idc.set_cmt(vec_ea, f"BE32 -> 0x{target:08X}", 1)
        if is_in_code(target):
            ida_xref.add_cref(vec_ea, target, ida_xref.fl_JN | ida_xref.XREF_USER)
            if idx == 31:
                seed_funcs[target] = "app_reset"
                ida_entry.add_entry(target, target, "app_reset", True)
            elif target != default_isr:
                seed_funcs.setdefault(target, f"app_fisr_{idx:02d}")

    # 9. Application Header Strings (0xFFF00480..0xFFF004E3)
    ida_bytes.create_strlit(0xFFF00480, 9, ida_nalt.STRTYPE_C)
    ida_name.set_name(0xFFF00480, "str_fw_version", ida_name.SN_NOCHECK | ida_name.SN_NOWARN)
    ida_bytes.create_strlit(0xFFF00489, 9, ida_nalt.STRTYPE_C)
    ida_name.set_name(0xFFF00489, "str_fw_subversion", ida_name.SN_NOCHECK | ida_name.SN_NOWARN)
    ida_bytes.create_strlit(0xFFF00492, 0xFFF004E3 - 0xFFF00492, ida_nalt.STRTYPE_C)
    ida_name.set_name(0xFFF00492, "str_smalight_os_banner", ida_name.SN_NOCHECK | ida_name.SN_NOWARN)

    # Seed exact starts of APP_CODE and BOOT_CODE
    seed_funcs.setdefault(APP_CODE_START, "app_code_start")
    seed_funcs.setdefault(0xFFF004E6, None)
    seed_funcs.setdefault(BOOT_CODE_START, "boot_delay_ms")

    # 10. Create seeded functions and run initial IDA auto-analysis
    print(f"[*] Creating {len(seed_funcs)} seeded vector/entry functions...")
    for fea, fname in sorted(seed_funcs.items()):
        ida_ua.create_insn(fea)
        ida_funcs.add_func(fea)
        if fname:
            ida_name.set_name(fea, fname, ida_name.SN_NOCHECK | ida_name.SN_NOWARN)
    ida_auto.auto_wait()

    # 11. Scan APP_DATA and BOOT_DATA for Big-Endian 32-bit pointers (code & data tables)
    print("[*] Scanning APP_DATA & BOOT_DATA for BE32 function & data pointer tables...")
    ptr_code_targets = set()
    ptr_data_refs = 0
    for d_start, d_end in [(APP_DATA_START, APP_DATA_END), (BOOT_DATA_START, BOOT_DATA_END)]:
        for ea in range(d_start, d_end, 4):
            val = read_be32(raw, ea)
            if is_in_code(val):
                cs, ce = (APP_CODE_START, APP_CODE_END) if val < APP_CODE_END else (BOOT_CODE_START, BOOT_CODE_END)
                ok, _, _ = validate_rx_sequence(val, cs, ce, max_insns=30)
                if ok:
                    ida_bytes.create_byte(ea, 4)
                    ida_xref.add_dref(ea, val, ida_xref.dr_O | ida_xref.XREF_USER)
                    idc.set_cmt(ea, f"BE32 fn -> 0x{val:08X}", 1)
                    ptr_code_targets.add(val)
            elif (APP_DATA_START <= val < APP_DATA_END) or (BOOT_DATA_START <= val < BOOT_DATA_END):
                ida_bytes.create_byte(ea, 4)
                ida_xref.add_dref(ea, val, ida_xref.dr_O | ida_xref.XREF_USER)
                idc.set_cmt(ea, f"BE32 data -> 0x{val:08X}", 1)
                ptr_data_refs += 1

    print(f"[*] Found {len(ptr_code_targets)} unique BE32 code targets and {ptr_data_refs} BE32 data ptrs in DATA segments.")
    for fea in sorted(ptr_code_targets):
        if ida_funcs.get_func(fea) is None:
            ida_ua.create_insn(fea)
            ida_funcs.add_func(fea)
    ida_auto.auto_wait()

    # 12. Iterative Exact-Gap-Start & Switch-Block Discovery across APP_CODE and BOOT_CODE
    print("[*] Running iterative gap & switch-block discovery across APP_CODE and BOOT_CODE...")
    for pass_num in range(1, 40):
        new_funcs = 0
        new_blocks = 0
        for c_start, c_end in [(APP_CODE_START, APP_CODE_END), (BOOT_CODE_START, BOOT_CODE_END)]:
            ea = c_start
            while ea < c_end:
                flags = ida_bytes.get_flags(ea)
                if ida_bytes.is_code(flags):
                    sz = ida_bytes.get_item_size(ea)
                    ea += sz if sz > 0 else 1
                    continue

                # Find full extent of this non-code gap
                gap_start = ea
                while ea < c_end and not ida_bytes.is_code(ida_bytes.get_flags(ea)):
                    ea += 1
                gap_end = ea

                # Advance past leading 0x00/0xFF alignment pad bytes at gap start
                cur = gap_start
                while cur < gap_end and ida_bytes.get_byte(cur) in (0x00, 0xFF):
                    cur += 1
                if cur >= gap_end:
                    continue

                # Strategy 1 (exact gap start): decode cleanly from `cur` (handles contiguous functions AND switch cases!)
                ok, seq_end, cnt = validate_rx_sequence(cur, c_start, c_end, max_insns=120)
                if ok and cnt >= 1:
                    # Check if `cur` is right inside or immediately following an existing function (switch case!)
                    enc_func = ida_funcs.get_func(cur)
                    if enc_func is not None:
                        if decode_linear_block(cur, min(seq_end, gap_end)) > 0:
                            new_blocks += 1
                        continue
                    # Try creating a new function at `cur`
                    if ida_ua.create_insn(cur) > 0:
                        if ida_funcs.add_func(cur):
                            new_funcs += 1
                        else:
                            # Likely a switch case or shared tail: decode the whole validated block
                            decode_linear_block(cur, min(seq_end, gap_end))
                            new_blocks += 1
                    continue

                # Strategy 2 (pass >= 2): if gap_start itself didn't validate (e.g. inline switch table),
                # search inside gap ONLY for strict multi-byte CC-RX prologues that validate cleanly
                if pass_num >= 2 and (gap_end - cur) >= 4:
                    scan = cur + 1
                    while scan < gap_end - 2:
                        if looks_like_strict_prologue(scan):
                            ok2, seq_end2, cnt2 = validate_rx_sequence(scan, c_start, c_end, max_insns=80)
                            if ok2 and cnt2 >= 2:
                                if ida_ua.create_insn(scan) > 0:
                                    if ida_funcs.add_func(scan):
                                        new_funcs += 1
                                    else:
                                        decode_linear_block(scan, min(seq_end2, gap_end))
                                        new_blocks += 1
                                break
                        scan += 1

        ida_auto.auto_wait()
        print(f"    Gap pass {pass_num}: +{new_funcs} funcs, +{new_blocks} switch/tail blocks (total funcs={len(list(idautils.Functions()))})")
        if new_funcs == 0 and new_blocks == 0 and pass_num >= 3:
            break

    # 13. Resolve ALL orphan code runs into functions or function tail chunks
    print("[*] Resolving orphan code instructions into functions / function tail chunks...")
    for pass_num in range(4):
        resolved = 0
        for c_start, c_end in [(APP_CODE_START, APP_CODE_END), (BOOT_CODE_START, BOOT_CODE_END)]:
            # Collect contiguous runs of orphan instructions
            orphans = [
                h for h in idautils.Heads(c_start, c_end)
                if ida_bytes.is_code(ida_bytes.get_flags(h)) and ida_funcs.get_func(h) is None
            ]
            if not orphans:
                continue
            runs = []
            for h in orphans:
                h_end = h + (ida_bytes.get_item_size(h) or 1)
                if runs and h == runs[-1][1]:
                    runs[-1][1] = h_end
                else:
                    runs.append([h, h_end])

            for r0, r1 in runs:
                # 1. Try attaching to an enclosing or immediately preceding function if it looks like a switch case
                prev_f = ida_funcs.get_func(r0 - 1) if r0 > c_start else None
                next_f = ida_funcs.get_func(r1) if r1 < c_end else None
                if prev_f is not None and next_f is not None and prev_f.start_ea == next_f.start_ea:
                    if ida_funcs.append_func_tail(prev_f, r0, r1):
                        resolved += 1
                        continue
                # 2. Try creating an explicit-bounded function [r0, r1)
                if ida_funcs.add_func(r0, r1):
                    resolved += 1
                    continue
                # 3. Fallback: attach as tail chunk to any caller function or preceding function
                attached = False
                for xr in idautils.XrefsTo(r0, ida_xref.XREF_NOFLOW):
                    cf = ida_funcs.get_func(xr.frm)
                    if cf is not None and ida_funcs.append_func_tail(cf, r0, r1):
                        resolved += 1
                        attached = True
                        break
                if not attached and prev_f is not None:
                    if ida_funcs.append_func_tail(prev_f, r0, r1):
                        resolved += 1

        ida_auto.auto_wait()
        print(f"    Orphan pass {pass_num + 1}: resolved {resolved} runs")
        if resolved == 0:
            break

    # 14. Create ASCII C-strings in APP_DATA and BOOT_DATA where bytes are still undefined
    print("[*] Defining ASCII C-strings in APP_DATA & BOOT_DATA...")
    str_defined = 0
    for d_start, d_end in [(APP_DATA_START, APP_DATA_END), (BOOT_DATA_START, BOOT_DATA_END)]:
        ea = d_start
        while ea < d_end:
            flags = ida_bytes.get_flags(ea)
            if not ida_bytes.is_unknown(flags):
                sz = ida_bytes.get_item_size(ea)
                ea += sz if sz > 0 else 1
                continue
            p = ea
            while p < d_end and ida_bytes.is_unknown(ida_bytes.get_flags(p)):
                b = ida_bytes.get_byte(p)
                if 0x20 <= b <= 0x7E or b in (0x09, 0x0A, 0x0D):
                    p += 1
                else:
                    break
            if (p - ea) >= 4 and p < d_end and ida_bytes.get_byte(p) == 0x00:
                if ida_bytes.create_strlit(ea, (p - ea) + 1, ida_nalt.STRTYPE_C):
                    str_defined += 1
                    ea = p + 1
                    continue
            ea += 1
    print(f"[*] Defined {str_defined} ASCII C-strings in DATA segments.")

    # 15. Collapse empty flash and uninitialized context segments into 1KB-chunked byte arrays
    print("[*] Collapsing uninitialized context & empty-flash segments (1KB chunks)...")
    keep_eas = set(hw_names.keys())
    for ea_n, _ in idautils.Names():
        keep_eas.add(ea_n)
    for c_start, c_end in [(APP_CODE_START, APP_CODE_END), (BOOT_CODE_START, BOOT_CODE_END)]:
        for head in idautils.Heads(c_start, c_end):
            for xr in idautils.XrefsFrom(head, ida_xref.XREF_NOFLOW):
                keep_eas.add(xr.to)

    for seg_name in ("RAM", "IO_REG", "FCU_REG", "FLASH_PE", "FLASH_EMPTY", "BOOT_EMPTY"):
        seg = ida_segment.get_segm_by_name(seg_name)
        if seg:
            collapse_span_around_names(seg.start_ea, seg.end_ea, keep_eas, max_chunk=1024)

    ida_auto.auto_wait()

    # Diagnostic check: report code coverage inside APP_CODE & BOOT_CODE
    for cname, cs, ce in [("APP_CODE", APP_CODE_START, APP_CODE_END), ("BOOT_CODE", BOOT_CODE_START, BOOT_CODE_END)]:
        code_b = 0
        unk_b = 0
        ea = cs
        while ea < ce:
            fl = ida_bytes.get_flags(ea)
            sz = ida_bytes.get_item_size(ea) or 1
            if ida_bytes.is_code(fl):
                code_b += sz
            else:
                unk_b += sz
            ea += sz
        pct = 100.0 * code_b / (ce - cs)
        print(f"[COVERAGE] {cname} (0x{cs:08X}..0x{ce:08X}): {code_b}/{ce - cs} bytes ({pct:.2f}%), unk={unk_b}")

    target_meta = {
        "name": "main_cpu",
        "role": "MAIN CPU Firmware (App + Bootloader)",
        "target_id": "ICOM3393M",
        "mcu": "Renesas RX610 (R5F56106WNBG)",
        "arch": "Renesas RXv1 (Big-Endian data, SW4 code)",
        "os": "Smalight OS for RX600(BIG) Ver3.10",
        "version": "1.11-E00",
        "source_bin": str(BIN_PATH),
        "load_base": f"0x{ROM_BASE:08X}",
        "load_end": f"0x{ROM_END:08X}",
        "binary_size": len(raw),
        "app_code_range": f"0x{APP_CODE_START:08X}..0x{APP_CODE_END:08X}",
        "boot_code_range": f"0x{BOOT_CODE_START:08X}..0x{BOOT_CODE_END:08X}",
        "code_byte_order": "APP_CODE & BOOT_CODE 32-bit word-swapped (SW4); DATA/VECTORS raw Big-Endian",
    }

    summary = export_full_database(str(OUT_DIR), target_meta, try_decompile=False)

    # Work around ida_export_common.py line 278 shadowing `target_name` for the flat .asm filename
    expected_asm = OUT_DIR / "main_cpu.asm"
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
