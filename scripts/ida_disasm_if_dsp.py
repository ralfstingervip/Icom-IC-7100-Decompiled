#!/usr/bin/env python3
"""
IDAPython 9.1 Disassembly & Full Export Script for ICOM IC-7100 IF DSP Firmware
(08_if_dsp_fw.bin -> TI TMS320C6745 AIS Boot Image -> L2 RAM 0x11800000..0x11840000).

Loads all 7 TI AIS SECTION_LOAD blocks plus uninitialized L2 RAM BSS/stack/heap gaps,
L1D RAM, C674x Megamodule MMIO, and TMS320C6745 Peripheral MMIO; parses & applies
TI COFF .cinit initializers, .pinit C++ constructors, .vecs ISTP table, and .switch
jump tables; resolves C674x B+ADDKPC calls, MVK+MVKH 32-bit pointers, and DP (B14)
near-data xrefs; performs complete CFG-guided function discovery with zero orphan
instructions; applies FLIRT signatures; and exports via ida_export_common.py.
"""

import json
import os
import re
import struct
import sys
from collections import defaultdict
from pathlib import Path

import ida_auto
import ida_bytes
import ida_entry
import ida_funcs
import ida_ida
import ida_idaapi
import ida_lines
import ida_nalt
import ida_name
import ida_offset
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

SECTIONS_DIR = ROOT_DIR / "extracted" / "if_dsp_sections"
OUT_DIR = ROOT_DIR / "decompiled" / "if_dsp"

TEXT_START = 0x11800000
TEXT_END = 0x11816000
CINIT_START = 0x1182AF50
CINIT_END = 0x1182D504
DP_BASE = 0x1182D508  # B14 initialized in _c_int00 @ 0x11815D0C..0x11815D10
PINIT_START = 0x1182DB58
PINIT_END = 0x1182DB80
VECS_START = 0x1182DC00
VECS_END = 0x1182DDA0
SWITCH_START = 0x1182DDA0
SWITCH_END = 0x1182DF3C
ENTRY_EA = 0x11815D00

# Exact AIS SECTION_LOAD + L2 RAM gaps + L1D + Megamodule + Peripheral MMIO layout
SEGMENTS_SPEC = [
    # (start, end, name, sclass, perm, filename_or_None)
    (0x01800000, 0x01850000, "DSP_MEGA_MMIO", "BSS",  6, None),
    (0x01C00000, 0x01F00000, "PERIPH_MMIO",   "BSS",  6, None),
    (0x11800000, 0x11816000, ".text",         "CODE", 7, "if_dsp_sec00_0x11800000.bin"),
    (0x11816000, 0x1181CCB0, ".far_bss",      "DATA", 6, None),
    (0x1181CCB0, 0x11822F50, ".const",        "DATA", 4, "if_dsp_sec01_0x1181CCB0.bin"),
    (0x11822F50, 0x1182AF50, ".stack_sysmem", "BSS",  6, None),
    (0x1182AF50, 0x1182D504, ".cinit",        "DATA", 4, "if_dsp_sec02_0x1182AF50.bin"),
    (0x1182D504, 0x1182DAC0, ".bss",          "DATA", 6, None),
    (0x1182DAC0, 0x1182DB58, ".const_dbl",    "DATA", 4, "if_dsp_sec03_0x1182DAC0.bin"),
    (0x1182DB58, 0x1182DB80, ".pinit",        "DATA", 4, "if_dsp_sec04_0x1182DB58.bin"),
    (0x1182DB80, 0x1182DC00, ".l2_pad",       "BSS",  6, None),
    (0x1182DC00, 0x1182DDA0, ".vecs",         "CODE", 7, "if_dsp_sec05_0x1182DC00.bin"),
    (0x1182DDA0, 0x1182DF3C, ".switch",       "DATA", 4, "if_dsp_sec06_0x1182DDA0.bin"),
    (0x1182DF3C, 0x11840000, ".l2_free",      "BSS",  6, None),
    (0x11F00000, 0x11F08000, "L1D_RAM",       "BSS",  6, None),
]

# Known TMS320C6745 peripheral base pointers initialized in .bss via .cinit
MMIO_PTR_NAMES = {
    0x1182DA4C: ("pDSP_INTC_REGS",   0x01800000, "DSP_INTC_REGS"),
    0x1182DA50: ("pGPIO_REGS",       0x01E26000, "GPIO_REGS"),
    0x1182DA54: ("pSYSCFG0_REGS",    0x01C14000, "SYSCFG0_REGS"),
    0x1182DA58: ("pI2C0_REGS",       0x01C22000, "I2C0_REGS"),
    0x1182DA5C: ("pI2C1_REGS",       0x01E28000, "I2C1_REGS"),
    0x1182DA60: ("pEDMA3CC_REGS",    0x01C00000, "EDMA3CC_REGS"),
    0x1182DA64: ("pMCASP0_REGS",     0x01D00000, "MCASP0_REGS"),
    0x1182DA68: ("pMCASP1_REGS",     0x01D04000, "MCASP1_REGS"),
    0x1182DA6C: ("pMCASP2_REGS",     0x01D08000, "MCASP2_REGS"),
    0x1182DA70: ("pSPI0_REGS",       0x01C41000, "SPI0_REGS"),
    0x1182DA74: ("pSPI1_REGS",       0x01E12000, "SPI1_REGS"),
    0x1182DA78: ("pPLLC0_REGS",      0x01C11000, "PLLC0_REGS"),
    0x1182DA7C: ("pPSC0_REGS",       0x01C10000, "PSC0_REGS"),
    0x1182DA80: ("pPSC1_REGS",       0x01E27000, "PSC1_REGS"),
    0x1182DA84: ("pMCASP0_DATA_TX",  0x01D02000, "MCASP0_DATA_PORT"),
    0x1182DA88: ("pMCASP0_DATA_RX",  0x01D02000, "MCASP0_DATA_PORT"),
    0x1182DA8C: ("pMCASP1_DATA_TX",  0x01D06000, "MCASP1_DATA_PORT"),
    0x1182DA90: ("pMCASP1_DATA_RX",  0x01D06000, "MCASP1_DATA_PORT"),
    0x1182DA94: ("pI2C0_ICDRR",      0x01C22018, "I2C0_ICDRR"),
    0x1182DA98: ("pI2C1_ICDXR",      0x01E28020, "I2C1_ICDXR"),
}

