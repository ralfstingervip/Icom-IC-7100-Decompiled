#!/usr/bin/env python3
r"""
IDAPython 9.1 Disassembly & Hex-Rays Decompilation script for ICOM IC-7100
CONTROLLER / FRONT CPU (STMicroelectronics STM32F101VF, ARM Cortex-M3 Thumb-2 LE):
  - controller_loader (02_controller_loader.bin @ 0x20000008..0x20000440)
  - controller_cpu    (05_controller_fw.bin     @ 0x08000000..0x080BF820)

Usage (via idat.exe):
  idat.exe -c -A -a- -Tbinary -pARM:ARMv7-M -L"<log>" -o"<out.i64>" ^
      -S"\"scripts/ida_disasm_controller.py\" <target>" "<input.bin>"
"""

import json
import os
import struct
import sys
from pathlib import Path

import ida_auto
import ida_bytes
import ida_entry
import ida_funcs
import ida_ida
import ida_idaapi
import ida_idp
import ida_nalt
import ida_name
import ida_offset
import ida_segment
import ida_segregs
import ida_ua
import ida_xref
import idautils
import idc

ROOT_DIR = Path(__file__).resolve().parent.parent
SCRIPTS_DIR = str(ROOT_DIR / "scripts")
if SCRIPTS_DIR not in sys.path:
    sys.path.insert(0, SCRIPTS_DIR)

from ida_export_common import export_full_database


# Standard Cortex-M3 + STM32F101XL vector table names (indices 0..75)
STM32F101XL_VECTORS = [
    "Initial_SP",            # 0  0x000
    "Reset_Handler",         # 1  0x004
    "NMI_Handler",           # 2  0x008
    "HardFault_Handler",     # 3  0x00C
    "MemManage_Handler",     # 4  0x010
    "BusFault_Handler",      # 5  0x014
    "UsageFault_Handler",    # 6  0x018
    "Reserved_07",           # 7  0x01C
    "Reserved_08",           # 8  0x020
    "Reserved_09",           # 9  0x024
    "Reserved_10",           # 10 0x028
    "SVC_Handler",           # 11 0x02C
    "DebugMon_Handler",      # 12 0x030
    "Reserved_13",           # 13 0x034
    "PendSV_Handler",        # 14 0x038
    "SysTick_Handler",       # 15 0x03C
    # External IRQs (STM32F101XL)
    "WWDG_IRQHandler",            # 16 IRQ0
    "PVD_IRQHandler",             # 17 IRQ1
    "TAMPER_IRQHandler",          # 18 IRQ2
    "RTC_IRQHandler",             # 19 IRQ3
    "FLASH_IRQHandler",           # 20 IRQ4
    "RCC_IRQHandler",             # 21 IRQ5
    "EXTI0_IRQHandler",           # 22 IRQ6
    "EXTI1_IRQHandler",           # 23 IRQ7
    "EXTI2_IRQHandler",           # 24 IRQ8
    "EXTI3_IRQHandler",           # 25 IRQ9
    "EXTI4_IRQHandler",           # 26 IRQ10
    "DMA1_Channel1_IRQHandler",   # 27 IRQ11
    "DMA1_Channel2_IRQHandler",   # 28 IRQ12
    "DMA1_Channel3_IRQHandler",   # 29 IRQ13
    "DMA1_Channel4_IRQHandler",   # 30 IRQ14
    "DMA1_Channel5_IRQHandler",   # 31 IRQ15
    "DMA1_Channel6_IRQHandler",   # 32 IRQ16
    "DMA1_Channel7_IRQHandler",   # 33 IRQ17
    "ADC1_IRQHandler",            # 34 IRQ18
    "Reserved_IRQ19",             # 35 IRQ19
    "Reserved_IRQ20",             # 36 IRQ20
    "Reserved_IRQ21",             # 37 IRQ21
    "Reserved_IRQ22",             # 38 IRQ22
    "EXTI9_5_IRQHandler",         # 39 IRQ23
    "TIM9_IRQHandler",            # 40 IRQ24
    "TIM10_IRQHandler",           # 41 IRQ25
    "TIM11_IRQHandler",           # 42 IRQ26
    "Reserved_IRQ27",             # 43 IRQ27
    "TIM2_IRQHandler",            # 44 IRQ28
    "TIM3_IRQHandler",            # 45 IRQ29
    "TIM4_IRQHandler",            # 46 IRQ30
    "I2C1_EV_IRQHandler",         # 47 IRQ31
    "I2C1_ER_IRQHandler",         # 48 IRQ32
    "I2C2_EV_IRQHandler",         # 49 IRQ33
    "I2C2_ER_IRQHandler",         # 50 IRQ34
    "SPI1_IRQHandler",            # 51 IRQ35
    "SPI2_IRQHandler",            # 52 IRQ36
    "USART1_IRQHandler",          # 53 IRQ37
    "USART2_IRQHandler",          # 54 IRQ38
    "USART3_IRQHandler",          # 55 IRQ39
    "EXTI15_10_IRQHandler",       # 56 IRQ40
    "RTCAlarm_IRQHandler",        # 57 IRQ41
    "Reserved_IRQ42",             # 58 IRQ42
    "TIM12_IRQHandler",           # 59 IRQ43
    "TIM13_IRQHandler",           # 60 IRQ44
    "TIM14_IRQHandler",           # 61 IRQ45
    "Reserved_IRQ46",             # 62 IRQ46
    "Reserved_IRQ47",             # 63 IRQ47
    "FSMC_IRQHandler",            # 64 IRQ48
    "Reserved_IRQ49",             # 65 IRQ49
    "TIM5_IRQHandler",            # 66 IRQ50
    "SPI3_IRQHandler",            # 67 IRQ51
    "UART4_IRQHandler",           # 68 IRQ52
    "UART5_IRQHandler",           # 69 IRQ53
    "TIM6_IRQHandler",            # 70 IRQ54
    "TIM7_IRQHandler",            # 71 IRQ55
    "DMA2_Channel1_IRQHandler",   # 72 IRQ56
    "DMA2_Channel2_IRQHandler",   # 73 IRQ57
    "DMA2_Channel3_IRQHandler",   # 74 IRQ58
    "DMA2_Channel4_5_IRQHandler", # 75 IRQ59
]

