#!/usr/bin/env python3
"""Reproducibly extract IC-7100 band plan, region profile, and synthesizer/TX-limit tables
directly from the raw Big-Endian firmware binaries:
  - extracted/04_main_fw.bin (Main CPU, Renesas RX610, load base 0xFFF00000)
  - extracted/06_sub_fw.bin  (Sub CPU, Renesas H8S/20102, load base 0x00000000)

Outputs structured JSON to Rev Eng/guides/band_region_tables.json.
Strictly read-only on extracted/ binaries; never modifies Firm/ or existing docs.
"""

from __future__ import annotations

import argparse
import hashlib
import json
import struct
from pathlib import Path
from typing import Any

ROOT = Path(__file__).resolve().parents[1]
MAIN_BIN_PATH = ROOT / "extracted" / "04_main_fw.bin"
SUB_BIN_PATH = ROOT / "extracted" / "06_sub_fw.bin"
DEFAULT_OUT = ROOT / "Rev Eng" / "guides" / "band_region_tables.json"

MAIN_BASE = 0xFFF00000
SUB_BASE = 0x00000000

MODES = ["LSB", "USB", "CW", "CW-R", "RTTY", "RTTY-R", "AM", "FM", "DV", "WFM"]
MODE_GROUPS = ["SSB", "CW", "RTTY", "AM", "FM", "DV", "WFM"]
BAND_STACK_NAMES = [
    "1.9M", "3.5M", "7M", "10M", "14M", "18M",
    "21M", "24M", "28M", "50M", "144M", "430M", "GENE",
]
REGION_MARKETS = {
    0: "Japan (confirmed via region==0 tests & Japanese UI)",
    1: "USA (confirmed via region==1 tests, WX channels & imperial defaults)",
    2: "Europe (EU general; 70.0-70.5 MHz, 7.6 MHz UHF shift)",
    3: "UK (inferred; 1.6 MHz UHF shift, 68-74.8 MHz raw table)",
    4: "Italy (inferred; 1.83-1.85, 50-51, 430-434 & 435-438 MHz)",
    5: "Spain (inferred; 1.83-1.85, 70.15-70.20 MHz, 145.5/433.5 call)",
    6: "Taiwan (inferred; 1.8-1.9, 3.5-3.5125, 50-50.0125, 430-432 MHz, GENE hidden)",
    7: "Korea (inferred; 1.8-1.825, 3.5-3.55/3.79-3.8 MHz, GENE hidden)",
    8: "Australia / Region-8 (inferred; 3.5-3.9, 144-148, 430-440 MHz)",
    9: "France (inferred; 1.81-1.85, 50.2-51.2 MHz, 1.6 MHz UHF shift)",
    10: "Export / USA-variant (identical RX/TX/call/offset tables to Region 1, but region_is_usa() is false)",
}


class RomReader:
    def __init__(self, data: bytes, base: int) -> None:
        self.data = data
        self.base = base

    def u8(self, ea: int) -> int:
        return self.data[ea - self.base]

    def u16(self, ea: int) -> int:
        return struct.unpack_from(">H", self.data, ea - self.base)[0]

    def u32(self, ea: int) -> int:
        return struct.unpack_from(">I", self.data, ea - self.base)[0]

    def raw(self, ea: int, n: int) -> bytes:
        off = ea - self.base
        return self.data[off : off + n]


def read_freq_pairs_terminated(rom: RomReader, ptr: int) -> list[dict[str, Any]]:
    out = []
    ea = ptr
    while True:
        lo = rom.u32(ea)
        if (lo >> 24) == 0xFF:
            break
        hi = rom.u32(ea + 4)
        out.append({
            "low_hz": lo,
            "high_hz": hi,
            "low_mhz": round(lo / 1_000_000, 6),
            "high_mhz": round(hi / 1_000_000, 6),
        })
        ea += 8
    return out


def read_freq_pairs_count(rom: RomReader, ptr: int, count: int) -> list[dict[str, Any]]:
    out = []
    for i in range(count):
        lo = rom.u32(ptr + i * 8)
        hi = rom.u32(ptr + i * 8 + 4)
        out.append({
            "low_hz": lo,
            "high_hz": hi,
            "low_mhz": round(lo / 1_000_000, 6),
            "high_mhz": round(hi / 1_000_000, 6),
        })
    return out


def _widen_pair(lo: int, hi: int, windows: list[tuple[int, int]]) -> tuple[int, int]:
    for w_lo, w_hi in windows:
        if w_lo < lo < w_hi:
            lo = w_lo
        if w_lo < hi < w_hi:
            hi = w_hi
    return lo, hi