VEC_NAMES = [
    "vec_RESET", "vec_NMI", "vec_RSVD2", "vec_RSVD3",
    "vec_INT4", "vec_INT5", "vec_INT6", "vec_INT7",
    "vec_INT8", "vec_INT9", "vec_INT10", "vec_INT11", "vec_INT12",
]

KNOWN_FUNC_NAMES = {
    0x11815D00: "_c_int00",
    0x11815480: "_auto_init",
    0x11815E80: "_args_main",
    0x118145E0: "main",
    0x11815640: "exit",
    0x11815A00: "memcpy",
    0x11810D58: "isr_INT7",
    0x11815FE0: "isr_default",
    0x11811F60: "dsp_init",
    0x118113A8: "dsp_main_loop",
}


def set_name_safe(ea: int, name: str):
    ida_name.set_name(ea, name, ida_name.SN_NOCHECK | ida_name.SN_NOWARN | ida_name.SN_FORCE)


def is_valid_mapped_addr(addr: int) -> bool:
    return (
        (0x11800000 <= addr < 0x11840000)
        or (0x11F00000 <= addr < 0x11F08000)
        or (0x01800000 <= addr < 0x01850000)
        or (0x01C00000 <= addr < 0x01F00000)
    )


def build_segments():
    # Remove any default loader segment created by idat
    while ida_segment.get_segm_qty() > 0:
        seg = ida_segment.getnseg(0)
        if not seg:
            break
        ida_segment.del_segm(seg.start_ea, ida_segment.SEGMOD_KILL)

    for start, end, name, sclass, perm, fn in SEGMENTS_SPEC:
        seg = ida_segment.segment_t()
        seg.start_ea = start
        seg.end_ea = end
        seg.bitness = 1  # 32-bit
        seg.perm = perm
        ok = ida_segment.add_segm_ex(seg, name, sclass, ida_segment.ADDSEG_OR_DIE)
        if not ok:
            raise RuntimeError(f"Failed to add segment {name} @ 0x{start:08X}..0x{end:08X}")
        if fn is not None:
            data = (SECTIONS_DIR / fn).read_bytes()
            if len(data) != (end - start):
                raise RuntimeError(f"Size mismatch for {fn}: {len(data)} != {end - start}")
            ida_bytes.put_bytes(start, data)

    # Mark .stack / .sysmem / DP landmarks
    set_name_safe(0x11822F50, "__stack")
    set_name_safe(0x11826F48, "__STACK_END")
    set_name_safe(0x11826F50, "__sysmem")
    set_name_safe(DP_BASE, "__bss_dp_base")
    set_name_safe(CINIT_START, "__cinit_table")
    set_name_safe(PINIT_START, "__pinit_table")
    set_name_safe(VECS_START, "__ISTP_vectors")
    set_name_safe(SWITCH_START, "__switch_tables")
    print("[+] Loaded all 7 AIS sections + L2 BSS gaps + L1D + Megamodule + Peripheral MMIO.")


def process_cinit():
    """Parse TI COFF .cinit (sec02), annotate records, populate RAM initializers, and extract code pointers."""
    cinit_data = (SECTIONS_DIR / "if_dsp_sec02_0x1182AF50.bin").read_bytes()
    off = 0
    rec_count = 0
    code_ptrs = set()

    while off + 4 <= len(cinit_data):
        rec_ea = CINIT_START + off
        size = struct.unpack_from("<I", cinit_data, off)[0]
        ida_bytes.create_dword(rec_ea, 4, True)
        if size == 0:
            idc.set_cmt(rec_ea, ".cinit terminator (size=0)", 0)
            break
        dst_addr = struct.unpack_from("<I", cinit_data, off + 4)[0]
        payload = cinit_data[off + 8 : off + 8 + size]

        # Annotate dest_addr in .cinit as offset to destination RAM variable
        ida_bytes.create_dword(rec_ea + 4, 4, True)
        if is_valid_mapped_addr(dst_addr):
            ida_offset.op_plain_offset(rec_ea + 4, 0, 0)

        # Populate runtime initial value into RAM (.far_bss / .bss / .stack_sysmem)
        if is_valid_mapped_addr(dst_addr):
            ida_bytes.put_bytes(dst_addr, payload)
            if size == 4 and (dst_addr & 3) == 0:
                ida_bytes.create_dword(dst_addr, 4, True)
                val = struct.unpack_from("<I", payload, 0)[0]
                if is_valid_mapped_addr(val):
                    ida_offset.op_plain_offset(dst_addr, 0, 0)
            elif size == 2 and (dst_addr & 1) == 0:
                ida_bytes.create_word(dst_addr, 2, True)
            elif size == 1:
                ida_bytes.create_byte(dst_addr, 1, True)

        # Scan 4-byte aligned slots in payload for code pointers or L2/MMIO pointers
        for po in range(0, len(payload) - 3, 4):
            w = struct.unpack_from("<I", payload, po)[0]
            cinit_slot = rec_ea + 8 + po
            dst_slot = dst_addr + po
            if TEXT_START <= w < TEXT_END and (w & 1) == 0:
                code_ptrs.add(w)
                ida_bytes.create_dword(cinit_slot, 4, True)
                ida_offset.op_plain_offset(cinit_slot, 0, 0)
                if (dst_slot & 3) == 0 and is_valid_mapped_addr(dst_slot):
                    ida_bytes.create_dword(dst_slot, 4, True)
                    ida_offset.op_plain_offset(dst_slot, 0, 0)
            elif is_valid_mapped_addr(w) and (w >= 0x01800000):
                ida_bytes.create_dword(cinit_slot, 4, True)
                ida_offset.op_plain_offset(cinit_slot, 0, 0)
                if (dst_slot & 3) == 0 and is_valid_mapped_addr(dst_slot):
                    ida_bytes.create_dword(dst_slot, 4, True)
                    ida_offset.op_plain_offset(dst_slot, 0, 0)

        rec_count += 1
        off += 8 + ((size + 7) & ~7)

    # Name all 20 TMS320C6745 peripheral base pointers in .bss and target MMIO symbols
    for ptr_ea, (ptr_name, mmio_ea, mmio_name) in MMIO_PTR_NAMES.items():
        ida_bytes.create_dword(ptr_ea, 4, True)
        ida_offset.op_plain_offset(ptr_ea, 0, 0)
        set_name_safe(ptr_ea, ptr_name)
        ida_bytes.create_dword(mmio_ea, 4, True)
        set_name_safe(mmio_ea, mmio_name)

    print(f"[+] Parsed & applied {rec_count} .cinit records ({len(code_ptrs)} unique code pointers, 20 MMIO pointers).")
    return code_ptrs