# Key STM32F101XL + Cortex-M3 MMIO registers for readable disassembly & Hex-Rays
STM32F1_MMIO_NAMES = {
    # APB1
    0x40000000: "TIM2_CR1",
    0x40000400: "TIM3_CR1",
    0x40000800: "TIM4_CR1",
    0x40000C00: "TIM5_CR1",
    0x40001000: "TIM6_CR1",
    0x40001400: "TIM7_CR1",
    0x40002800: "RTC_CRH",
    0x40002C00: "WWDG_CR",
    0x40003000: "IWDG_KR",
    0x40003800: "SPI2_CR1",
    0x40003C00: "SPI3_CR1",
    0x40004400: "USART2_SR",
    0x40004800: "USART3_SR",
    0x40004804: "USART3_DR",
    0x40004808: "USART3_BRR",
    0x4000480C: "USART3_CR1",
    0x40004810: "USART3_CR2",
    0x40004814: "USART3_CR3",
    0x40004C00: "UART4_SR",
    0x40005000: "UART5_SR",
    0x40005400: "I2C1_CR1",
    0x40005800: "I2C2_CR1",
    0x40006C00: "BKP_DR1",
    0x40007000: "PWR_CR",
    0x40007400: "DAC_CR",
    # APB2
    0x40010000: "AFIO_EVCR",
    0x40010400: "EXTI_IMR",
    0x40010800: "GPIOA_CRL",
    0x40010C00: "GPIOB_CRL",
    0x40011000: "GPIOC_CRL",
    0x40011400: "GPIOD_CRL",
    0x40011800: "GPIOE_CRL",
    0x40011C00: "GPIOF_CRL",
    0x40012000: "GPIOG_CRL",
    0x40012400: "ADC1_SR",
    0x40013000: "SPI1_CR1",
    0x40013800: "USART1_SR",
    0x40013804: "USART1_DR",
    0x40013808: "USART1_BRR",
    0x4001380C: "USART1_CR1",
    # AHB
    0x40020000: "DMA1_ISR",
    0x40020400: "DMA2_ISR",
    0x40021000: "RCC_CR",
    0x40021004: "RCC_CFGR",
    0x40021014: "RCC_AHBENR",
    0x40021018: "RCC_APB2ENR",
    0x4002101C: "RCC_APB1ENR",
    0x40022000: "FLASH_ACR",
    0x40022004: "FLASH_KEYR",
    0x40022008: "FLASH_OPTKEYR",
    0x4002200C: "FLASH_SR",
    0x40022010: "FLASH_CR",
    0x40022014: "FLASH_AR",
    0x40022044: "FLASH_KEYR2",
    0x4002204C: "FLASH_SR2",
    0x40022050: "FLASH_CR2",
    0x40022054: "FLASH_AR2",
    0x40023000: "CRC_DR",
    # Cortex-M3 PPB
    0xE000E010: "SYST_CSR",
    0xE000E014: "SYST_RVR",
    0xE000E018: "SYST_CVR",
    0xE000E01C: "SYST_CALIB",
    0xE000E100: "NVIC_ISER0",
    0xE000E104: "NVIC_ISER1",
    0xE000E180: "NVIC_ICER0",
    0xE000E184: "NVIC_ICER1",
    0xE000E400: "NVIC_IPR0",
    0xE000ED00: "SCB_CPUID",
    0xE000ED04: "SCB_ICSR",
    0xE000ED08: "SCB_VTOR",
    0xE000ED0C: "SCB_AIRCR",
    0xE000ED10: "SCB_SCR",
    0xE000ED14: "SCB_CCR",
    0xE000ED18: "SCB_SHPR1",
    0xE000ED1C: "SCB_SHPR2",
    0xE000ED20: "SCB_SHPR3",
    0xE000ED24: "SCB_SHCSR",
}


def force_arm32_thumb_env():
    """Force 32-bit ARM little-endian environment in IDA 9.1."""
    ida_ida.inf_set_app_bitness(32)
    ida_ida.inf_set_be(False)
    print(f"[*] Processor={ida_ida.inf_get_procname()}, bitness={ida_ida.inf_get_app_bitness()}, "
          f"is_64={ida_ida.inf_is_64bit()}, be={ida_ida.inf_is_be()}")