def _merge_pairs(pairs: list[tuple[int, int]]) -> list[tuple[int, int]]:
    out: list[tuple[int, int]] = []
    for lo, hi in pairs:
        if not out:
            out.append((lo, hi))
        else:
            prev_lo, prev_hi = out[-1]
            if prev_hi + 1 != lo and prev_hi < lo:
                out.append((lo, hi))
            elif hi > prev_hi:
                out[-1] = (prev_lo, hi)
    return out


def expand_rx_plan(
    raw_rx: list[tuple[int, int]],
    *,
    allow_50m: bool,
    allow_60m: bool,
    rx_restricted: bool,
    uhf_rx_restricted: bool,
    allow_40m: int,
    rx_wide_windows: list[tuple[int, int]],
    ext_40m_windows: list[tuple[int, int]],
) -> list[tuple[int, int]]:
    """Exact Python mirror of rx_band_plan_expand (0xFFF29644)."""
    kept: list[tuple[int, int]] = []
    for lo, hi in raw_rx:
        if (not allow_50m) and (0x01C9C380 <= lo <= 0x04755B7F):
            continue
        if (not allow_60m) and (lo == 0x00502F58):
            continue
        if lo == 0x040D9900:
            continue
        if not rx_restricted:
            lo, hi = _widen_pair(lo, hi, rx_wide_windows)
        if not uhf_rx_restricted:
            lo, hi = _widen_pair(lo, hi, [(0x17D78400, 0x1C03A180)])
        if allow_40m in (1, 2):
            lo, hi = _widen_pair(lo, hi, [ext_40m_windows[allow_40m - 1]])
        kept.append((lo, hi))
    return _merge_pairs(kept)


def expand_tx_plan(
    raw_tx: list[tuple[int, int]],
    *,
    allow_50m: bool,
    allow_60m: bool,
    tx_opt: int,
    allow_40m: int,
    tx_opt_tables: dict[int, list[tuple[int, int]]],
    tx_vhf_windows: list[tuple[int, int]],
    tx_uhf_windows: list[tuple[int, int]],
    ext_40m_windows: list[tuple[int, int]],
) -> list[tuple[int, int]]:
    """Exact Python mirror of tx_band_plan_expand (0xFFF2975F)."""
    kept: list[tuple[int, int]] = []
    for lo, hi in raw_tx:
        if (not allow_50m) and (0x01C9C380 <= lo <= 0x04755B7F):
            continue
        if (not allow_60m) and (lo == 0x00502F58):
            continue
        if (tx_opt != 1) and (lo == 0x040D9900):
            continue
        if tx_opt < 3:
            lo, hi = _widen_pair(lo, hi, tx_opt_tables[tx_opt])
            lo, hi = _widen_pair(lo, hi, [tx_vhf_windows[tx_opt]])
            lo, hi = _widen_pair(lo, hi, [tx_uhf_windows[1 if tx_opt == 2 else 0]])
        if allow_40m in (1, 2):
            lo, hi = _widen_pair(lo, hi, [ext_40m_windows[allow_40m - 1]])
        kept.append((lo, hi))
    return _merge_pairs(kept)


def clip_tx_to_rx(
    tx_pairs: list[tuple[int, int]],
    rx_pairs: list[tuple[int, int]],
) -> list[tuple[int, int]]:
    """Exact interval intersection mirror of tx_band_plan_clip_to_rx (0xFFF29901)."""
    out: list[tuple[int, int]] = []
    for t_lo, t_hi in tx_pairs:
        for r_lo, r_hi in rx_pairs:
            lo = max(t_lo, r_lo)
            hi = min(t_hi, r_hi)
            if lo <= hi:
                out.append((lo, hi))
    return out


def fmt_pairs(pairs: list[tuple[int, int]]) -> list[dict[str, Any]]:
    return [
        {
            "low_hz": lo,
            "high_hz": hi,
            "low_mhz": round(lo / 1_000_000, 6),
            "high_mhz": round(hi / 1_000_000, 6),
        }
        for lo, hi in pairs
    ]


def decode_operating_record_summary(rom: RomReader, ea: int) -> dict[str, Any]:
    freq = rom.u32(ea)
    fm = rom.u8(ea + 4)
    filt = (fm >> 4) + 1
    mode_code = fm & 0x0F
    flags = rom.u8(ea + 5)
    return {
        "freq_hz": freq,
        "freq_mhz": round(freq / 1_000_000, 6),
        "mode_code": mode_code,
        "mode": MODES[mode_code] if mode_code < len(MODES) else f"0x{mode_code:X}",
        "filter": filt,
        "data_mode": bool(flags & 0x80),
    }