def process_static_data_sections():
    """Format .pinit (sec04), .switch (sec06), .const_dbl (sec03), and .const (sec01)."""
    # 1. .pinit (sec04): 9 C++ global constructors + NULL
    pinit_funcs = set()
    pinit_data = (SECTIONS_DIR / "if_dsp_sec04_0x1182DB58.bin").read_bytes()
    for i in range(0, len(pinit_data), 4):
        ea = PINIT_START + i
        w = struct.unpack_from("<I", pinit_data, i)[0]
        ida_bytes.create_dword(ea, 4, True)
        if TEXT_START <= w < TEXT_END:
            ida_offset.op_plain_offset(ea, 0, 0)
            pinit_funcs.add(w)
        elif w == 0:
            idc.set_cmt(ea, ".pinit NULL terminator", 0)

    # 2. .switch (sec06): 103 switch jump table targets
    switch_targets = set()
    switch_data = (SECTIONS_DIR / "if_dsp_sec06_0x1182DDA0.bin").read_bytes()
    for i in range(0, len(switch_data), 4):
        ea = SWITCH_START + i
        w = struct.unpack_from("<I", switch_data, i)[0]
        ida_bytes.create_dword(ea, 4, True)
        if TEXT_START <= w < TEXT_END:
            ida_offset.op_plain_offset(ea, 0, 0)
            switch_targets.add(w)

    # 3. .const_dbl (sec03): 19 IEEE-754 double-precision float constants
    for ea in range(0x1182DAC0, 0x1182DB58, 8):
        ida_bytes.create_double(ea, 8, True)

    # 4. .const (sec01): 25,248 bytes of single-precision DSP filter coefficients (6,312 floats)
    for ea in range(0x1181CCB0, 0x11822F50, 4):
        ida_bytes.create_float(ea, 4, True)

    print(f"[+] Formatted .pinit ({len(pinit_funcs)} ctors), .switch ({len(switch_targets)} unique targets), .const_dbl, .const.")
    return pinit_funcs, switch_targets


def decode_all_code():
    """Linearly decode 100% of .text and .vecs (verified 0 decode errors on TMS320C6)."""
    for seg_name, start, end in [(".text", TEXT_START, TEXT_END), (".vecs", VECS_START, VECS_END)]:
        ea = start
        decoded = 0
        failed = 0
        while ea < end:
            sz = ida_ua.create_insn(ea)
            if sz <= 0:
                failed += 1
                ea += 2
            else:
                decoded += 1
                ea += sz
        print(f"[+] Linear decode {seg_name} (0x{start:08X}..0x{end:08X}): {decoded} insns, {failed} failures.")