def clear_all_segments():
    """Remove any default raw segments created by the binary loader."""
    for seg_ea in list(idautils.Segments()):
        seg = ida_segment.getseg(seg_ea)
        if seg:
            ida_segment.del_segm(seg.start_ea, ida_segment.SEGMOD_KILL)


def add_segment(start_ea: int, end_ea: int, name: str, sclass: str, perm: int, is_thumb: bool = False):
    """Create a 32-bit segment cleanly."""
    seg = ida_segment.segment_t()
    seg.start_ea = start_ea
    seg.end_ea = end_ea
    seg.bitness = 1  # 32-bit!
    seg.perm = perm
    seg.align = ida_segment.saRelByte
    seg.comb = ida_segment.scPub
    ok = ida_segment.add_segm_ex(seg, name, sclass, ida_segment.ADDSEG_NOSREG | ida_segment.ADDSEG_OR_DIE)
    if not ok:
        raise RuntimeError(f"Failed to create segment {name} @ 0x{start_ea:08X}..0x{end_ea:08X}")
    created = ida_segment.getseg(start_ea)
    ida_segment.set_segm_addressing(created, 1)  # enforce 32-bit addressing
    if is_thumb:
        t_reg = ida_idp.str2reg("T")
        if t_reg != -1:
            ida_segregs.set_default_sreg_value(created, t_reg, 1)
            ida_segregs.split_sreg_range(start_ea, t_reg, 1, ida_segregs.SR_user)
    return created


def set_thumb_at(ea: int):
    t_reg = ida_idp.str2reg("T")
    if t_reg != -1:
        ida_segregs.split_sreg_range(ea & ~1, t_reg, 1, ida_segregs.SR_user)


def name_mmio_registers():
    """Create dword items and names for key STM32F1/Cortex-M3 MMIO registers."""
    for ea, rname in STM32F1_MMIO_NAMES.items():
        if ida_segment.getseg(ea):
            ida_bytes.create_dword(ea, 4, True)
            ida_name.set_name(ea, rname, ida_name.SN_NOCHECK | ida_name.SN_NOWARN)


def safe_make_thumb_func(ea: int, name: str = None, add_entry: bool = False) -> bool:
    """Create Thumb code and function at `ea` (masking bit 0)."""
    target = ea & ~1
    seg = ida_segment.getseg(target)
    if not seg or not ida_bytes.is_loaded(target):
        return False
    set_thumb_at(target)
    if not ida_bytes.is_code(ida_bytes.get_flags(target)):
        ida_ua.create_insn(target)
    if not ida_bytes.is_code(ida_bytes.get_flags(target)):
        return False
    if ida_funcs.get_func(target) is None:
        ida_funcs.add_func(target)
    if name:
        cur = ida_name.get_name(target)
        if not cur or cur.startswith(("sub_", "loc_", "unk_", "dword_")):
            ida_name.set_name(target, name, ida_name.SN_NOCHECK | ida_name.SN_NOWARN)
    if add_entry:
        cur = ida_name.get_name(target)
        entry_name = cur if (cur and not cur.startswith(("sub_", "loc_", "unk_", "dword_"))) else (name or f"entry_{target:08X}")
        ida_entry.add_entry(target, target, entry_name, True)
    return ida_funcs.get_func(target) is not None


def fix_export_target_name(out_dir: str, expected_name: str, summary: dict):
    """
    Work around a variable-shadowing quirk in ida_export_common.py where `target_name`
    gets overwritten by the last referenced symbol name before writing flat .asm / _all.c.
    Renames those files back to `<expected_name>.asm` and `pseudocode/<expected_name>_all.c`
    and updates summary.json without modifying ida_export_common.py.
    """
    out_path = Path(out_dir)
    actual_asm_name = summary.get("flat_asm_file", "")
    expected_asm_name = f"{expected_name}.asm"
    if actual_asm_name and actual_asm_name != expected_asm_name:
        wrong_stem = actual_asm_name[:-4] if actual_asm_name.endswith(".asm") else actual_asm_name
        wrong_asm = out_path / actual_asm_name
        right_asm = out_path / expected_asm_name
        if wrong_asm.exists():
            if right_asm.exists():
                right_asm.unlink()
            wrong_asm.rename(right_asm)
        pseudo_dir = out_path / "pseudocode"
        wrong_c = pseudo_dir / f"{wrong_stem}_all.c"
        right_c = pseudo_dir / f"{expected_name}_all.c"
        if wrong_c.exists():
            text = wrong_c.read_text(encoding="utf-8")
            text = text.replace(
                f"// Hex-Rays Decompiled Pseudocode: {wrong_stem}\n",
                f"// Hex-Rays Decompiled Pseudocode: {expected_name}\n",
                1,
            )
            right_c.write_text(text, encoding="utf-8")
            wrong_c.unlink()
        summary["flat_asm_file"] = expected_asm_name
        summary["flat_asm_size_bytes"] = right_asm.stat().st_size if right_asm.exists() else 0
        (out_path / "summary.json").write_text(json.dumps(summary, indent=2), encoding="utf-8")
        md_file = out_path / "functions.md"
        if md_file.exists():
            md_text = md_file.read_text(encoding="utf-8")
            md_text = md_text.replace(f"# {wrong_stem} ", f"# {expected_name} ", 1)
            md_file.write_text(md_text, encoding="utf-8")
        print(f"[*] Normalized flat export filenames: {actual_asm_name} -> {expected_asm_name}")