def extract_all() -> dict[str, Any]:
    main_bytes = MAIN_BIN_PATH.read_bytes()
    sub_bytes = SUB_BIN_PATH.read_bytes()
    m = RomReader(main_bytes, MAIN_BASE)
    s = RomReader(sub_bytes, SUB_BASE)

    # 1. Region code map (0xFFF9C0C8, 32 bytes)
    reg_code_map = list(m.raw(0xFFF9C0C8, 32))

    # 2. Widening tables (0xFFF8513C..0xFFF851D3)
    rx_wide = read_freq_pairs_count(m, 0xFFF8513C, 3)
    ext_40m = read_freq_pairs_count(m, 0xFFF8515C, 2)
    tx_opt0_base = read_freq_pairs_count(m, 0xFFF8516C, 2)
    tx_opt1_base = read_freq_pairs_count(m, 0xFFF8517C, 3)
    tx_opt2_base = read_freq_pairs_count(m, 0xFFF85194, 3)
    tx_vhf = read_freq_pairs_count(m, 0xFFF851AC, 3)
    tx_uhf = read_freq_pairs_count(m, 0xFFF851C4, 2)

    rx_wide_t = [(p["low_hz"], p["high_hz"]) for p in rx_wide]
    ext_40m_t = [(p["low_hz"], p["high_hz"]) for p in ext_40m]
    tx_opt_base_t = {
        0: [(p["low_hz"], p["high_hz"]) for p in tx_opt0_base],
        1: [(p["low_hz"], p["high_hz"]) for p in tx_opt1_base],
        2: [(p["low_hz"], p["high_hz"]) for p in tx_opt2_base],
    }
    tx_vhf_t = [(p["low_hz"], p["high_hz"]) for p in tx_vhf]
    tx_uhf_t = [(p["low_hz"], p["high_hz"]) for p in tx_uhf]

    # 3. Tuning step tables
    step_table_hz = [
        {
            "index": i,
            "step_hz": m.u32(0xFFF7DE14 + i * 8),
            "round_hz": m.u32(0xFFF7DE14 + i * 8 + 4),
        }
        for i in range(25)
    ]
    dial_rows = []
    for i in range(14):
        div, s_idx, ts1_idx, ts2_idx = m.raw(0xFFF9841C + i * 4, 4)
        dial_rows.append({
            "row": i,
            "programmed_index": i - 2 if 2 <= i <= 12 else None,
            "divisor": div,
            "slow_step_hz": step_table_hz[s_idx]["step_hz"],
            "auto_ts1_hz": step_table_hz[ts1_idx]["step_hz"],
            "auto_ts2_hz": step_table_hz[ts2_idx]["step_hz"],
        })

    default_steps_base = list(m.raw(0xFFF98454, 7))
    default_steps_fm_profile = list(m.raw(0xFFF9845B, 4))
    region_step_profiles = list(m.raw(0xFFF9C260, 11))

    def resolve_step_hz(prog_idx: int) -> int:
        return dial_rows[prog_idx + 2]["slow_step_hz"]

    # 4. Band stack base (0xFFF976D0, 13 bands x 3 slots x 36 bytes) and overrides (0xFFF7D378, 6 slots)
    band_offset_types = list(m.raw(0xFFF98084, 13))
    band_stack_base = []
    for b in range(13):
        slots = [decode_operating_record_summary(m, 0xFFF976D0 + (b * 3 + k) * 0x24) for k in range(3)]
        band_stack_base.append({
            "band_index": b,
            "band_name": BAND_STACK_NAMES[b],
            "offset_type": band_offset_types[b],
            "slots": slots,
        })

    override_descs = []
    max_variants = [0] * 6
    for r in range(11):
        for s_idx in range(6):
            v = m.u8(0xFFF9C214 + r * 7 + s_idx)
            if v > max_variants[s_idx]:
                max_variants[s_idx] = v

    for s_idx in range(6):
        ea = 0xFFF7D378 + s_idx * 8
        band_id = m.u8(ea)
        ptr = m.u32(ea + 4)
        variants = {}
        for v in range(1, max_variants[s_idx] + 1):
            v_ea = ptr + (v - 1) * 0x6C
            variants[str(v)] = [
                decode_operating_record_summary(m, v_ea + k * 0x24) for k in range(3)
            ]
        override_descs.append({
            "slot": s_idx,
            "band_index": band_id,
            "band_name": BAND_STACK_NAMES[band_id],
            "rom_addr": f"0x{ptr:08X}",
            "variants": variants,
        })

    # 5. All 11 Region profiles
    regions = []
    for r in range(11):
        rx_ptr = m.u32(0xFFF850E4 + r * 4)
        tx_ptr = m.u32(0xFFF85110 + r * 4)
        raw_rx = read_freq_pairs_terminated(m, rx_ptr)
        raw_tx = read_freq_pairs_terminated(m, tx_ptr)
        raw_rx_t = [(p["low_hz"], p["high_hz"]) for p in raw_rx]
        raw_tx_t = [(p["low_hz"], p["high_hz"]) for p in raw_tx]

        # Standard region-table-only effective plans (50MHz=on, tx_opt=3)
        eff_rx_restricted = expand_rx_plan(
            raw_rx_t, allow_50m=True, allow_60m=False, rx_restricted=True,
            uhf_rx_restricted=True, allow_40m=0,
            rx_wide_windows=rx_wide_t, ext_40m_windows=ext_40m_t,
        )
        eff_tx_no60_no40ext = clip_tx_to_rx(
            expand_tx_plan(
                raw_tx_t, allow_50m=True, allow_60m=False, tx_opt=3, allow_40m=0,
                tx_opt_tables=tx_opt_base_t, tx_vhf_windows=tx_vhf_t,
                tx_uhf_windows=tx_uhf_t, ext_40m_windows=ext_40m_t,
            ),
            eff_rx_restricted,
        )
        eff_tx_with60_40ext = clip_tx_to_rx(
            expand_tx_plan(
                raw_tx_t, allow_50m=True, allow_60m=True, tx_opt=3, allow_40m=1,
                tx_opt_tables=tx_opt_base_t, tx_vhf_windows=tx_vhf_t,
                tx_uhf_windows=tx_uhf_t, ext_40m_windows=ext_40m_t,
            ),
            expand_rx_plan(
                raw_rx_t, allow_50m=True, allow_60m=True, rx_restricted=False,
                uhf_rx_restricted=False, allow_40m=1,
                rx_wide_windows=rx_wide_t, ext_40m_windows=ext_40m_t,
            ),
        )

        # 0xFFF9C213..0xFFF9C219 (7 bytes)
        rec7 = list(m.raw(0xFFF9C213 + r * 7, 7))
        forbid_gene_when_rx_restricted = bool(rec7[0])
        bs_variants = rec7[1:]

        # Resolve regional overrides on band stack
        bs_overrides = {}
        for s_idx, v in enumerate(bs_variants):
            if v != 0:
                desc = override_descs[s_idx]
                bs_overrides[desc["band_name"]] = {
                    "variant_index": v,
                    "slots": desc["variants"][str(v)],
                }

        # Tuning step profile
        prof = region_step_profiles[r]
        group_steps = {}
        for g_idx, g_name in enumerate(MODE_GROUPS):
            if g_idx == 4:
                p_idx = default_steps_fm_profile[prof]
            elif g_idx == 5:
                p_idx = 5 if prof == 3 else default_steps_fm_profile[prof]
            else:
                p_idx = default_steps_base[g_idx]
            group_steps[g_name] = {
                "programmed_index": p_idx,
                "step_hz": resolve_step_hz(p_idx),
            }

        # Default offsets
        off_hf = m.u32(0xFFF85544 + (r * 3 + 0) * 4)
        off_vhf = m.u32(0xFFF85544 + (r * 3 + 1) * 4)
        off_uhf = m.u32(0xFFF85544 + (r * 3 + 2) * 4)
        off_1200 = m.u32(0xFFF855C8 + r * 4)

        # Default scan edges (0..5: 1A..3B) and call channels (6..9: 144-C1/C2, 430-C1/C2)
        edge_labels = ["1A", "1B", "2A", "2B", "3A", "3B"]
        call_labels = ["144-C1", "144-C2", "430-C1", "430-C2"]
        scan_edges = {}
        call_channels = {}
        for k in range(10):
            ea = 0xFFF851D4 + r * 0x50 + k * 8
            freq = m.u32(ea)
            fm = m.u8(ea + 4)
            entry = {
                "freq_hz": freq,
                "freq_mhz": round(freq / 1_000_000, 6),
                "mode": MODES[fm & 0x0F],
                "filter": (fm >> 4) + 1,
            }
            if k < 6:
                scan_edges[edge_labels[k]] = entry
            else:
                call_channels[call_labels[k - 6]] = entry

        # CSV defaults (0xFFF9C955)
        csv_sep_code = m.u8(0xFFF9C955 + r * 2)
        csv_date_code = m.u8(0xFFF9C956 + r * 2)
        csv_sep_map = {0: ", / .", 1: "; / .", 2: "; / ,"}
        csv_date_map = {0: "YYYY/MM/DD", 1: "MM/DD/YYYY", 2: "DD/MM/YYYY"}

        regions.append({
            "region_index": r,
            "market": REGION_MARKETS[r],
            "rx_table_rom_addr": f"0x{rx_ptr:08X}",
            "tx_table_rom_addr": f"0x{tx_ptr:08X}",
            "raw_rx_segments": raw_rx,
            "raw_tx_segments": raw_tx,
            "effective_rx_restricted_50m_on_60m_off": fmt_pairs(eff_rx_restricted),
            "effective_tx_opt3_50m_on_60m_off_40m_base": fmt_pairs(eff_tx_no60_no40ext),
            "effective_tx_opt3_50m_on_60m_on_40m_ext_rx_wide": fmt_pairs(eff_tx_with60_40ext),
            "forbid_general_band_if_rx_restricted": forbid_gene_when_rx_restricted,
            "has_70mhz_with_tx_opt3_and_50m_on": r in (2, 4, 5),
            "weather_band_available": r == 1,
            "japan_defaults": r == 0,
            "usa_imperial_units_default": r == 1,
            "band_stack_variant_bytes": bs_variants,
            "band_stack_overrides": bs_overrides,
            "tuning_step_profile": prof,
            "default_tuning_steps": group_steps,
            "default_duplex_offsets_hz": {
                "hf_50m": off_hf,
                "vhf_144m": off_vhf,
                "uhf_430m": off_uhf,
                "dstar_1200m_type3": off_1200,
            },
            "default_scan_edges": scan_edges,
            "default_call_channels": call_channels,
            "csv_defaults": {
                "separator_decimal_code": csv_sep_code,
                "separator_decimal": csv_sep_map.get(csv_sep_code, str(csv_sep_code)),
                "date_format_code": csv_date_code,
                "date_format": csv_date_map.get(csv_date_code, str(csv_date_code)),
            },
        })

    # 6. Auto Repeater tables (0xFFF974A3 and 0xFFF9750F)
    dup_names = {0: "OFF", 1: "DUP-", 2: "DUP+"}
    auto_rpt_tables = {}
    for label, base_ea in [
        ("usa_3choice_0xFFF974A3", 0xFFF974A3),
        ("japan_2choice_0xFFF9750F", 0xFFF9750F),
    ]:
        groups = []
        for g in range(4):
            segs = []
            for k in range(3):
                ea = base_ea + g * 27 + k * 9
                dup = m.u8(ea)
                lo = m.u32(ea + 1)
                hi = m.u32(ea + 5)
                if dup != 0 or lo != 0 or hi != 0:
                    segs.append({
                        "duplex": dup_names.get(dup, str(dup)),
                        "low_hz": lo,
                        "high_hz": hi,
                        "low_mhz": round(lo / 1_000_000, 6),
                        "high_mhz": round(hi / 1_000_000, 6),
                    })
            groups.append({"freq_group": g, "segments": segs})
        auto_rpt_tables[label] = {"rom_addr": f"0x{base_ea:08X}", "groups": groups}

    # 7. CTCSS tones (0xFFF885F6, 51 u16 tenths of Hz) and Weather channels (0xFFF87614, 10 u32 Hz)
    ctcss_tones = [
        {
            "index": i,
            "freq_hz": round(m.u16(0xFFF885F6 + i * 2) / 10.0, 1),
            "present_when_50_only": i < 50,
        }
        for i in range(51)
    ]
    wx_channels = [
        {
            "channel": i + 1,
            "freq_hz": m.u32(0xFFF87614 + i * 4),
            "freq_mhz": round(m.u32(0xFFF87614 + i * 4) / 1_000_000, 6),
        }
        for i in range(10)
    ]

    # 8. Main CPU 29-row band segment table (0xFFF873D0, 16 bytes/row)
    rx_path_names = {0: "PC3 (HF/50/70 MHz)", 1: "PC4 (VHF 74.8-400 MHz)", 2: "PC5 (UHF >=400 MHz)"}
    main_segments = []
    for i in range(29):
        ea = 0xFFF873D0 + i * 16
        lo = m.u32(ea)
        raw12 = list(m.raw(ea + 4, 12))
        rx_path = raw12[0]
        swr_slot = raw12[8]
        main_segments.append({
            "segment": i,
            "low_hz": lo,
            "low_mhz": round(lo / 1_000_000, 6),
            "rx_path_code": rx_path,
            "rx_path_pin": rx_path_names.get(rx_path, str(rx_path)),
            "swr_band_slot": swr_slot,
            "offset_type": 0 if i < 23 else (1 if i < 28 else 2),
            "power_group_no_70m": 0 if i < 18 else (1 if i < 23 else (3 if i < 28 else 4)),
            "power_group_with_70m": 0 if i < 18 else (1 if i < 22 else (2 if i == 22 else (3 if i < 28 else 4))),
            "raw_attr_bytes": raw12,
        })

    # 9. Sub CPU 9-row VCO/divider/TX-class table (0x61EC, 8 bytes/row)
    tx_class_pins = {0: "P15 (HF/50/70 MHz)", 1: "P16 (VHF)", 2: "P17 (UHF)"}
    vco_pin_names = {0x01: "P50", 0x02: "P51", 0x04: "P52", 0x08: "P53", 0x10: "P54", 0x20: "P55"}
    sub_vco_table = []
    for i in range(9):
        ea = 0x61EC + i * 8
        lo = s.u32(ea)
        p2_bits, p5_bits, p6_bits, tx_cls = s.raw(ea + 4, 4)
        # P20=b0, P23=b3, P24=b4 in p2_bits; P67=b7 in p6_bits
        p20 = (p2_bits >> 0) & 1
        p23 = (p2_bits >> 3) & 1
        p24 = (p2_bits >> 4) & 1
        p67 = (p6_bits >> 7) & 1
        div_n = 2 if (p67, p24) == (0, 1) else (4 if (p67, p24) == (1, 1) else 8)
        sub_vco_table.append({
            "row": i,
            "low_hz": lo,
            "low_mhz": round(lo / 1_000_000, 6),
            "p2_raw": f"0x{p2_bits:02X}",
            "p5_raw": f"0x{p5_bits:02X}",
            "p6_raw": f"0x{p6_bits:02X}",
            "vco_pin": vco_pin_names.get(p5_bits, f"0x{p5_bits:02X}"),
            "P20": p20,
            "P23": p23,
            "P24": p24,
            "P67": p67,
            "lo1_divider_n": div_n,
            "tx_class": tx_cls,
            "tx_band_pin": tx_class_pins.get(tx_cls, str(tx_cls)),
        })

    # Sub CPU LO3 / RTTY tables
    sub_rtty_mark = [s.u16(0x6294 + i * 2) for i in range(3)]
    sub_rtty_shift = [s.u16(0x629A + i * 2) for i in range(3)]
    sub_lo1_mode_offsets = [struct.unpack_from(">h", sub_bytes, 0x62A0 + i * 2)[0] for i in range(10)]
    sub_lo3_mode_offsets = [struct.unpack_from(">h", sub_bytes, 0x62B4 + i * 2)[0] for i in range(10)]
    sub_lo3_ctrl_rx = [f"0x{x:02X}" for x in s.raw(0x62C8, 10)]
    sub_lo3_ctrl_tx = [f"0x{x:02X}" for x in s.raw(0x62D2, 10)]

    return {
        "schema_version": 1,
        "sources": {
            "main_cpu": {
                "path": "extracted/04_main_fw.bin",
                "load_base": f"0x{MAIN_BASE:08X}",
                "size_bytes": len(main_bytes),
                "sha256": hashlib.sha256(main_bytes).hexdigest(),
            },
            "sub_cpu": {
                "path": "extracted/06_sub_fw.bin",
                "load_base": f"0x{SUB_BASE:08X}",
                "size_bytes": len(sub_bytes),
                "sha256": hashlib.sha256(sub_bytes).hexdigest(),
            },
        },
        "destination_word": {
            "ram_addr": "0x0000AF1A..0x0000AF1D",
            "eeprom_addr": "0x1FBE1",
            "default_fallback_hex": "0x42E3A23F",
            "sub_cpu_link_bytes": "0xD944 (AF1A) .. 0xD941 (AF1D)",
            "region_code_map_rom_addr": "0xFFF9C0C8",
            "region_code_map_low_half_b6_0": reg_code_map[:16],
            "region_code_map_high_half_b6_1": reg_code_map[16:],
            "bitfields": [
                {"byte": "0xAF1A", "bits": "b7", "mask_u32": "0x80000000", "meaning": "50 MHz band segment (30-74.8 MHz) enabled; gates 50M band key (band 9) and TX Delay (50M)"},
                {"byte": "0xAF1A", "bits": "b6", "mask_u32": "0x40000000", "meaning": "Select upper half (indices 16..31) of 0xFFF9C0C8; if 0, region_tx_option() forced to 3 and region index maps to 9"},
                {"byte": "0xAF1A", "bits": "b5-b2", "mask_u32": "0x3C000000", "meaning": "4-bit region code selector (0..15) into selected half of 0xFFF9C0C8 -> region index 0..10"},
                {"byte": "0xAF1A", "bits": "b1", "mask_u32": "0x02000000", "meaning": "1 = RX restricted to region table; 0 = widen RX across 0.03-30, 30-74.8, 74.8-200 MHz (0xFFF8513C)"},
                {"byte": "0xAF1B", "bits": "b7-b6", "mask_u32": "0x00C00000", "meaning": "TX range option 0..3 when AF1A b6 == 1 (0/1/2 wide/expanded profiles, 3 = region table only)"},
                {"byte": "0xAF1B", "bits": "b5", "mask_u32": "0x00200000", "meaning": "0 = widen UHF RX to 400-470 MHz; 1 = UHF RX restricted (with AF1A b1 == 1 also enables GENE hide for regions 6 & 7)"},
                {"byte": "0xAF1B", "bits": "b1", "mask_u32": "0x00020000", "meaning": "1 = strip 60 m segment (lo == 5,255,000 Hz, 5.255-5.405 MHz) from both RX and TX plans"},
                {"byte": "0xAF1B", "bits": "b0", "mask_u32": "0x00010000", "meaning": "Paired with AF1C b7: when BOTH AF1B b0 and AF1C b7 are 1, 40 m extension (7.0-7.2 MHz) is disabled"},
                {"byte": "0xAF1C", "bits": "b7", "mask_u32": "0x00008000", "meaning": "Paired with AF1B b0 for region_allow_40m_extension() (0xFFF2935B)"},
                {"byte": "0xAF1C", "bits": "b5", "mask_u32": "0x00002000", "meaning": "region_ctcss_50_only() (0xFFF29B19): 1 = 50 tones (0..49, max 0x31); 0 = 51 tones (0..50, adds 150.0 Hz)"},
                {"byte": "0xAF1C", "bits": "b4", "mask_u32": "0x00001000", "meaning": "Emergency 4630 kHz CW mode power-on key combo enabled (0xFFF1C550 toggles 0xC0D0 b3)"},
                {"byte": "0xAF1C", "bits": "b2", "mask_u32": "0x00000400", "meaning": "1750 Hz tone burst allowed during TX on TONE key (0xFFF20D6A)"},
                {"byte": "0xAF1C", "bits": "b1", "mask_u32": "0x00000200", "meaning": "Destination flag bit exported into ICF #EtcData bit 13 (0xFFF0D8E7)"},
                {"byte": "0xAF1C", "bits": "b0", "mask_u32": "0x00000100", "meaning": "Auto Repeater feature enabled (0xFFF056C2, 0xFFF2B47F, 0xFFF3D0DB)"},
                {"byte": "0xAF1D", "bits": "b7", "mask_u32": "0x00000080", "meaning": "Auto Repeater mode variant: 0 = 3-choice menu 0x11 + USA table 0xFFF974A3; 1 = 2-choice menu 0x12 + Japan 439-440 table 0xFFF9750F"},
                {"byte": "0xAF1D", "bits": "b5-b4", "mask_u32": "0x00000030", "meaning": "Selects 10-byte calibration table variant at 0xFFF9AE87 in 0xFFF1922B (b5->1, else b4->2, else 0)"},
            ],
        },
        "widening_tables": {
            "rx_wide_af1a_b1_0": {"rom_addr": "0xFFF8513C", "segments": rx_wide},
            "rx_uhf_wide_af1b_b5_0": {"rom_addr": "immediate_in_0xFFF29644", "segments": fmt_pairs([(400_000_000, 470_000_000)])},
            "ext_40m": {"rom_addr": "0xFFF8515C", "segments": ext_40m},
            "tx_option_0_base": {"rom_addr": "0xFFF8516C", "segments": tx_opt0_base},
            "tx_option_1_base": {"rom_addr": "0xFFF8517C", "segments": tx_opt1_base},
            "tx_option_2_base": {"rom_addr": "0xFFF85194", "segments": tx_opt2_base},
            "tx_options_0_1_2_vhf": {"rom_addr": "0xFFF851AC", "segments": tx_vhf},
            "tx_options_01_vs_2_uhf": {"rom_addr": "0xFFF851C4", "segments": tx_uhf},
        },
        "regions": regions,
        "band_stack": {
            "base_rom_addr": "0xFFF976D0",
            "override_table_rom_addr": "0xFFF7D378",
            "offset_type_table_rom_addr": "0xFFF98084",
            "base_bands": band_stack_base,
            "override_slots": override_descs,
        },
        "tuning_steps": {
            "step_table_rom_addr": "0xFFF7DE14",
            "dial_table_rom_addr": "0xFFF9841C",
            "default_steps_base_rom_addr": "0xFFF98454",
            "default_steps_fm_profile_rom_addr": "0xFFF9845B",
            "region_profile_table_rom_addr": "0xFFF9C260",
            "step_table": step_table_hz,
            "dial_rows": dial_rows,
            "default_steps_base_indices": default_steps_base,
            "default_steps_fm_profile_indices": default_steps_fm_profile,
            "region_profile_indices": region_step_profiles,
        },
        "auto_repeater_tables": auto_rpt_tables,
        "ctcss_tones": {
            "rom_addr": "0xFFF885F6",
            "count_total": 51,
            "count_when_50_only": 50,
            "default_index": 8,
            "default_hz": ctcss_tones[8]["freq_hz"],
            "tones": ctcss_tones,
        },
        "weather_channels": {
            "rom_addr": "0xFFF87614",
            "available_regions": [1],
            "channels": wx_channels,
        },
        "main_cpu_band_segments": {
            "rom_addr": "0xFFF873D0",
            "count": 29,
            "stride_bytes": 16,
            "segments": main_segments,
        },
        "sub_cpu_synthesizer": {
            "vco_table_rom_addr": "0x000061EC",
            "frequency_plan": {
                "if1_normal_hz": 124_487_000,
                "if1_wfm_hz": 134_732_000,
                "lo2_hz": 124_032_000,
                "if2_normal_hz": 455_000,
                "if2_wfm_hz": 10_700_000,
                "lo3_nominal_hz": 419_000,
                "if3_dsp_hz": 36_000,
                "dds1_ad995x_clock_hz": 372_096_000,
                "dds2_ad9833_clock_hz": 10_336_000,
            },
            "dds1_asf_thresholds": [
                {"range_mhz": "< 13.9", "asf_hex": "0x2900"},
                {"range_mhz": "13.9 .. < 15.0", "asf_hex": "0x3C00"},
                {"range_mhz": "15.0 .. < 30.0", "asf_hex": "0x1600"},
                {"range_mhz": ">= 30.0", "asf_hex": "0x3C00"},
            ],
            "vco_and_tx_band_table": sub_vco_table,
            "rtty_mark_hz": sub_rtty_mark,
            "rtty_shift_hz": sub_rtty_shift,
            "lo1_mode_offsets_hz": dict(zip(MODES, sub_lo1_mode_offsets)),
            "lo3_mode_offsets_hz": dict(zip(MODES, sub_lo3_mode_offsets)),
            "lo3_ctrl_rx": dict(zip(MODES, sub_lo3_ctrl_rx)),
            "lo3_ctrl_tx": dict(zip(MODES, sub_lo3_ctrl_tx)),
        },
    }