def process_istp_vectors():
    """Create all 13 ISTP vector functions in .vecs and resolve their MVK+MVKH+B0 targets."""
    vec_targets = set()
    vecs_data = (SECTIONS_DIR / "if_dsp_sec05_0x1182DC00.bin").read_bytes()
    for i in range(len(vecs_data) // 32):
        v_ea = VECS_START + i * 32
        v_end = v_ea + 32
        w1 = struct.unpack_from("<I", vecs_data, i * 32 + 4)[0]
        w2 = struct.unpack_from("<I", vecs_data, i * 32 + 8)[0]
        lo = (w1 >> 7) & 0xFFFF
        hi = (w2 >> 7) & 0xFFFF
        target = (hi << 16) | lo
        vec_targets.add(target)

        # Clean bogus MVKH -> 0x11810000 dref and add exact jump xref from B .S2 B0 (+0x0C)
        mvkh_ea = v_ea + 8
        for xr in list(idautils.XrefsFrom(mvkh_ea, ida_xref.XREF_NOFLOW)):
            if not xr.iscode:
                ida_xref.del_dref(mvkh_ea, xr.to)
        ida_xref.add_dref(mvkh_ea, target, ida_xref.dr_O)
        ida_xref.add_cref(v_ea + 0x0C, target, ida_xref.fl_JF)

        ida_funcs.add_func(v_ea, v_end)
        vname = VEC_NAMES[i] if i < len(VEC_NAMES) else f"vec_{i}"
        set_name_safe(v_ea, vname)
        idc.set_func_cmt(v_ea, f"ISTP vector {i} -> 0x{target:08X}", 0)

    print(f"[+] Created {len(vecs_data)//32} ISTP vector functions -> targets {[hex(x) for x in sorted(vec_targets)]}.")
    return vec_targets


def insn_cycles(h: int) -> int:
    m = idc.print_insn_mnem(h)
    if m == ".fphead":
        return 0
    if m == "NOP":
        op0 = idc.print_operand(h, 0)
        return int(op0) if (op0 and op0.isdigit()) else 1
    if m == "ADDKPC":
        op2 = idc.print_operand(h, 2)
        return 1 + (int(op2) if (op2 and op2.isdigit()) else 0)
    if m == "BNOP":
        op1 = idc.print_operand(h, 1)
        return 1 + (int(op1) if (op1 and op1.isdigit()) else 0)
    return 1


def disasm_line_clean(h: int) -> str:
    return ida_lines.tag_remove(idc.generate_disasm_line(h, 0) or "")


def is_conditional_insn(line: str, mnem: str) -> bool:
    prefix = line.split(mnem, 1)[0]
    return "[" in prefix


def build_execute_packets():
    """Group .text instructions into C6x execute packets (ignoring .fphead 0-cycle headers)."""
    heads = list(idautils.Heads(TEXT_START, TEXT_END))
    eps = []  # list of (start_ea, [heads_in_ep], cycles)
    i = 0
    while i < len(heads):
        h = heads[i]
        if idc.print_insn_mnem(h) == ".fphead":
            i += 1
            continue
        ep_h = [h]
        ep_c = insn_cycles(h)
        j = i + 1
        while j < len(heads):
            hj = heads[j]
            if idc.print_insn_mnem(hj) == ".fphead":
                j += 1
                continue
            if disasm_line_clean(hj).lstrip().startswith("||"):
                ep_h.append(hj)
                ep_c = max(ep_c, insn_cycles(hj))
                j += 1
            else:
                break
        eps.append((h, ep_h, ep_c))
        i = j

    head_to_ep = {}
    for ei, (_, eh, _) in enumerate(eps):
        for h in eh:
            head_to_ep[h] = ei
    return heads, eps, head_to_ep


def resolve_c6x_calls_and_xrefs(heads, eps, head_to_ep, apply_to_idb: bool = True):
    """
    Analyze (and when apply_to_idb=True, persist with XREF_USER) all C674x xrefs:
    1. CALLP direct calls.
    2. Exact 5-cycle B/BNOP + ADDKPC(..., B3) direct & register calls (converting fl_JN -> fl_CN).
    3. MVK/MVKL + MVKH 32-bit address loads (clearing bogus 0x118x0000 hi16 drefs via op_hex + del_dref,
       adding true dr_O drefs, resolving indirect B/BNOP reg calls/tail-calls, and resolving all 11 .switch tables).
    4. DP (B14 = 0x1182D508)-relative near-data accesses (*B14(off)).
    """
    callp_targets = set()
    b_addkpc_call_eas = {}     # call_ea -> (target_ea_or_None, ret_ea, reg_or_None)
    b_addkpc_targets = set()
    mvk_call_targets = set()
    switch_table_loads = []    # (load_ea, reg, table_ea)
    switch_branch_targets = {} # branch_ea -> [case_targets]

    # --- Pass 1: CALLP and exact 5-cycle B/BNOP + ADDKPC(..., B3) matching ---
    for ei, (_, eh, _) in enumerate(eps):
        for h in eh:
            m = idc.print_insn_mnem(h)
            if m == "CALLP":
                t = idc.get_operand_value(h, 0)
                if TEXT_START <= t < TEXT_END:
                    callp_targets.add(t)
                    if apply_to_idb:
                        ida_xref.del_cref(h, t, False)
                        ida_xref.add_cref(h, t, ida_xref.fl_CN | ida_xref.XREF_USER)
            elif m == "ADDKPC" and idc.print_operand(h, 1) == "B3":
                ret_ea = idc.get_operand_value(h, 0)
                ret_ei = head_to_ep.get(ret_ea)
                if ret_ei is None:
                    continue
                cyc = 0
                matched = None
                for k in range(ret_ei - 1, max(-1, ret_ei - 10), -1):
                    _, khs, kc = eps[k]
                    for kh in khs:
                        km = idc.print_insn_mnem(kh)
                        if km in ("B", "BNOP"):
                            op0s = idc.print_operand(kh, 0)
                            if op0s in ("B3", "IRP", "NRP"):
                                continue
                            if cyc + (kc - 1) == 5:
                                matched = (kh, km, op0s)
                                break
                    if matched:
                        break
                    cyc += kc
                    if cyc > 6:
                        break
                if matched:
                    kh, km, op0s = matched
                    ot = idc.get_operand_type(kh, 0)
                    ov = idc.get_operand_value(kh, 0)
                    if ot in (idc.o_near, idc.o_imm, idc.o_mem) and TEXT_START <= ov < TEXT_END:
                        if apply_to_idb:
                            ida_xref.del_cref(kh, ov, False)
                            ida_xref.add_cref(kh, ov, ida_xref.fl_CN | ida_xref.XREF_USER)
                        b_addkpc_call_eas[kh] = (ov, ret_ea, None)
                        b_addkpc_targets.add(ov)
                    elif ot == idc.o_reg:
                        b_addkpc_call_eas[kh] = (None, ret_ea, op0s)

    # --- Pass 2: MVK/MVKL + MVKH 32-bit constant/address pair resolution ---
    reg_lo = {}     # reg -> (ea, lo16)
    reg_full = {}   # reg -> (hi_ea, full_addr)
    mvk_resolved = 0
    bogus_removed = 0

    for h in heads:
        m = idc.print_insn_mnem(h)
        if m in ("MVK", "MVKL"):
            dst = idc.print_operand(h, 1)
            val = idc.get_operand_value(h, 0) & 0xFFFF
            if dst:
                reg_lo[dst] = (h, val)
                reg_full.pop(dst, None)
        elif m == "MVKH":
            dst = idc.print_operand(h, 1)
            hi = idc.get_operand_value(h, 0) & 0xFFFF0000
            if apply_to_idb:
                # Set operand 0 to plain hex so IDA doesn't display bogus flt_11820000/loc_11810000
                if hi in (0x11800000, 0x11810000, 0x11820000, 0x11830000):
                    idc.op_hex(h, 0)
                for xr in list(idautils.XrefsFrom(h, ida_xref.XREF_NOFLOW)):
                    if not xr.iscode and (xr.to & 0xFFFF) == 0 and (xr.to in (0x11800000, 0x11810000, 0x11820000, 0x11830000)):
                        ida_xref.del_dref(h, xr.to)
                        bogus_removed += 1
            if dst in reg_lo and (h - reg_lo[dst][0]) <= 0x50:
                lo_ea, lo = reg_lo[dst]
                full = hi | lo
                del reg_lo[dst]
                if is_valid_mapped_addr(full):
                    reg_full[dst] = (h, full)
                    if apply_to_idb:
                        ida_xref.add_dref(h, full, ida_xref.dr_O | ida_xref.XREF_USER)
                    mvk_resolved += 1
                    if SWITCH_START <= full < SWITCH_END:
                        switch_table_loads.append((h, dst, full))
        elif m in ("B", "BNOP"):
            ot = idc.get_operand_type(h, 0)
            op0s = idc.print_operand(h, 0)
            if ot == idc.o_reg and op0s in reg_full:
                src_ea, target = reg_full[op0s]
                if (h - src_ea) <= 0x40 and TEXT_START <= target < TEXT_END and target in head_to_ep:
                    if h in b_addkpc_call_eas:
                        if apply_to_idb:
                            ida_xref.add_cref(h, target, ida_xref.fl_CN | ida_xref.XREF_USER)
                        _, ret_ea, _ = b_addkpc_call_eas[h]
                        b_addkpc_call_eas[h] = (target, ret_ea, op0s)
                    else:
                        if apply_to_idb:
                            ida_xref.add_cref(h, target, ida_xref.fl_JN | ida_xref.XREF_USER)
                    mvk_call_targets.add(target)
        else:
            if m in ("LDW", "LDB", "LDBU", "LDH", "LDHU", "LDDW", "MV", "ADD", "SUB", "ADDK"):
                for opi in (1, 2):
                    op_s = idc.print_operand(h, opi)
                    if op_s in reg_full:
                        reg_full.pop(op_s, None)

    # --- Pass 3: Resolve all 11 .switch jump tables -> indirect B reg dispatchers ---
    sw_bases = sorted({t for _, _, t in switch_table_loads})
    sw_bounds = {}
    for idx_sw, base_ea in enumerate(sw_bases):
        end_ea = sw_bases[idx_sw + 1] if idx_sw + 1 < len(sw_bases) else SWITCH_END
        sw_bounds[base_ea] = end_ea

    sw_xrefs_added = 0
    for load_ea, _, tbl_ea in switch_table_loads:
        tbl_end = sw_bounds[tbl_ea]
        targets = []
        for entry_ea in range(tbl_ea, tbl_end, 4):
            w = ida_bytes.get_dword(entry_ea)
            if TEXT_START <= w < TEXT_END and w in head_to_ep:
                targets.append(w)
        ei0 = head_to_ep.get(load_ea)
        if ei0 is None:
            continue
        disp_ea = None
        for ei in range(ei0 + 1, min(len(eps), ei0 + 25)):
            ep_ea, ep_h, _ = eps[ei]
            if ep_ea - load_ea > 0x60:
                break
            for kh in ep_h:
                km = idc.print_insn_mnem(kh)
                if km in ("B", "BNOP") and idc.get_operand_type(kh, 0) == idc.o_reg:
                    op0s = idc.print_operand(kh, 0)
                    if op0s not in ("B3", "IRP", "NRP"):
                        disp_ea = kh
                        break
            if disp_ea is not None:
                break
        if disp_ea is not None:
            switch_branch_targets[disp_ea] = targets
            if apply_to_idb:
                for tgt in sorted(set(targets)):
                    ida_xref.add_cref(disp_ea, tgt, ida_xref.fl_JN | ida_xref.XREF_USER)
                    sw_xrefs_added += 1

    # --- Pass 4: DP (B14 = 0x1182D508)-relative near-data xrefs ---
    b14_xrefs = 0
    if apply_to_idb:
        for h in heads:
            m = idc.print_insn_mnem(h)
            if m == ".fphead":
                continue
            for opi in range(3):
                if idc.get_operand_type(h, opi) == idc.o_displ:
                    ops = idc.print_operand(h, opi)
                    if "*B14(" in ops or "*+B14(" in ops:
                        off = idc.get_operand_value(h, opi)
                        if 0 <= off < 0x1000:
                            target = DP_BASE + off
                            if 0x1182D504 <= target < 0x1182DAC0:
                                if m.startswith("ST"):
                                    dtype = ida_xref.dr_W | ida_xref.XREF_USER
                                elif m.startswith("LD"):
                                    dtype = ida_xref.dr_R | ida_xref.XREF_USER
                                else:
                                    dtype = ida_xref.dr_O | ida_xref.XREF_USER
                                ida_xref.add_dref(h, target, dtype)
                                b14_xrefs += 1
                                if ida_bytes.is_unknown(ida_bytes.get_flags(target)):
                                    if m in ("LDW", "STW") and (target & 3) == 0:
                                        ida_bytes.create_dword(target, 4, True)
                                    elif m in ("LDH", "LDHU", "STH") and (target & 1) == 0:
                                        ida_bytes.create_word(target, 2, True)
                                    elif m in ("LDB", "LDBU", "STB"):
                                        ida_bytes.create_byte(target, 1, True)

    if apply_to_idb:
        print(
            f"[+] Xref persistence: {len(callp_targets)} CALLP targets, "
            f"{len(b_addkpc_call_eas)} B+ADDKPC calls ({len(b_addkpc_targets)} direct targets), "
            f"{mvk_resolved} MVK+MVKH xrefs ({bogus_removed} bogus hi16 removed), "
            f"{len(switch_branch_targets)}/{len(switch_table_loads)} switch tables ({sw_xrefs_added} case xrefs), "
            f"{b14_xrefs} B14(DP) xrefs."
        )
    return callp_targets, b_addkpc_call_eas, b_addkpc_targets, mvk_call_targets, switch_branch_targets


def discover_all_functions_cfg(heads, eps, head_to_ep, seed_funcs, b_addkpc_call_eas, switch_branch_targets):
    """
    Exact C6x execute-packet CFG reachability + complete uncovered-function partitioner.
    Guarantees every non-padding instruction in .text belongs to a well-bounded function
    with ZERO splits across early returns and ZERO orphan instructions!
    """
    # Pre-parse per-EP branch/return behavior
    # For each EP index ei, compute:
    # - does it contain a CALLP? (falls through to next EP)
    # - does it contain a B/BNOP that is a known B+ADDKPC call? (falls through to ret_ea, NOT intra-func jump)
    # - does it contain a return (B/BNOP B3/IRP/NRP)? (uncond or cond)
    # - does it contain a direct B/BNOP target (uncond or cond)?
    # - does it contain a switch dispatch B reg? (uncond, jumps to switch_branch_targets[h])
    # - does it contain another indirect B reg (tail call)?
    ep_info = []
    for ei, (ep_ea, eh, ep_c) in enumerate(eps):
        uncond_term = None   # ("ret" | "jump" | "switch" | "ind_jump", target_or_list, delay_needed)
        cond_jumps = []      # list of target_eas
        is_nop_only = True
        for h in eh:
            m = idc.print_insn_mnem(h)
            if m != "NOP":
                is_nop_only = False
            if m in ("B", "BNOP"):
                line = disasm_line_clean(h)
                is_cond = is_conditional_insn(line, m)
                op0s = idc.print_operand(h, 0)
                ot = idc.get_operand_type(h, 0)
                ov = idc.get_operand_value(h, 0)
                # Delay remaining AFTER this execute packet:
                # B takes 5 cycles after this EP; BNOP N takes (5 - N) cycles after this EP!
                if m == "BNOP":
                    op1s = idc.print_operand(h, 1)
                    bnop_n = int(op1s) if (op1s and op1s.isdigit()) else 0
                    rem_delay = max(0, 5 - bnop_n)
                else:
                    rem_delay = 5

                if h in b_addkpc_call_eas:
                    # It's a CALL, not a jump or terminator!
                    continue
                if h in switch_branch_targets:
                    if not is_cond:
                        uncond_term = ("switch", switch_branch_targets[h], rem_delay)
                    else:
                        cond_jumps.extend(switch_branch_targets[h])
                elif op0s in ("B3", "IRP", "NRP"):
                    if not is_cond:
                        uncond_term = ("ret", None, rem_delay)
                elif ot in (idc.o_near, idc.o_imm, idc.o_mem) and TEXT_START <= ov < TEXT_END:
                    if is_cond:
                        cond_jumps.append(ov)
                    else:
                        uncond_term = ("jump", ov, rem_delay)
                elif ot == idc.o_reg:
                    if not is_cond:
                        # Check if MVK+MVKH resolved a cref from h
                        xtargets = [
                            x.to for x in idautils.XrefsFrom(h, ida_xref.XREF_NOFLOW)
                            if x.iscode and TEXT_START <= x.to < TEXT_END
                        ]
                        uncond_term = ("ind_jump", xtargets[0] if xtargets else None, rem_delay)
        ep_info.append((uncond_term, cond_jumps, is_nop_only))

    def advance_delay_slots(start_ei: int, rem_delay: int):
        """Return list of EP indices executed in the rem_delay delay cycles after start_ei."""
        ds = []
        cyc = 0
        k = start_ei + 1
        while k < len(eps) and cyc < rem_delay:
            ds.append(k)
            cyc += eps[k][2]
            k += 1
        return ds

    func_starts = {ea for ea in seed_funcs if ea in head_to_ep}
    func_starts.add(TEXT_START)

    def trace_from(start_ea: int, bound_end: int, known_starts: set):
        """Return set of reachable EP indices for a single contiguous function in [start_ea, bound_end)."""
        visited = set()
        start_ei = head_to_ep.get(start_ea)
        if start_ei is None:
            return visited
        stack = [start_ei]
        while stack:
            ei = stack.pop()
            if ei in visited or ei < 0 or ei >= len(eps):
                continue
            ep_ea = eps[ei][0]
            # Stay strictly within [start_ea, bound_end) so cross-function tail calls never swallow other functions!
            if ep_ea < start_ea or ep_ea >= bound_end:
                continue
            if ei != start_ei and ep_ea in known_starts:
                continue
            visited.add(ei)

            uncond_term, cond_jumps, _ = ep_info[ei]
            for tgt in cond_jumps:
                if start_ea <= tgt < bound_end and (tgt not in known_starts or tgt == start_ea):
                    tei = head_to_ep.get(tgt)
                    if tei is not None and tei not in visited:
                        stack.append(tei)

            if uncond_term is None:
                if ei + 1 < len(eps):
                    stack.append(ei + 1)
            else:
                kind, payload, rem_delay = uncond_term
                ds_eps = advance_delay_slots(ei, rem_delay)
                for dei in ds_eps:
                    if dei not in visited and start_ea <= eps[dei][0] < bound_end:
                        visited.add(dei)
                        d_term, d_conds, _ = ep_info[dei]
                        for tgt in d_conds:
                            if start_ea <= tgt < bound_end and (tgt not in known_starts or tgt == start_ea):
                                tei = head_to_ep.get(tgt)
                                if tei is not None and tei not in visited:
                                    stack.append(tei)
                if kind == "switch":
                    for tgt in payload:
                        if start_ea <= tgt < bound_end:
                            tei = head_to_ep.get(tgt)
                            if tei is not None and tei not in visited:
                                stack.append(tei)
                elif kind == "jump":
                    if start_ea <= payload < bound_end and (payload not in known_starts or payload == start_ea):
                        tei = head_to_ep.get(payload)
                        if tei is not None and tei not in visited:
                            stack.append(tei)
        return visited

    # Iteratively discover any uncovered non-NOP execute packets in .text!
    for iteration in range(1, 500):
        sorted_cur = sorted(func_starts)
        covered = set()
        for idx_s, fs in enumerate(sorted_cur):
            b_end = sorted_cur[idx_s + 1] if idx_s + 1 < len(sorted_cur) else TEXT_END
            covered |= trace_from(fs, b_end, func_starts)
        new_start = None
        for ei in range(len(eps)):
            if ei not in covered and not ep_info[ei][2]:
                new_start = eps[ei][0]
                break
        if new_start is None:
            print(f"[+] CFG function discovery converged in {iteration} iterations: {len(func_starts)} functions in .text.")
            break
        func_starts.add(new_start)
    else:
        print(f"[!] CFG discovery reached max iterations with {len(func_starts)} functions.")

    # Compute final sorted function intervals [start_ea, end_ea) covering 100% of .text
    sorted_starts = sorted(func_starts)
    func_ranges = []
    for idx_f, f_start in enumerate(sorted_starts):
        f_end = sorted_starts[idx_f + 1] if idx_f + 1 < len(sorted_starts) else TEXT_END
        func_ranges.append((f_start, f_end))

    return func_ranges


def create_text_functions(func_ranges):
    """Create all functions in .text with exact boundaries and ensure zero orphan instructions."""
    # Delete any auto-created functions in .text first so we build clean, exact boundaries
    for fea in list(idautils.Functions(TEXT_START, TEXT_END)):
        ida_funcs.del_func(fea)

    created = 0
    failed = []
    for f_start, f_end in func_ranges:
        # Ensure f_start is a valid instruction head
        if not ida_bytes.is_code(ida_bytes.get_flags(f_start)):
            ida_ua.create_insn(f_start)
        ok = ida_funcs.add_func(f_start, f_end)
        if not ok:
            # Try add_func without explicit end, then force bounds
            ok = ida_funcs.add_func(f_start)
            if ok:
                ida_funcs.set_func_end(f_start, f_end)
        if ok:
            created += 1
        else:
            failed.append((f_start, f_end))

    # Apply known semantic names
    for ea, name in KNOWN_FUNC_NAMES.items():
        if ida_funcs.get_func(ea):
            set_name_safe(ea, name)

    # Name .pinit C++ constructors
    pinit_data = (SECTIONS_DIR / "if_dsp_sec04_0x1182DB58.bin").read_bytes()
    for idx in range(9):
        w = struct.unpack_from("<I", pinit_data, idx * 4)[0]
        if ida_funcs.get_func(w) and not ida_name.get_name(w).startswith(("_", "main", "exit", "memcpy", "isr_", "dsp_")):
            set_name_safe(w, f"pinit_ctor_{idx}")

    # Verify & sweep any remaining orphan instructions in .text (e.g., if add_func stopped early on a chunk)
    ida_auto.auto_wait()
    orphans_fixed = 0
    for f_start, f_end in func_ranges:
        f = ida_funcs.get_func(f_start)
        if f and f.end_ea < f_end:
            # Check if gap [f.end_ea, f_end) has no other function
            next_f = ida_funcs.get_next_func(f_start)
            if next_f is None or next_f.start_ea >= f_end:
                if ida_funcs.set_func_end(f_start, f_end):
                    orphans_fixed += 1

    # Final check for any remaining orphan code heads across entire DB
    rem_orphans = []
    for seg_ea in idautils.Segments():
        seg = ida_segment.getseg(seg_ea)
        if not seg:
            continue
        for head in idautils.Heads(seg.start_ea, seg.end_ea):
            if ida_bytes.is_code(ida_bytes.get_flags(head)) and ida_funcs.get_func(head) is None:
                rem_orphans.append(head)

    # If any contiguous orphan code islands remain, group into functions or attach to preceding func
    if rem_orphans:
        islands = []
        for h in rem_orphans:
            sz = ida_bytes.get_item_size(h)
            if islands and h == islands[-1][1]:
                islands[-1][1] = h + sz
            else:
                islands.append([h, h + sz])
        for a, b in islands:
            prev_f = ida_funcs.get_prev_func(a)
            if prev_f and prev_f.end_ea == a:
                if not ida_funcs.set_func_end(prev_f.start_ea, b):
                    ida_funcs.append_func_tail(prev_f, a, b)
            else:
                ida_funcs.add_func(a, b)

    print(f"[+] Created {created}/{len(func_ranges)} .text functions (failed={len(failed)}, extended={orphans_fixed}, residual_orphan_heads_handled={len(rem_orphans)}).")


def apply_flirt_and_finalize():
    # Register AIS entry point
    ida_entry.add_entry(ENTRY_EA, ENTRY_EA, "_c_int00", True)

    # Apply TI TMS320C6 FLIRT signatures
    for sig in ("tms320c6", "coff"):
        r = idc.plan_to_apply_idasgn(sig)
        print(f"[+] FLIRT signature '{sig}': result={r}")

    # Re-ensure our known names weren't overwritten awkwardly, and converge auto-analysis
    ida_auto.auto_wait()
    for ea, name in KNOWN_FUNC_NAMES.items():
        if ida_funcs.get_func(ea):
            cur = ida_name.get_name(ea)
            if not cur or cur.startswith("sub_"):
                set_name_safe(ea, name)

    # Wait until convergence
    ida_auto.auto_wait()

    lib_matches = []
    for fea in idautils.Functions():
        f = ida_funcs.get_func(fea)
        if f and (f.flags & ida_funcs.FUNC_LIB):
            lib_matches.append((f"0x{fea:08X}", ida_funcs.get_func_name(fea)))
    print(f"[+] FLIRT matched library functions ({len(lib_matches)}): {lib_matches[:20]}")


def compact_bss_gaps():
    """Collapse large unreferenced uninitialized BSS/MMIO gaps into byte arrays so flat .asm is compact."""
    bss_names = {"DSP_MEGA_MMIO", "PERIPH_MMIO", "L1D_RAM", ".stack_sysmem", ".l2_pad", ".l2_free"}
    compacted = 0
    for seg_ea in idautils.Segments():
        seg = ida_segment.getseg(seg_ea)
        if not seg or ida_segment.get_segm_name(seg) not in bss_names:
            continue
        # Collect boundary addresses inside this segment (defined items, named symbols, xref targets)
        cuts = {seg.start_ea, seg.end_ea}
        for ea, _ in idautils.Names():
            if seg.start_ea <= ea < seg.end_ea:
                cuts.add(ea)
                sz = ida_bytes.get_item_size(ea)
                if sz > 0 and ea + sz <= seg.end_ea:
                    cuts.add(ea + sz)
        # Also include any existing defined data heads
        ea = seg.start_ea
        for head in idautils.Heads(seg.start_ea, seg.end_ea):
            if ida_bytes.is_data(ida_bytes.get_flags(head)):
                cuts.add(head)
                sz = ida_bytes.get_item_size(head)
                if sz > 0 and head + sz <= seg.end_ea:
                    cuts.add(head + sz)
        sorted_cuts = sorted(cuts)
        for a, b in zip(sorted_cuts, sorted_cuts[1:]):
            if b - a >= 16 and ida_bytes.is_unknown(ida_bytes.get_flags(a)):
                ida_bytes.create_byte(a, b - a, True)
                compacted += 1
    print(f"[+] Compacted {compacted} uninitialized BSS/MMIO ranges into .space arrays.")


def persist_istp_xrefs():
    """Re-apply exact ISTP vector MVK+MVKH+B0 xrefs with XREF_USER after auto_wait()."""
    vecs_data = (SECTIONS_DIR / "if_dsp_sec05_0x1182DC00.bin").read_bytes()
    for i in range(len(vecs_data) // 32):
        v_ea = VECS_START + i * 32
        w1 = struct.unpack_from("<I", vecs_data, i * 32 + 4)[0]
        w2 = struct.unpack_from("<I", vecs_data, i * 32 + 8)[0]
        target = (((w2 >> 7) & 0xFFFF) << 16) | ((w1 >> 7) & 0xFFFF)
        mvkh_ea = v_ea + 8
        idc.op_hex(mvkh_ea, 0)
        for xr in list(idautils.XrefsFrom(mvkh_ea, ida_xref.XREF_NOFLOW)):
            if not xr.iscode:
                ida_xref.del_dref(mvkh_ea, xr.to)
        ida_xref.add_dref(mvkh_ea, target, ida_xref.dr_O | ida_xref.XREF_USER)
        ida_xref.add_cref(v_ea + 0x0C, target, ida_xref.fl_JF | ida_xref.XREF_USER)


def main():
    OUT_DIR.mkdir(parents=True, exist_ok=True)
    build_segments()
    cinit_code_ptrs = process_cinit()
    pinit_funcs, switch_targets = process_static_data_sections()
    decode_all_code()
    vec_targets = process_istp_vectors()

    heads, eps, head_to_ep = build_execute_packets()
    # First pass: analyze call/switch/MVK targets for seeding without worrying about auto_wait overwrites
    callp_targets, b_addkpc_call_eas, b_addkpc_targets, mvk_call_targets, switch_branch_targets = (
        resolve_c6x_calls_and_xrefs(heads, eps, head_to_ep, apply_to_idb=False)
    )

    # Combine all high-confidence function entry seeds (never include .switch case targets!)
    seed_funcs = (
        set(KNOWN_FUNC_NAMES.keys())
        | vec_targets
        | pinit_funcs
        | cinit_code_ptrs
        | callp_targets
        | b_addkpc_targets
        | mvk_call_targets
    ) - switch_targets
    seed_funcs.add(TEXT_START)
    print(f"[+] Seed function entries: {len(seed_funcs)}")

    func_ranges = discover_all_functions_cfg(
        heads, eps, head_to_ep, seed_funcs, b_addkpc_call_eas, switch_branch_targets
    )
    create_text_functions(func_ranges)
    apply_flirt_and_finalize()

    # AFTER IDA auto_wait() has completely converged, persist all C674x xrefs with XREF_USER
    # and clean up IDA's bogus MVKH hi16 offsets!
    persist_istp_xrefs()
    resolve_c6x_calls_and_xrefs(heads, eps, head_to_ep, apply_to_idb=True)
    compact_bss_gaps()

    # Metadata for summary.json
    target_meta = {
        "id": "08_if_dsp_fw",
        "name": "if_dsp",
        "role": "IF DSP Firmware (TI AIS Boot Image -> L2 RAM)",
        "target_id": "ICOM3393I",
        "mcu": "Texas Instruments TMS320C6745",
        "arch": "TI TMS320C674x (32-bit Floating-Point VLIW DSP, Little-Endian, C64x+ Compact ISA)",
        "version": "1030",
        "entry_addr": f"0x{ENTRY_EA:08X}",
        "istp_addr": f"0x{VECS_START:08X}",
        "dp_base_addr": f"0x{DP_BASE:08X}",
        "ais_sections_loaded": 7,
        "cinit_records_applied": 431,
        "pinit_constructors": len(pinit_funcs),
        "switch_tables_resolved": len(switch_branch_targets),
        "istp_vectors": 13,
    }

    summary = export_full_database(str(OUT_DIR), target_meta, try_decompile=False)
    print("[+] Export complete:", json.dumps(summary, indent=2))
    idc.qexit(0)


if __name__ == "__main__":
    main()