def looks_like_text_or_sjis(raw: bytes, off: int) -> bool:
    """Detect ASCII or Shift-JIS Japanese string data around `off` (e.g., 0x82 0xB5 = 'shi')."""
    lo = max(0, off - 4)
    hi = min(len(raw), off + 12)
    window = raw[lo:hi]
    if not window:
        return False
    # Check for Shift-JIS hiragana/katakana pairs (0x81..0x84 followed by 0x40..0xFC)
    sjis_pairs = 0
    i = 0
    while i < len(window) - 1:
        b0, b1 = window[i], window[i + 1]
        if b0 in (0x81, 0x82, 0x83) and 0x40 <= b1 <= 0xFC:
            sjis_pairs += 1
            i += 2
            continue
        i += 1
    if sjis_pairs >= 2:
        return True
    printable = sum(1 for b in window if 0x20 <= b <= 0x7E or b == 0)
    if printable >= len(window) - 1 and sum(1 for b in window if 0x20 <= b <= 0x7E) >= 8:
        return True
    return False


def is_valid_thumb_prologue_at(ea: int, raw: bytes, base_ea: int) -> bool:
    """
    Check if `ea` begins with a real Cortex-M3 Thumb/Thumb-2 function prologue:
      - PUSH {..., LR}    (0xB500..0xB5FF)
      - PUSH.W {..., LR}  (0xE92D followed by regmask with LR bit 14 set, SP bit 13 clear, PC bit 15 clear)
      - STMDB SP!, {...}  (same as PUSH.W)
    And verify the following few instructions decode cleanly without invalid opcodes,
    Shift-JIS/ASCII text, or 0xFFFF/0x0000 runs.
    """
    off = ea - base_ea
    if off < 0 or off + 8 > len(raw):
        return False
    if looks_like_text_or_sjis(raw, off):
        return False
    hw1, hw2 = struct.unpack_from("<HH", raw, off)
    is_push16 = (hw1 & 0xFF00) == 0xB500
    is_push32 = (hw1 == 0xE92D) and ((hw2 & 0xE000) == 0x4000) and ((hw2 & 0x1FFF) != 0)
    if not (is_push16 or is_push32):
        return False
    # Reject obviously bogus padding or repeated patterns
    if hw1 == 0xFFFF or hw2 == 0xFFFF or (hw1 == 0xB500 and hw2 == 0x0000):
        return False
    # Check if next 3 instructions decode validly in Thumb mode without hitting data
    cur = ea
    for step in range(4):
        if cur >= base_ea + len(raw) - 2:
            return False
        w = struct.unpack_from("<H", raw, cur - base_ea)[0]
        if w == 0xFFFF or (w == 0x0000 and step == 0):
            return False
        insn = ida_ua.insn_t()
        set_thumb_at(cur)
        sz = ida_ua.decode_insn(insn, cur)
        if sz <= 0:
            return False
        # Stop early if we legitimately reached a return or branch
        mnem = insn.get_canon_mnem() or ""
        if mnem in ("POP", "BX", "B", "TBB", "TBH") and step >= 1:
            return True
        cur += sz
    return True


def is_valid_thumb_func_target(ea: int, raw: bytes, base_ea: int, code_end: int) -> bool:
    """
    Validate a candidate indirect code pointer target (odd address in Flash).
    Accepts real Thumb prologues or valid short leaf functions (ending in BX LR / POP {PC} / B).
    """
    if ea < base_ea or ea >= code_end or (ea & 1) != 0:
        return False
    if is_valid_thumb_prologue_at(ea, raw, base_ea):
        return True
    # Also allow clean leaf functions / interrupt stubs (e.g., B.N self, BX LR, MOV/LDR + BX LR)
    cur = ea
    for step in range(8):
        if cur >= code_end - 2:
            return False
        w = struct.unpack_from("<H", raw, cur - base_ea)[0]
        if w == 0xFFFF:
            return False
        insn = ida_ua.insn_t()
        set_thumb_at(cur)
        sz = ida_ua.decode_insn(insn, cur)
        if sz <= 0:
            return False
        mnem = insn.get_canon_mnem() or ""
        if mnem in ("BX", "POP", "B", "BL", "BLX", "SVC"):
            return True
        cur += sz
    return False