def main() -> int:
    ap = argparse.ArgumentParser(description="Extract IC-7100 band/region/TX-limit tables from firmware binaries.")
    ap.add_argument("--out", type=Path, default=DEFAULT_OUT, help="Output JSON path")
    ap.add_argument("--check", action="store_true", help="Verify existing JSON matches freshly extracted data")
    args = ap.parse_args()

    data = extract_all()
    rendered = json.dumps(data, indent=2, ensure_ascii=False) + "\n"

    if args.check:
        if not args.out.exists():
            print(f"[FAIL] Missing {args.out}")
            return 1
        existing = args.out.read_text(encoding="utf-8")
        if existing != rendered:
            print(f"[FAIL] {args.out} differs from fresh binary extraction!")
            return 1
        print(f"[OK] {args.out} matches fresh binary extraction byte-for-byte ({len(rendered)} bytes).")
        return 0

    args.out.parent.mkdir(parents=True, exist_ok=True)
    args.out.write_bytes(rendered.encode("utf-8"))
    print(f"[OK] Wrote {args.out} ({len(rendered)} bytes, {len(data['regions'])} regions, "
          f"{len(data['main_cpu_band_segments']['segments'])} main segments, "
          f"{len(data['sub_cpu_synthesizer']['vco_and_tx_band_table'])} sub VCO rows).")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