def parse_vector_table(vtor_ea: int, prefix: str, raw: bytes, base_ea: int, code_end: int):
    """Parse 76-entry Cortex-M3 + STM32F101XL vector table at `vtor_ea`."""
    print(f"[*] Parsing vector table '{prefix}' @ 0x{vtor_ea:08X} (76 entries)")
    ida_name.set_name(vtor_ea, f"{prefix}_VectorTable", ida_name.SN_NOCHECK | ida_name.SN_NOWARN)

    # Entry 0: Initial Stack Pointer
    ida_bytes.create_dword(vtor_ea, 4, True)
    sp_val = struct.unpack_from("<I", raw, vtor_ea - base_ea)[0]
    ida_bytes.set_cmt(vtor_ea, f"{prefix}_Initial_SP = 0x{sp_val:08X}", False)

    # Track handler counts so shared Default_Handler gets a clean name
    handler_counts = {}
    entries = []
    for idx in range(1, len(STM32F101XL_VECTORS)):
        ea = vtor_ea + idx * 4
        val = struct.unpack_from("<I", raw, ea - base_ea)[0]
        entries.append((idx, ea, val))
        if (val & 1) and base_ea <= (val & ~1) < code_end:
            tgt = val & ~1
            handler_counts[tgt] = handler_counts.get(tgt, 0) + 1

    # Most common handler is Default_Handler
    default_tgt = None
    if handler_counts:
        best_tgt, best_cnt = max(handler_counts.items(), key=lambda kv: kv[1])
        if best_cnt >= 5:
            default_tgt = best_tgt

    for idx, ea, val in entries:
        vname = STM32F101XL_VECTORS[idx]
        ida_bytes.create_dword(ea, 4, True)
        ida_bytes.set_cmt(ea, f"{prefix}_{vname}", False)
        if (val & 1) and base_ea <= (val & ~1) < code_end:
            tgt = val & ~1
            ida_offset.op_plain_offset(ea, 0, 0)
            ida_xref.add_dref(ea, tgt, ida_xref.dr_O | ida_xref.XREF_USER)
            if tgt == default_tgt:
                fname = "Default_Handler"
            else:
                fname = f"{prefix}_{vname}"
            safe_make_thumb_func(tgt, fname, add_entry=(idx == 1 or tgt != default_tgt))


def cleanup_orphan_code(start_ea: int, end_ea: int):
    """Turn orphan code instructions into functions or attach to neighboring functions."""
    created = 0
    for head in idautils.Heads(start_ea, end_ea):
        flags = ida_bytes.get_flags(head)
        if not ida_bytes.is_code(flags):
            continue
        if ida_funcs.get_func(head) is not None:
            continue
        # Only start a function at a head that either has xrefs, isn't preceded by code, or starts a prologue
        prev_ea = ida_bytes.prev_head(head, start_ea)
        prev_is_code = (prev_ea != ida_idaapi.BADADDR and ida_bytes.is_code(ida_bytes.get_flags(prev_ea)))
        if not prev_is_code or list(idautils.XrefsTo(head, ida_xref.XREF_NOFLOW)):
            set_thumb_at(head)
            if ida_funcs.add_func(head):
                created += 1
    return created


def analyze_controller_loader():
    """Disassemble & Hex-Rays decompile 02_controller_loader.bin @ 0x20000008..0x20000440."""
    bin_path = ROOT_DIR / "extracted" / "02_controller_loader.bin"
    out_dir = str(ROOT_DIR / "decompiled" / "controller_loader")
    raw = bin_path.read_bytes()
    load_base = 0x20000008
    load_end = load_base + len(raw)  # 0x20000440

    print(f"[*] Setting up controller_loader ({len(raw)} bytes @ 0x{load_base:08X}..0x{load_end:08X})")
    force_arm32_thumb_env()
    clear_all_segments()

    # Memory map
    add_segment(0x08000000, 0x080C0000, "FLASH", "DATA",
                ida_segment.SEGPERM_READ | ida_segment.SEGPERM_WRITE, is_thumb=False)
    add_segment(0x20000000, 0x20000008, "SRAM_LO", "DATA",
                ida_segment.SEGPERM_READ | ida_segment.SEGPERM_WRITE, is_thumb=False)
    add_segment(load_base, load_end, "LOADER", "CODE",
                ida_segment.SEGPERM_READ | ida_segment.SEGPERM_WRITE | ida_segment.SEGPERM_EXEC, is_thumb=True)
    add_segment(load_end, 0x20014000, "SRAM_HI", "DATA",
                ida_segment.SEGPERM_READ | ida_segment.SEGPERM_WRITE, is_thumb=False)
    add_segment(0x40000000, 0x40030000, "PERIPH", "DATA",
                ida_segment.SEGPERM_READ | ida_segment.SEGPERM_WRITE, is_thumb=False)
    add_segment(0xE000E000, 0xE000F000, "PPB_SCB", "DATA",
                ida_segment.SEGPERM_READ | ida_segment.SEGPERM_WRITE, is_thumb=False)

    # Load binary bytes into LOADER segment
    ida_bytes.put_bytes(load_base, raw)
    name_mmio_registers()

    # First word at 0x20000008 is the Thumb entry pointer (0x2000023B -> 0x2000023A)
    ida_bytes.create_dword(load_base, 4, True)
    entry_ptr = struct.unpack_from("<I", raw, 0)[0]
    entry_ea = entry_ptr & ~1
    ida_name.set_name(load_base, "Loader_EntryPtr", ida_name.SN_NOCHECK | ida_name.SN_NOWARN)
    ida_offset.op_plain_offset(load_base, 0, 0)
    ida_xref.add_dref(load_base, entry_ea, ida_xref.dr_O | ida_xref.XREF_USER)
    print(f"[*] Loader entry pointer [0x{load_base:08X}] = 0x{entry_ptr:08X} -> 0x{entry_ea:08X}")

    # Enable auto-analysis and create entry function
    ida_auto.enable_auto(True)
    safe_make_thumb_func(entry_ea, "Loader_Main", add_entry=True)
    ida_auto.auto_wait()

    # Scan for any unreached Thumb functions inside the loader (0x2000000C..0x20000440)
    for round_idx in range(4):
        new_funcs = 0
        for ea in range(load_base + 4, load_end - 2, 2):
            flags = ida_bytes.get_flags(ea)
            if ida_bytes.is_code(flags) or ida_bytes.is_data(flags):
                continue
            if is_valid_thumb_prologue_at(ea, raw, load_base):
                if safe_make_thumb_func(ea):
                    new_funcs += 1
        # Also catch leaf functions right after BX LR / POP {PC} / alignment padding
        ida_auto.auto_wait()
        orphans = cleanup_orphan_code(load_base + 4, load_end)
        ida_auto.auto_wait()
        print(f"[*] Loader discovery round {round_idx + 1}: new_funcs={new_funcs}, orphans_fixed={orphans}")
        if new_funcs == 0 and orphans == 0:
            break

    # Final pass: check any remaining unexplored regions in loader that aren't literal pools
    for ea in range(load_base + 4, load_end - 2, 2):
        flags = ida_bytes.get_flags(ea)
        if not ida_bytes.is_unknown(flags):
            continue
        # If there is a literal pool dword (4-byte aligned, referenced or value in 0x08/0x20/0x40/0xE0/FLASH_KEY)
        # leave data as data; otherwise check if it's a tiny leaf function (e.g., 0x200002D4..0x200002F0)
        off = ea - load_base
        w = struct.unpack_from("<H", raw, off)[0]
        if w == 0x0000:
            continue
        # Check if any data xref points here
        if list(idautils.XrefsTo(ea, 0)):
            continue
        if is_valid_thumb_func_target(ea, raw, load_base, load_end):
            # Ensure we are not inside a literal pool (check if 4 bytes look like peripheral/flash addr)
            if (ea & 3) == 0 and off + 4 <= len(raw):
                dw = struct.unpack_from("<I", raw, off)[0]
                if (dw >> 24) in (0x08, 0x20, 0x40, 0xE0) or dw in (0x45670123, 0xCDEF89AB, 0x05FA0004):
                    ida_bytes.create_dword(ea, 4, True)
                    continue
            if safe_make_thumb_func(ea):
                ida_auto.auto_wait()

    cleanup_orphan_code(load_base + 4, load_end)
    ida_auto.auto_wait()

    target_meta = {
        "name": "controller_loader",
        "role": "CONTROLLER CPU RAM Flash Loader",
        "target_id": "ICOM3393F",
        "mcu": "STMicroelectronics STM32F101VF",
        "arch": "ARM Cortex-M3 (Thumb-2, Little-Endian)",
        "source_bin": str(bin_path),
        "load_base": f"0x{load_base:08X}",
        "entry_point": f"0x{entry_ea:08X}",
    }
    summary = export_full_database(out_dir, target_meta, try_decompile=True)
    fix_export_target_name(out_dir, "controller_loader", summary)


def analyze_controller_cpu():
    """Disassemble & Hex-Rays decompile 05_controller_fw.bin @ 0x08000000..0x080BF820."""
    bin_path = ROOT_DIR / "extracted" / "05_controller_fw.bin"
    out_dir = str(ROOT_DIR / "decompiled" / "controller_cpu")
    raw = bin_path.read_bytes()
    load_base = 0x08000000
    load_end = load_base + len(raw)  # 0x080BF820
    # Active firmware ends at 0x080671B0 (0x080671B0..0x080BF7F3 is 100% erased 0xFF flash!)
    active_code_end = 0x080671B0

    print(f"[*] Setting up controller_cpu ({len(raw)} bytes @ 0x{load_base:08X}..0x{load_end:08X})")
    force_arm32_thumb_env()
    clear_all_segments()

    # Memory map
    add_segment(load_base, load_end, "FLASH", "CODE",
                ida_segment.SEGPERM_READ | ida_segment.SEGPERM_EXEC, is_thumb=True)
    add_segment(0x20000000, 0x20014000, "SRAM", "DATA",
                ida_segment.SEGPERM_READ | ida_segment.SEGPERM_WRITE, is_thumb=False)
    add_segment(0x40000000, 0x40030000, "PERIPH", "DATA",
                ida_segment.SEGPERM_READ | ida_segment.SEGPERM_WRITE, is_thumb=False)
    add_segment(0xE000E000, 0xE000F000, "PPB_SCB", "DATA",
                ida_segment.SEGPERM_READ | ida_segment.SEGPERM_WRITE, is_thumb=False)

    # Load firmware bytes into FLASH segment
    ida_bytes.put_bytes(load_base, raw)
    name_mmio_registers()

    # Enable auto-analysis
    ida_auto.enable_auto(True)

    # 1. Parse Bootloader Vector Table @ 0x08000000 and Application Vector Table @ 0x08004000
    parse_vector_table(0x08000000, "Boot", raw, load_base, active_code_end)
    parse_vector_table(0x08004000, "App", raw, load_base, active_code_end)

    # 2. Metadata / Trailer Pointers at 0x080BF7F4..0x080BF7FF
    meta_ptrs = [
        (0x080BF7F4, "FwTrailer_SubVerPtr", "FwSubVersionString", False),
        (0x080BF7F8, "FwTrailer_VersionPtr", "FwVersionString", False),
        (0x080BF7FC, "FwTrailer_EntryPtr", "FwTrailer_Entry", True),
    ]
    for ptr_ea, ptr_name, tgt_name, is_code in meta_ptrs:
        ida_bytes.create_dword(ptr_ea, 4, True)
        ida_name.set_name(ptr_ea, ptr_name, ida_name.SN_NOCHECK | ida_name.SN_NOWARN)
        val = struct.unpack_from("<I", raw, ptr_ea - load_base)[0]
        if load_base <= (val & ~1) < load_end:
            ida_offset.op_plain_offset(ptr_ea, 0, 0)
            tgt = val & ~1
            ida_xref.add_dref(ptr_ea, tgt, ida_xref.dr_O | ida_xref.XREF_USER)
            if is_code and (val & 1):
                safe_make_thumb_func(tgt, tgt_name, add_entry=True)
            else:
                ida_bytes.create_strlit(tgt, 0, ida_nalt.STRTYPE_C)
                ida_name.set_name(tgt, tgt_name, ida_name.SN_NOCHECK | ida_name.SN_NOWARN)

    # Also seed code right after App Vector Table (0x08004130 starts with PUSH.W {R4-R11, LR})
    if is_valid_thumb_prologue_at(0x08004130, raw, load_base):
        safe_make_thumb_func(0x08004130, "App_StartCode_08004130", add_entry=False)

    ida_auto.auto_wait()
    print(f"[*] After initial vector/entry auto_wait: {len(list(idautils.Functions()))} functions")

    # 3. Pointer-table & callback discovery:
    # Scan all 4-byte aligned words in active flash (0x08000000..0x080671B0) for odd addresses
    # pointing into valid Thumb code regions (excluding the font/bitmap block 0x08006000..0x0802E000!).
    # Note: Based on binary structure analysis, 0x08006000..0x0802DF00 is pure LCD font/bitmap pixel data.
    # Let's verify dynamically by checking if any code was reached inside 0x08006000..0x0802DF00;
    # genuine code lives in:
    #   Bootloader: 0x08001000..0x08002520
    #   App code 1: 0x08004130..0x08006000
    #   App code 2: 0x0802E000..0x08046000
    #   App code 3: 0x08056000..0x08067170
    # Pointer tables can live ANYWHERE in 0x08000000..0x080671B0 (especially 0x08046000..0x08064000!).
    # Exact code regions verified by binary section/density analysis (excluding LCD font/bitmap
    # block 0x08005800..0x0802DF00, UI tables 0x08045400..0x08057900, and Shift-JIS string/pointer
    # pools between modules):
    code_candidate_ranges = [
        (0x08001000, 0x08002520),  # Bootloader
        (0x08004130, 0x08005800),  # App code block 1
        (0x0802DF00, 0x08045400),  # App code block 2 (main engine)
        (0x08057900, 0x0805A600),  # App code block 3
        (0x0805C400, 0x0805E600),  # App code block 4
        (0x0805F800, 0x08061000),  # App code block 5
        (0x08064180, 0x08065400),  # App code block 6
        (0x08065A00, 0x08066000),  # App code block 7
        (0x08066980, 0x08067170),  # App code block 8 (startup/RTOS/ISRs)
    ]

    def in_code_region(addr: int) -> bool:
        for lo, hi in code_candidate_ranges:
            if lo <= addr < hi:
                return True
        return False

    ptr_funcs_added = 0
    for off in range(0, active_code_end - load_base, 4):
        ea = load_base + off
        # Don't turn instructions into dwords!
        if ida_bytes.is_code(ida_bytes.get_flags(ea)):
            continue
        val = struct.unpack_from("<I", raw, off)[0]
        if (val & 1) == 0:
            continue
        tgt = val & ~1
        if not in_code_region(tgt):
            continue
        # Verify target looks like a valid Thumb function (prologue or existing function or clean leaf)
        existing_func = ida_funcs.get_func(tgt)
        if existing_func is not None and existing_func.start_ea == tgt:
            # Valid function pointer! Ensure dword + offset xref!
            if not ida_bytes.is_code(ida_bytes.get_flags(ea)):
                ida_bytes.create_dword(ea, 4, True)
                ida_offset.op_plain_offset(ea, 0, 0)
                ida_xref.add_dref(ea, tgt, ida_xref.dr_O | ida_xref.XREF_USER)
            continue
        if is_valid_thumb_prologue_at(tgt, raw, load_base):
            # Confirm ea isn't inside a font/bitmap region (0x08006000..0x0802DF00)
            if 0x08006000 <= ea < 0x0802DF00:
                continue
            ida_bytes.create_dword(ea, 4, True)
            ida_offset.op_plain_offset(ea, 0, 0)
            ida_xref.add_dref(ea, tgt, ida_xref.dr_O | ida_xref.XREF_USER)
            if safe_make_thumb_func(tgt):
                ptr_funcs_added += 1

    ida_auto.auto_wait()
    print(f"[*] After pointer-table discovery (+{ptr_funcs_added} seeded): "
          f"{len(list(idautils.Functions()))} functions")

    # 4. Iterative Thumb prologue scan inside genuine code regions + orphan cleanup
    for round_idx in range(6):
        new_funcs = 0
        for lo, hi in code_candidate_ranges:
            ea = lo
            while ea < hi - 4:
                flags = ida_bytes.get_flags(ea)
                if ida_bytes.is_code(flags):
                    sz = ida_bytes.get_item_size(ea)
                    ea += sz if sz > 0 else 2
                    continue
                if ida_bytes.is_data(flags):
                    # Skip known data items (literal pools, strings, pointer tables)
                    sz = ida_bytes.get_item_size(ea)
                    ea += sz if sz > 0 else 2
                    continue
                if (ea & 1) == 0 and is_valid_thumb_prologue_at(ea, raw, load_base):
                    # Extra guard: don't create inside dense pointer tables (e.g., 0x0805E000..0x08060000)
                    # Check that we aren't surrounded by 0x080xxxxx pointers
                    off = ea - load_base
                    near_ptrs = 0
                    for d in (-8, -4, 4, 8):
                        if 0 <= off + d <= len(raw) - 4:
                            w = struct.unpack_from("<I", raw, off + d)[0]
                            if load_base <= w < active_code_end:
                                near_ptrs += 1
                    if near_ptrs >= 3:
                        ea += 2
                        continue
                    if safe_make_thumb_func(ea):
                        new_funcs += 1
                ea += 2

        ida_auto.auto_wait()

        # Second-pass pointer-table check for newly discovered functions (adds data xrefs to callbacks!)
        new_ptr_funcs = 0
        for off in range(0, active_code_end - load_base, 4):
            ea = load_base + off
            if 0x08006000 <= ea < 0x0802DF00:
                continue
            if ida_bytes.is_code(ida_bytes.get_flags(ea)):
                continue
            val = struct.unpack_from("<I", raw, off)[0]
            if (val & 1) == 0:
                continue
            tgt = val & ~1
            if not in_code_region(tgt):
                continue
            if ida_bytes.is_unknown(ida_bytes.get_flags(tgt)) and is_valid_thumb_func_target(tgt, raw, load_base, active_code_end):
                # Require this pointer to sit in a table alongside at least one other valid flash/SRAM pointer
                neighbor_ok = False
                for d in (-16, -12, -8, -4, 4, 8, 12, 16):
                    if 0 <= off + d <= len(raw) - 4:
                        nw = struct.unpack_from("<I", raw, off + d)[0]
                        if (load_base <= nw < active_code_end) or (0x20000000 <= nw < 0x20014000):
                            neighbor_ok = True
                            break
                if neighbor_ok:
                    ida_bytes.create_dword(ea, 4, True)
                    ida_offset.op_plain_offset(ea, 0, 0)
                    ida_xref.add_dref(ea, tgt, ida_xref.dr_O | ida_xref.XREF_USER)
                    if safe_make_thumb_func(tgt):
                        new_ptr_funcs += 1

        ida_auto.auto_wait()
        orphans = cleanup_orphan_code(load_base, active_code_end)
        ida_auto.auto_wait()
        print(f"[*] Discovery round {round_idx + 1}: prologues={new_funcs}, "
              f"ptr_targets={new_ptr_funcs}, orphans_fixed={orphans}, "
              f"total_funcs={len(list(idautils.Functions()))}")
        if new_funcs == 0 and new_ptr_funcs == 0 and orphans == 0:
            break

    # Final orphan cleanup pass across entire FLASH
    cleanup_orphan_code(load_base, load_end)
    ida_auto.auto_wait()

    target_meta = {
        "name": "controller_cpu",
        "role": "CONTROLLER / FRONT CPU Firmware (Bootloader + App)",
        "target_id": "ICOM3393F",
        "mcu": "STMicroelectronics STM32F101VF",
        "arch": "ARM Cortex-M3 (Thumb-2, Little-Endian)",
        "version": "1.10-000",
        "source_bin": str(bin_path),
        "load_base": f"0x{load_base:08X}",
        "boot_vtor": "0x08000000",
        "app_vtor": "0x08004000",
    }
    summary = export_full_database(out_dir, target_meta, try_decompile=True)
    fix_export_target_name(out_dir, "controller_cpu", summary)


def main():
    target = os.environ.get("IDA_TARGET", "").strip()
    if not target and len(idc.ARGV) >= 2:
        target = idc.ARGV[1].strip()
    print(f"[*] ida_disasm_controller.py starting for target={target!r}")
    if target == "controller_loader":
        analyze_controller_loader()
    elif target == "controller_cpu":
        analyze_controller_cpu()
    else:
        raise ValueError(f"Unknown target {target!r}; expected 'controller_loader' or 'controller_cpu'")
    print(f"[*] ida_disasm_controller.py finished for target={target!r}")


if __name__ == "__main__":
    try:
        main()
    except Exception as exc:
        import traceback
        traceback.print_exc()
        print(f"[FATAL] {exc}")
        idc.qexit(1)
    idc.qexit(0)
