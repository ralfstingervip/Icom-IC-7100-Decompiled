#!/usr/bin/env python3
"""
Extract complete CI-V, cloning, update-service, factory-adjustment, and
controller front-panel service/test-mode tables directly from the IC-7100
firmware binaries and cross-link them to verified function names in Rev Eng/.

Inputs (read-only):
  - extracted/04_main_fw.bin       (RX610 Big-Endian, base 0xFFF00000)
  - extracted/05_controller_fw.bin (STM32F101VF Little-Endian, base 0x08000000)
  - Rev Eng/main_cpu/*.md          (verified Main CPU function names)
  - Rev Eng/controller_cpu/*.md    (verified Controller CPU function names)

Output:
  - Rev Eng/guides/civ_command_table.json (UTF-8 without BOM)
"""

from __future__ import annotations

import argparse
import hashlib
import json
import re
import struct
from pathlib import Path
from typing import Any

MAIN_BASE = 0xFFF00000
CTRL_BASE = 0x08000000

# Main CPU ROM table addresses
ADDR_CIV_CMD_MAP = 0xFFF7D3A8       # 39 entries x 8 bytes (cmds 0x00..0x26)
CIV_CMD_COUNT = 39
ADDR_CIV_DESCRIPTORS = 0xFFF7D4E0   # 137 entries x 16 bytes (indices 0..136)
CIV_DESC_COUNT = 137
ADDR_CIV_BAUD_TABLE = 0xFFF8826A    # 6 entries x 4 bytes (300..38400 bps)
ADDR_CIV_1A05_MAP = 0xFFF88282      # 221 entries x 4 bytes (items 0001..0221)
CIV_1A05_COUNT = 221
ADDR_GROUP0_TABLE = 0xFFF87280      # quick-menu items, 32 bytes/entry
ADDR_GROUP1_TABLE = 0xFFF81D1C      # standard set-mode items, 32 bytes/entry
ADDR_GROUP2_TABLE = 0xFFF85B58      # text/position/offset items, 36 bytes/entry
ADDR_CTCSS_TABLE = 0xFFF885F6       # 50 u16 tones in 0.1 Hz
ADDR_DTCS_TABLE = 0xFFF8867C        # 104 u16 octal codes
ADDR_MODE_REV_MAP = 0xFFF98151      # CI-V mode byte -> internal mode
ADDR_STR_DV_CHECK = 0xFFF98169      # "SX-3393 DV Check" (16 bytes)
ADDR_STR_ADJUST = 0xFFF98179        # "SX-3393 Adjust" (14 bytes)
ADDR_MODE_MAP = 0xFFF98187          # 10 internal modes -> CI-V mode byte
ADDR_FW_VERSION = 0xFFF00480        # Main CPU firmware version ("1.11-E00")
ADDR_FW_TAG = 0xFFF9B480            # Internal clone firmware tag ("4.12-E00")

# Cloning tables
ADDR_CLONE_MD5_PREFIX = 0xFFF9823C  # 6 bytes: 33 33 99 33 33 93
ADDR_CLONE_COPYRIGHT = 0xFFF98242   # "Icom Inc." (9 bytes)
ADDR_CLONE_LENGTHS = 0xFFF9824B     # 9 pairs (min, max) for E0..E8
ADDR_CLONE_COND = 0xFFF9825D        # 9 condition bitmasks for E0..E8
ADDR_CLONE_RANGE_ALL = 0xFFF7DD70
ADDR_CLONE_RANGE_ALT = 0xFFF7DD80
ADDR_CLONE_SD_FILTERS = 0xFFF7DDE8  # 3 pointers to range lists

# Factory adjustment tables
ADDR_ADJ_ITEMS = 0xFFF7CC40         # 109 entries x 8 bytes (items 0..108)
ADJ_ITEM_COUNT = 109
ADDR_ADJ_ROUTINES = 0xFFF7CFA8      # 32 u32 function pointers (types 1..32)
ADJ_ROUTINE_COUNT = 32
ADDR_ADJ_FREQS = 0xFFF7D028         # 22 u32 test frequencies in Hz
ADJ_FREQ_COUNT = 22
ADDR_ADJ_VAL_PTRS = 0xFFF7D080      # 8-byte entries {item,0,0,0,ptr}, 0xFF term
ADDR_ADJ_REF_PTRS = 0xFFF7D248      # 8-byte entries {item,0,0,0,ptr}, 0xFF term
ADDR_ADJ_BIAS_PTRS = 0xFFF7D2F0     # 6 u32 pointers for items 6..11
ADDR_ADJ_PAGE_BOUNDS = 0xFFF88234   # 12 u16 values (index 0 + 11 pages)
ADDR_ADJ_SETTLING = 0xFFF8824C      # 7 settling tick values (u16)
ADDR_ADJ_DEFAULTS = 0xFFF96FF6      # 248-byte default calibration block
ADJ_CAL_SIZE = 248
ADDR_ADJ_DRIVE_SCRIPTS = {
    "HF/50M": 0xFFF970EE,
    "70M": 0xFFF97100,
    "VHF": 0xFFF97112,
    "UHF": 0xFFF97124,
}
ADDR_ADJ_PRESET_18603 = 0xFFF97136  # 4 bytes
ADDR_ADJ_PRESET_88FA = 0xFFF97139   # 7 bytes (indices 1..6 used)
ADDR_ADJ_SETUP_ROWS = 0xFFF97140    # 147 entries x 5 bytes (rows 0..146)
ADJ_SETUP_ROW_COUNT = 147
ADDR_ADJ_BIAS_SEL = 0xFFF9741F      # 6 bytes for items 6..11

# Controller ROM table addresses
ADDR_CTRL_TEST_CAPTIONS = 0x08031ED0  # 56 entries x 12 bytes (3 u32 ptrs)
CTRL_TEST_STEP_COUNT = 56
ADDR_CTRL_MENU_NAMES = 0x080559A4     # 260 entries x 32 bytes
ADDR_CTRL_KEY_MATRIX = 0x08065420     # 17 bytes
ADDR_CTRL_KNOB_ENC = 0x08065434       # 2 u32 RAM ptrs (BANK, M-CH)
ADDR_CTRL_KNOB_POT = 0x0806543C       # 2 u32 RAM ptrs (RF/SQL, AF)

INTERNAL_MODE_NAMES = [
    "LSB", "USB", "CW", "CW-R", "RTTY", "RTTY-R", "AM", "FM", "DV", "WFM"
]

CIV_BAUD_RATES = [300, 1200, 4800, 9600, 19200, 38400]

CIV_1A05_ENCODINGS = {
    0: "BCD1 (1 byte, 00-99; raw hex 01-DF for CI-V Address)",
    1: "LEVEL (2 bytes BCD, 0000-0255)",
    2: "NUM4 (2 bytes BCD, 0000-9999)",
    3: "UTC (3 bytes: HH MM sign 00/01; signed i16 in 5-min steps, -168..+168)",
    4: "OFFSET (3 bytes BCD LSB-first, duplex offset in 100 Hz units)",
    5: "SPLIT (4 bytes: 3 bytes BCD kHz + sign 00/01, +-9999 kHz)",
    6: "BW (1 byte: two nibbles for SSB TX lower/upper cut indices)",
    7: "TEXT (variable ASCII up to 56 chars, space-padded, bitmap 0xFFF980D1)",
    8: "HPF/LPF (2 bytes: high-pass index + low-pass index; HPF < LPF)",
    9: "AREA (3 bytes / 6 BCD digits in 0.1 m; stored u16 metres 80..59990)",
    10: "REMAP (1 byte: Auto Repeater 0-2, order depends on region 0xAF1C b0 / 0xAF1D b7)",
    11: "DATE (4 bytes BCD: YYYY MM DD, 2000-2099)",
    12: "TIME (2 bytes BCD: HH MM, 00:00-23:59)",
    13: "POS (15 bytes: lat 4B + N/S + lon 5B + E/W + alt 3B + sign)",
    14: "SYM (2 ASCII chars of GPS-A symbol No.1-4, stored at 0xC3AB + 2n)",
}

# Verified semantic names for Group 2 and unnamed Group 1 (0217..0220) items
# cross-checked against M06_menus_and_settings.md, M08_quick_menu.md,
# M03_dstar_ticker_and_position_window.md, and M04_power_on_reset_and_shutdown.md.
EXPLICIT_1A05_NAMES = {
    16: ("SPLIT Offset", "Signed kHz, +-9999"),
    18: ("DUP Offset", "Per-band duplex offset"),
    186: ("Manual Position (Lat/Lon/Alt)", "Own GPS position (15 bytes)"),
    200: ("GPS Message", "20 characters"),
    201: ("GPS-A Unproto Address", "56 characters, default API710,DSTAR*"),
    211: ("GPS-A Comment", "43 characters"),
    217: ("Weather Alert", "Quick menu option list 13 (no set-menu caption)"),
    218: ("Memory Name Display", "0=Off, 1/2=Display modes (no set-menu caption)"),
    219: ("Display Type", "Quick menu option list 18 (no set-menu caption)"),
    220: ("Compass Direction", "0=Heading Up, 1=North Up, 2=South Up (no set-menu caption)"),
}

# Disambiguation notes for repeated set-menu captions in 0x080559A4 / 0xFFF87280
# (keyed by (group, group_index) for items that share identical captions)
DISAMBIGUATE_1A05 = {
    (0, 4): "NR Level (SSB/CW/RTTY/AM)",
    (0, 5): "NR Level (FM/WFM)",
    (1, 38): "Mode Select (1/7)",
    (1, 39): "Mode Select (2/7)",
    (1, 40): "Mode Select (3/7)",
    (1, 41): "Mode Select (4/7)",
    (1, 42): "Mode Select (5/7)",
    (1, 43): "Mode Select (6/7)",
    (1, 44): "Mode Select (7/7)",
    (1, 158): "GPS Sentence (1/6)",
    (1, 159): "GPS Sentence (2/6)",
    (1, 160): "GPS Sentence (3/6)",
    (1, 161): "GPS Sentence (4/6)",
    (1, 162): "GPS Sentence (5/6)",
    (1, 163): "GPS Sentence (6/6)",
}

# Concise verified descriptions for every CI-V descriptor index (1..136)
CIV_DESC_NOTES: dict[int, str] = {
    1: "Send frequency (transceive, 5 BCD bytes, no reply)",
    2: "Send mode and optional filter (transceive, 1-2 bytes, no reply)",
    3: "Read band edge frequencies (lower 5B BCD + 0x2D + upper 5B BCD)",
    4: "Read operating frequency (5 BCD bytes)",
    5: "Read operating mode and filter (2 bytes)",
    6: "Set operating frequency (5 BCD bytes)",
    7: "Set operating mode and optional filter (1-2 bytes)",
    8: "Select VFO mode (no subcommand)",
    9: "Select VFO A",
    10: "Select VFO B",
    11: "Equalise VFO A and B (A=B)",
    12: "Exchange VFO A and B (A/B)",
    13: "Select Memory mode (optional 2B BCD channel 0001-0109)",
    14: "Select Memory Bank (1B BCD 01-05)",
    15: "Write current VFO to selected memory channel",
    16: "Transfer memory channel to VFO",
    17: "Clear selected memory channel (channels 1-99 only)",
    18: "Read current band's duplex offset frequency (3 BCD bytes, 100 Hz steps)",
    19: "Write current band's duplex offset frequency (3 BCD bytes, 100 Hz steps)",
    20: "Set delta-F scan span (no subcommand, 1 byte: A1=+-5k .. A7=+-1M)",
    21: "Cancel scan",
    22: "Start programmed/memory scan",
    23: "Start programmed scan",
    24: "Start delta-F scan",
    25: "Start fine programmed scan",
    26: "Start fine delta-F scan",
    27: "Start memory scan",
    28: "Start select memory scan",
    29: "Start mode select memory scan",
    30: "Clear select channel flag on current memory",
    31: "Set select channel flag on current memory",
    32: "Set scan resume OFF",
    33: "Set scan resume ON",
    34: "Read split/duplex status (no subcommand: 00 off, 01 split, 11 DUP-, 12 DUP+)",
    35: "Split OFF",
    36: "Split ON",
    37: "Simplex (DUP OFF)",
    38: "DUP- (minus duplex)",
    39: "DUP+ (plus duplex)",
    40: "Read/set tuning step (00..13)",
    41: "Read/set attenuator (00 off, 12 on)",
    42: "Voice synthesizer: announce all (freq + mode + S-meter)",
    43: "Voice synthesizer: announce frequency and S-meter",
    44: "Voice synthesizer: announce operating mode",
    45: "Read/set AF gain level (0000-0255)",
    46: "Read/set RF gain level (0000-0255)",
    47: "Read/set squelch level (0000-0255)",
    48: "Read/set NR level (0000-0255)",
    49: "Read/set Inner PBT position (0000-0255, 128 center)",
    50: "Read/set Outer PBT position (0000-0255, 128 center)",
    51: "Read/set CW pitch (0000-0255 -> 300-900 Hz)",
    52: "Read/set RF power (0000-0255)",
    53: "Read/set Mic gain (0000-0255)",
    54: "Read/set Key speed (0000-0255 -> 6-48 WPM)",
    55: "Read/set Manual notch filter position (0000-0255)",
    56: "Read/set Speech compressor level (0000-0255)",
    57: "Read/set Break-in delay (0000-0255)",
    58: "Read/set NB level (0000-0255)",
    59: "Read/set Monitor gain (0000-0255)",
    60: "Read/set VOX gain (0000-0255)",
    61: "Read/set Anti-VOX gain (0000-0255)",
    62: "Read/set Contrast (0000-0255)",
    63: "Read/set LCD backlight brightness (0000-0255)",
    64: "Read squelch status (00 closed, 01 open)",
    65: "Read S-meter level (0000-0255)",
    66: "Read un-muted audio-gate open state (0xD5B1, 00 closed / 01 open)",
    67: "Read RF power meter (0000-0255)",
    68: "Read SWR meter (0000-0255)",
    69: "Read ALC meter (0000-0255)",
    70: "Read COMP meter (0000-0255)",
    71: "Read VD supply voltage meter (0000-0255)",
    72: "Read ID drain current meter (0000-0255)",
    73: "Read/set Preamp (00 off, 01 P.AMP1, 02 P.AMP2)",
    74: "Read/set AGC mode (01 fast, 02 mid, 03 slow)",
    75: "Read/set Noise Blanker (00 off, 01 on)",
    76: "Read/set Noise Reduction (00 off, 01 on)",
    77: "Read/set Auto Notch (00 off, 01 on)",
    78: "Read/set Repeater tone (00 off, 01 on)",
    79: "Read/set Tone squelch TSQL (00 off, 01 on)",
    80: "Read/set Speech compressor (00 off, 01 on)",
    81: "Read/set Monitor (00 off, 01 on)",
    82: "Read/set VOX (00 off, 01 on)",
    83: "Read/set Break-in (00 off, 01 semi, 02 full)",
    84: "Read/set Manual notch (00 off, 01 on)",
    85: "Read/set DTCS (00 off, 01 on)",
    86: "Read/set VSC (00 off, 01 on)",
    87: "Read/set RTTY twin peak filter (00 off, 01 on)",
    88: "Read/set Dial/Panel lock (00 off, 01 on)",
    89: "Read/set DSP filter shape (00 sharp, 01 soft)",
    90: "Read/set Manual notch width (00 wide, 01 mid, 02 narrow)",
    91: "Read/set SSB TX bandwidth (00 wide, 01 mid, 02 narrow)",
    92: "Read/set Digital squelch (00 off, 01 DSQL, 02 CSQL)",
    93: "Send CW message (up to 30 ASCII chars, or single 0xFF to abort)",
    94: "Power OFF (when running, AAF8=1)",
    95: "Power ON (when in standby, AAF8=3)",
    96: "Read transceiver ID (returns configured CI-V address, default 0x88)",
    97: "Read/write memory channel record (bank 1-5, ch 1-109; 114B write or 4B ending 0xFF to erase)",
    98: "Read/write band stacking register (band 1-13, reg 1-3, 47B record)",
    99: "Read/write CW keyer memory (mem 1-4, up to 70 chars)",
    100: "Read/set IF filter width index",
    101: "Read/set AGC time constant (00-13; not FM/DV/WFM)",
    102: "Read/write Set-mode item (2-byte BCD item 0001-0221 + value)",
    103: "Read/set DATA mode (00 off, 01 on) and filter (01-03)",
    104: "UNDOCUMENTED: Request Main CPU restart reason 3 (All Reset via 0xFFF1CF2E)",
    105: "UNDOCUMENTED: Request Emergency mode off (00 -> mode 5) / on (01 -> mode 4), gated on 0xAF1C b4",
    106: "UNDOCUMENTED: Enter DV Check mode (16-byte password 'SX-3393 DV Check', requires DV unit)",
    107: "UNDOCUMENTED: Serial tuner test command (queues 6B frame C0 F2 F0 00 00 AB if 0x8912 b1 set; always NG in IC-7100)",
    108: "UNDOCUMENTED: Enter Factory Adjustment mode (14-byte password 'SX-3393 Adjust' -> restart mode 1)",
    109: "UNDOCUMENTED: Leave Factory Adjustment mode (restart mode 2 when idle, adjust mode only)",
    110: "UNDOCUMENTED: Select Factory Adjustment item (1-2 BCD bytes -> item 0..108, adjust mode only)",
    111: "UNDOCUMENTED: Execute automatic Factory Adjustment step (adjust mode only)",
    112: "UNDOCUMENTED: Read Factory Adjustment status byte 0x2C1D (adjust mode only)",
    113: "UNDOCUMENTED: Write Factory Adjustment value (1B BCD index + 1-3B BCD value 0..65535, adjust mode only)",
    114: "Read/set repeater tone frequency (3 bytes BCD, 0.1 Hz units, 50 CTCSS tones)",
    115: "Read/set TSQL tone frequency (3 bytes BCD, 0.1 Hz units, 50 CTCSS tones)",
    116: "Read/set DTCS code and polarity (1B TX/RX polarity + 2B BCD octal code, 104 codes)",
    117: "Read/set DV digital code squelch CSQL code (00-99)",
    118: "Read/set Transceive PTT (00 RX, 01 TX)",
    119: "Read/set Antenna tuner (00 off, 01 on, 02 start tune)",
    120: "Read/set Transmit frequency monitor XFC (00 off, 01 on)",
    121: "Read transmit frequency (5 BCD bytes; also sent unsolicited when CI-V Output for ANT enabled)",
    122: "Read/set CI-V Output (for ANT) setting (00 off, 01 on; RAM 0xC432)",
    123: "Read number of available TX frequency bands (1B BCD)",
    124: "Read factory TX band edge (1B BCD index -> lower, 0x2D, upper)",
    125: "Read number of programmed user TX band edges (1B BCD, 00-30)",
    126: "Read/write/delete user TX band edge (1B BCD 01-30 + lower, 0x2D, upper, or 0xFF to delete)",
    127: "Read/set DV MY call sign and 4-char note (12 ASCII chars)",
    128: "Read/set DV UR, R1, R2 call signs (24 ASCII chars)",
    129: "Read/set DV TX message (up to 20 chars, or 0xFF to select OFF)",
    130: "Read last RX DV call signs (00) or enable/disable auto-output (00 00/01)",
    131: "Read last RX DV message (00) or enable/disable auto-output (00 00/01)",
    132: "Read DV RX status (00) or enable/disable auto-output (00 00/01)",
    133: "Read/set RIT frequency offset (2B BCD little-endian + sign 00/01, +-9999 Hz)",
    134: "Read/set RIT switch (00 off, 01 on)",
    135: "Read/set Selected (00) or Unselected (01) VFO frequency (1B sel + 5B BCD)",
    136: "Read/set Selected (00) or Unselected (01) VFO mode, data mode, and filter",
}


def sha256_bytes(data: bytes) -> str:
    return hashlib.sha256(data).hexdigest()


def load_verified_functions(folder: Path) -> dict[int, dict[str, str]]:
    pat = re.compile(r"^- \*\*`(0x[0-9A-Fa-f]+)`\*\* `([^`]+)`")
    out: dict[int, dict[str, str]] = {}
    for md in sorted(folder.glob("*.md")):
        for line in md.read_text(encoding="utf-8").splitlines():
            m = pat.match(line)
            if m:
                addr = int(m.group(1), 16)
                out[addr] = {
                    "addr": f"0x{addr:08X}",
                    "name": m.group(2),
                    "doc_file": md.name,
                }
    return out


def fn_ref(addr: int, funcs: dict[int, dict[str, str]]) -> dict[str, str] | None:
    if addr == 0:
        return None
    if addr in funcs:
        return funcs[addr]
    return {"addr": f"0x{addr:08X}", "name": f"sub_{addr:08X}", "doc_file": None}


def decode_civ_flags(flags: int) -> dict[str, Any]:
    flag_chars = []
    normal_op = bool(flags & (1 << 31))
    adjust_mode = bool(flags & (1 << 30))
    while_tuning = bool(flags & (1 << 29))
    standby = bool(flags & (1 << 28))
    refuse_dr_sd_busy = bool(flags & (1 << 27))
    refuse_sd_busy = bool(flags & (1 << 26))
    refuse_sd_state_and_close_win = bool(flags & (1 << 25))
    for bit, ch in [
        (normal_op, "N"),
        (adjust_mode, "A"),
        (while_tuning, "T"),
        (standby, "S"),
        (refuse_dr_sd_busy, "D"),
        (refuse_sd_busy, "B"),
        (refuse_sd_state_and_close_win, "C"),
    ]:
        if bit:
            flag_chars.append(ch)
    read_data_len = (flags >> 23) & 0x3
    min_write_len = (flags >> 18) & 0x1F
    max_write_len = (flags >> 11) & 0x7F
    reserved_low = flags & 0x7FF
    return {
        "raw": f"0x{flags:08X}",
        "code": "".join(flag_chars),
        "normal_op": normal_op,
        "adjust_mode": adjust_mode,
        "while_tuning": while_tuning,
        "standby": standby,
        "refuse_dr_sd_busy": refuse_dr_sd_busy,
        "refuse_sd_busy": refuse_sd_busy,
        "refuse_sd_state_and_close_win": refuse_sd_state_and_close_win,
        "read_data_len": read_data_len,
        "min_write_len": min_write_len,
        "max_write_len": max_write_len,
        "reserved_low_bits": f"0x{reserved_low:03X}",
    }


def unpack_be_union(raw4: bytes, size: int, signed: bool = False) -> int | None:
    if size == 0:
        return None
    if size == 1:
        return struct.unpack(">b" if signed else ">B", raw4[0:1])[0]
    if size == 2:
        return struct.unpack(">h" if signed else ">H", raw4[0:2])[0]
    if size == 4:
        return struct.unpack(">i" if signed else ">I", raw4[0:4])[0]
    raise ValueError(f"Unsupported field size {size}")


def normalize_ctrl_text(s: str) -> str:
    # Controller custom font uses 0x0F as a narrow/slashed '0' glyph
    # (e.g. "TX Delay (5\x0fM)" -> "TX Delay (50M)", "96\x0f\x0fbps Mode" -> "9600bps Mode").
    return s.replace("\x0f", "0")


def extract_all(root: Path) -> dict[str, Any]:
    main_path = root / "extracted" / "04_main_fw.bin"
    ctrl_path = root / "extracted" / "05_controller_fw.bin"
    main = main_path.read_bytes()
    ctrl = ctrl_path.read_bytes()

    main_funcs = load_verified_functions(root / "Rev Eng" / "main_cpu")
    ctrl_funcs = load_verified_functions(root / "Rev Eng" / "controller_cpu")

    def mslice(addr: int, n: int) -> bytes:
        off = addr - MAIN_BASE
        return main[off : off + n]

    def mcstr(addr: int) -> str | None:
        if not (MAIN_BASE <= addr < MAIN_BASE + len(main)):
            return None
        off = addr - MAIN_BASE
        end = main.find(b"\x00", off)
        return main[off:end].decode("latin1")

    def cslice(addr: int, n: int) -> bytes:
        off = addr - CTRL_BASE
        return ctrl[off : off + n]

    def ccstr(addr: int) -> str | None:
        if not (CTRL_BASE <= addr < CTRL_BASE + len(ctrl)):
            return None
        off = addr - CTRL_BASE
        end = ctrl.find(b"\x00", off)
        return ctrl[off:end].decode("latin1")

    # ------------------------------------------------------------------
    # 1. CI-V bus & encoding lookup tables
    # ------------------------------------------------------------------
    baud_table = []
    for i, bps in enumerate(CIV_BAUD_RATES):
        cks, brr, ticks = struct.unpack(">BBH", mslice(ADDR_CIV_BAUD_TABLE + i * 4, 4))
        baud_table.append({
            "index": i,
            "baud": bps,
            "smr_cks": cks,
            "brr": brr,
            "brr_hex": f"0x{brr:02X}",
            "auto_baud_ticks": ticks,
        })

    mode_bytes = list(mslice(ADDR_MODE_MAP, 10))
    mode_map = [
        {
            "internal_mode": i,
            "name": INTERNAL_MODE_NAMES[i],
            "civ_mode_hex": f"0x{mode_bytes[i]:02X}",
        }
        for i in range(10)
    ]

    mode_rev_raw = list(mslice(ADDR_MODE_REV_MAP, 24))
    mode_reverse_map = {
        f"0x{i:02X}": (
            {"internal_mode": v, "name": INTERNAL_MODE_NAMES[v]}
            if v < len(INTERNAL_MODE_NAMES)
            else None
        )
        for i, v in enumerate(mode_rev_raw)
        if v != 0xFF
    }

    ctcss_tones = list(struct.unpack(">50H", mslice(ADDR_CTCSS_TABLE, 100)))
    dtcs_raw = list(struct.unpack(">104H", mslice(ADDR_DTCS_TABLE, 208)))
    dtcs_codes = [{"index": i, "octal": f"{v:03o}", "value": v} for i, v in enumerate(dtcs_raw)]

    # ------------------------------------------------------------------
    # 2. CI-V command map (0xFFF7D3A8) + 137 descriptors (0xFFF7D4E0)
    # ------------------------------------------------------------------
    descriptors = []
    for idx in range(CIV_DESC_COUNT):
        d_addr = ADDR_CIV_DESCRIPTORS + idx * 16
        flags, set_h, read_b, read_p = struct.unpack(">IIII", mslice(d_addr, 16))
        descriptors.append({
            "desc_idx": idx,
            "desc_addr": f"0x{d_addr:08X}",
            "flags": decode_civ_flags(flags),
            "supports_write": set_h != 0,
            "supports_read": read_b != 0,
            "set_handler": fn_ref(set_h, main_funcs),
            "read_builder": fn_ref(read_b, main_funcs),
            "read_precheck": fn_ref(read_p, main_funcs),
            "description": CIV_DESC_NOTES.get(idx, "Unimplemented / sentinel descriptor"),
        })

    civ_commands = []
    for cmd in range(CIV_CMD_COUNT):
        row_addr = ADDR_CIV_CMD_MAP + cmd * 8
        first_idx, _, _, _, sub_ptr = struct.unpack(">BBBBI", mslice(row_addr, 8))
        if first_idx == 0 and sub_ptr == 0:
            civ_commands.append({
                "cmd_hex": f"0x{cmd:02X}",
                "implemented": False,
                "first_desc_idx": 0,
                "subcmd_table_addr": None,
                "entries": [],
            })
            continue

        entries = []
        if sub_ptr == 0:
            d = descriptors[first_idx]
            entries.append({
                "cmd_hex": f"0x{cmd:02X}",
                "subcmd_hex": None,
                "subcmd_note": "no subcommand",
                **d,
            })
        else:
            p = sub_ptr
            offset = 0
            while True:
                sub = main[p - MAIN_BASE]
                if sub == 0xFD:
                    break
                d = descriptors[first_idx + offset]
                entries.append({
                    "cmd_hex": f"0x{cmd:02X}",
                    "subcmd_hex": f"0x{sub:02X}",
                    "subcmd_note": "no subcommand (bare command)" if sub == 0xFE else None,
                    **d,
                })
                p += 1
                offset += 1

        civ_commands.append({
            "cmd_hex": f"0x{cmd:02X}",
            "implemented": True,
            "first_desc_idx": first_idx,
            "subcmd_table_addr": f"0x{sub_ptr:08X}" if sub_ptr else None,
            "entries": entries,
        })

    # ------------------------------------------------------------------
    # 3. CI-V 1A 05 Set-mode table (221 items at 0xFFF88282)
    # ------------------------------------------------------------------
    items_1a05 = []
    for i in range(CIV_1A05_COUNT):
        item_num = i + 1
        item_bcd = f"{item_num:04d}"
        enc_type, group, g_idx = struct.unpack(">BBH", mslice(ADDR_CIV_1A05_MAP + i * 4, 4))

        entry: dict[str, Any] = {
            "item_num": item_num,
            "item_bcd": item_bcd,
            "encoding_type": enc_type,
            "encoding_name": CIV_1A05_ENCODINGS.get(enc_type, f"type_{enc_type}"),
            "group": group,
            "group_index": g_idx,
        }

        if group == 0:
            rom_addr = ADDR_GROUP0_TABLE + g_idx * 32
            b = mslice(rom_addr, 32)
            ram = struct.unpack(">I", b[0:4])[0]
            sz = b[4]
            default = unpack_be_union(b[8:12], sz)
            mn = unpack_be_union(b[12:16], sz)
            mx = unpack_be_union(b[16:20], sz)
            apply_addr = struct.unpack(">I", b[20:24])[0]
            str_ptr = struct.unpack(">I", b[24:28])[0]
            raw_name = mcstr(str_ptr) or ""
            disp_name = DISAMBIGUATE_1A05.get((0, g_idx), raw_name)
            entry.update({
                "rom_entry_addr": f"0x{rom_addr:08X}",
                "ram_addr": f"0x{ram:04X}" if ram else None,
                "size_bytes": sz,
                "default": default,
                "min": mn,
                "max": mx,
                "apply_fn": fn_ref(apply_addr, main_funcs),
                "name": disp_name,
                "raw_rom_name": raw_name,
                "short_caption": raw_name,
            })
        elif group == 1:
            rom_addr = ADDR_GROUP1_TABLE + g_idx * 32
            b = mslice(rom_addr, 32)
            ram = struct.unpack(">I", b[0:4])[0]
            sz = b[4]
            signed = enc_type == 3  # UTC Offset is signed int16 (-168..+168)
            default = unpack_be_union(b[8:12], sz, signed=signed)
            mn = unpack_be_union(b[12:16], sz, signed=signed)
            mx = unpack_be_union(b[16:20], sz, signed=signed)
            apply_addr = struct.unpack(">I", b[20:24])[0]

            cb = cslice(ADDR_CTRL_MENU_NAMES + g_idx * 32, 32)
            cvals = struct.unpack("<8I", cb)
            raw_en_long = ccstr(cvals[3]) or ""
            raw_en_short = ccstr(cvals[4]) or ""
            norm_long = normalize_ctrl_text(raw_en_long)
            norm_short = normalize_ctrl_text(raw_en_short)

            if item_num in EXPLICIT_1A05_NAMES:
                disp_name, note = EXPLICIT_1A05_NAMES[item_num]
            else:
                disp_name = DISAMBIGUATE_1A05.get((1, g_idx), norm_long)
                note = None

            entry.update({
                "rom_entry_addr": f"0x{rom_addr:08X}",
                "ram_addr": f"0x{ram:04X}" if ram else None,
                "size_bytes": sz,
                "default": default,
                "min": mn,
                "max": mx,
                "apply_fn": fn_ref(apply_addr, main_funcs),
                "name": disp_name,
                "raw_rom_name": raw_en_long,
                "short_caption": norm_short,
            })
            if note:
                entry["note"] = note
        elif group == 2:
            rom_addr = ADDR_GROUP2_TABLE + g_idx * 36
            b = mslice(rom_addr, 36)
            ram = struct.unpack(">I", b[0:4])[0]
            sz = b[4]
            apply_addr = struct.unpack(">I", b[32:36])[0]
            disp_name, note = EXPLICIT_1A05_NAMES.get(item_num, (f"Group2[{g_idx}]", None))
            entry.update({
                "rom_entry_addr": f"0x{rom_addr:08X}",
                "ram_addr": f"0x{ram:04X}" if ram else None,
                "size_bytes": sz,
                "default": None,
                "min": None,
                "max": None,
                "apply_fn": fn_ref(apply_addr, main_funcs),
                "name": disp_name,
                "raw_rom_name": None,
                "short_caption": None,
            })
            if note:
                entry["note"] = note
        else:
            raise ValueError(f"Unexpected 1A 05 group {group} at item {item_num}")

        items_1a05.append(entry)

    # ------------------------------------------------------------------
    # 4. Cloning protocol (E0..E8) and NV ranges
    # ------------------------------------------------------------------
    def read_range_list(addr: int) -> list[dict[str, str]]:
        pairs = []
        p = addr
        while True:
            start, end = struct.unpack(">II", mslice(p, 8))
            if start == 0xFFFFFFFF or (start == 1 and end == 0):
                break
            pairs.append({"start": f"0x{start:05X}", "end": f"0x{end:05X}"})
            p += 8
        return pairs

    clone_len_bytes = mslice(ADDR_CLONE_LENGTHS, 18)
    clone_cond_bytes = mslice(ADDR_CLONE_COND, 9)
    clone_meta = [
        ("0xE0", "Model / ID query (schedules E1 reply)", 0xFFF0C816, None),
        ("0xE1", "Model / ID reply (transceiver -> PC: model, comment, options, FW tag)", None, 0xFFF0D035),
        ("0xE2", "Start clone-out (read transceiver NV -> PC)", 0xFFF0C2E8, None),
        ("0xE3", "Start clone-in (write PC -> transceiver NV)", 0xFFF0C3B9, 0xFFF0D0C4),
        ("0xE4", "Data block (ASCII hex addr/len/data + two's-complement checksum)", 0xFFF0C816, 0xFFF0D0C7),
        ("0xE5", "End of data ('Icom Inc.' + record count low byte hex)", 0xFFF0C33E, 0xFFF0D2C4),
        ("0xE6", "Clone result (00 OK / 01 error)", None, 0xFFF0D2E8),
        ("0xE7", "Clone acknowledge / reserved (no payload)", None, None),
        ("0xE8", "Control: baud select (00 00 02 00=9600 / 01=38400) or stop (03)", 0xFFF0C816, 0xFFF0D2FD),
    ]
    clone_commands = []
    for i, (cmd_hex, desc, rx_addr, tx_addr) in enumerate(clone_meta):
        clone_commands.append({
            "cmd_hex": cmd_hex,
            "min_len": clone_len_bytes[2 * i],
            "max_len": clone_len_bytes[2 * i + 1],
            "condition_mask": f"0x{clone_cond_bytes[i]:02X}",
            "rx_handler": fn_ref(rx_addr, main_funcs) if rx_addr else None,
            "tx_builder": fn_ref(tx_addr, main_funcs) if tx_addr else None,
            "description": desc,
        })

    sd_filter_ptrs = struct.unpack(">3I", mslice(ADDR_CLONE_SD_FILTERS, 12))
    sd_filter_names = ["All", "All except CI-V & local settings", "Memories & repeater lists"]
    sd_load_filters = [
        {
            "index": i,
            "name": sd_filter_names[i],
            "table_addr": f"0x{ptr:08X}",
            "ranges": read_range_list(ptr),
        }
        for i, ptr in enumerate(sd_filter_ptrs)
    ]

    clone_protocol = {
        "frame_format": "FE FE EE <from> <cmd> <data...> FD",
        "baud_rates": [9600, 38400],
        "model_id_bytes": "33 93 00 01",
        "validator": fn_ref(0xFFF0C852, main_funcs),
        "executor": fn_ref(0xFFF0C816, main_funcs),
        "frame_builder": fn_ref(0xFFF0CFC1, main_funcs),
        "md5_prefix_addr": f"0x{ADDR_CLONE_MD5_PREFIX:08X}",
        "md5_prefix_hex": mslice(ADDR_CLONE_MD5_PREFIX, 6).hex(" ").upper(),
        "copyright_str": mslice(ADDR_CLONE_COPYRIGHT, 9).decode("ascii"),
        "clone_format_mark": "IcomCloneFormat3",
        "firmware_tag_addr": f"0x{ADDR_FW_TAG:08X}",
        "firmware_tag": mslice(ADDR_FW_TAG, 8).decode("ascii"),
        "commands": clone_commands,
        "nv_ranges": {
            "clone_all": {"addr": f"0x{ADDR_CLONE_RANGE_ALL:08X}", "ranges": read_range_list(ADDR_CLONE_RANGE_ALL)},
            "clone_alt": {"addr": f"0x{ADDR_CLONE_RANGE_ALT:08X}", "ranges": read_range_list(ADDR_CLONE_RANGE_ALT)},
            "sd_load_filters": sd_load_filters,
        },
    }

    # ------------------------------------------------------------------
    # 5. Firmware update service (SCI2 38400 8N1)
    # ------------------------------------------------------------------
    update_service = {
        "port": "SCI2 (CI-V / USB1), 38400 baud 8N1",
        "dispatcher": fn_ref(0xFFF067C5, main_funcs),
        "dsp_key_exchange": {
            "signatures": {"dv_dsp": "ICOM3393D", "if_dsp": "ICOM3393I"},
            "matcher": fn_ref(0xFFF061EB, main_funcs),
            "key_exchange": fn_ref(0xFFF06241, main_funcs),
            "handshake": "Host sends 0x00, c0 -> radio replies ~c0; host sends c1 -> radio replies 0xAA; 8 bytes -> 0xAA; key = c0 ^ c1; counter starts at 0x5D",
        },
        "controller_bridge_trigger": "FE 00 00 01 FD (record byte 0 = 1 -> boot_update_session 0x0800151A)",
        "commands": [
            {"cmd_hex": "0x00", "target": "Main CPU", "handler": fn_ref(0xFFF067C5, main_funcs), "description": "Main CPU firmware update (hands off to RAM loader)"},
            {"cmd_hex": "0x01", "target": "Sub CPU", "handler": fn_ref(0xFFF05F65, main_funcs), "description": "Bridge SCI2 to Sub CPU link; watches for RESET/EXIT/ERROR (EXIT pulses PH7 210 ms)"},
            {"cmd_hex": "0x02", "target": "Controller CPU", "handler": fn_ref(0xFFF06096, main_funcs), "description": "Send FE 00 00 01 FD to controller and bridge SCI2 to SCI1 until RESET/EXIT/ERROR"},
            {"cmd_hex": "0x03", "target": "DV DSP", "handler": fn_ref(0xFFF063A0, main_funcs), "session_handler": fn_ref(0xFFF0661A, main_funcs), "description": "Update DV DSP (signature ICOM3393D) over framed/encoded FE..FD link"},
            {"cmd_hex": "0x04", "target": "IF DSP", "handler": fn_ref(0xFFF06567, main_funcs), "session_handler": fn_ref(0xFFF0661A, main_funcs), "description": "Update IF DSP (signature ICOM3393I) over framed/encoded FE..FD link"},
            {"cmd_hex": "0x05", "target": "Version query", "handler": fn_ref(0xFFF0667A, main_funcs), "description": "Return Main, Sub, Controller, IF DSP, and DV DSP version strings"},
            {"cmd_hex": "0x06", "target": "Reboot", "handler": fn_ref(0xFFF06025, main_funcs), "description": "Wait 2 seconds and force watchdog reset (never returns)"},
        ],
    }

    # ------------------------------------------------------------------
    # 6. Factory Adjustment / Calibration tables
    # ------------------------------------------------------------------
    adj_freqs = list(struct.unpack(f">{ADJ_FREQ_COUNT}I", mslice(ADDR_ADJ_FREQS, ADJ_FREQ_COUNT * 4)))
    adj_settling = list(struct.unpack(">7H", mslice(ADDR_ADJ_SETTLING, 14)))
    adj_page_bounds = list(struct.unpack(">12H", mslice(ADDR_ADJ_PAGE_BOUNDS, 24)))
    adj_routines_raw = struct.unpack(f">{ADJ_ROUTINE_COUNT}I", mslice(ADDR_ADJ_ROUTINES, ADJ_ROUTINE_COUNT * 4))
    adj_routines = [
        {
            "routine_type": i + 1,
            "routine_type_hex": f"0x{i + 1:02X}",
            "handler": fn_ref(ptr, main_funcs),
        }
        for i, ptr in enumerate(adj_routines_raw)
    ]

    val_ptrs: dict[int, int] = {}
    p = ADDR_ADJ_VAL_PTRS
    while True:
        item = main[p - MAIN_BASE]
        if item == 0xFF:
            break
        val_ptrs[item] = struct.unpack(">I", mslice(p + 4, 4))[0]
        p += 8

    ref_ptrs: dict[int, int] = {}
    p = ADDR_ADJ_REF_PTRS
    while True:
        item = main[p - MAIN_BASE]
        if item == 0xFF:
            break
        ref_ptrs[item] = struct.unpack(">I", mslice(p + 4, 4))[0]
        p += 8

    bias_ptrs = [
        {"item": 6 + i, "ram_addr": f"0x{ptr:04X}" if ptr else None}
        for i, ptr in enumerate(struct.unpack(">6I", mslice(ADDR_ADJ_BIAS_PTRS, 24)))
    ]

    preset_18603 = list(mslice(ADDR_ADJ_PRESET_18603, 4))
    preset_88fa = list(mslice(ADDR_ADJ_PRESET_88FA, 7))
    drive_scripts = {}
    for band_name, s_addr in ADDR_ADJ_DRIVE_SCRIPTS.items():
        raw = mslice(s_addr, 18)
        steps = []
        for s in range(6):
            act, row, col = raw[3 * s : 3 * s + 3]
            steps.append({
                "step": s,
                "action_hex": f"0x{act:02X}",
                "row": row,
                "col_or_flags_hex": f"0x{col:02X}",
            })
        drive_scripts[band_name] = {"addr": f"0x{s_addr:08X}", "raw_hex": raw.hex(" ").upper(), "steps": steps}

    setup_rows = []
    for r in range(ADJ_SETUP_ROW_COUNT):
        row_addr = ADDR_ADJ_SETUP_ROWS + r * 5
        b0, b1, b2, b3, b4 = mslice(row_addr, 5)
        fidx = b0 >> 2
        mode_idx = b1 >> 4
        settle_idx = b4 >> 4
        setup_rows.append({
            "row": r,
            "addr": f"0x{row_addr:08X}",
            "raw_hex": f"{b0:02X} {b1:02X} {b2:02X} {b3:02X} {b4:02X}",
            "freq_idx": fidx,
            "freq_hz": adj_freqs[fidx] if fidx < len(adj_freqs) else None,
            "mode_idx": mode_idx,
            "mode_name": INTERNAL_MODE_NAMES[mode_idx] if mode_idx < len(INTERNAL_MODE_NAMES) else f"mode_{mode_idx}",
            "arg_fff366b6": (b1 >> 2) & 0x3,
            "idx_fff97136": (b2 >> 6) & 0x3,
            "tx_drive_mode": (b2 >> 3) & 0x7,
            "preset_88fa_idx": b2 & 0x7,
            "val_88f4_mode": (b3 >> 6) & 0x3,
            "flag_88f5": bool((b3 >> 5) & 1),
            "force_bias_zero_88fb": bool((b3 >> 4) & 1),
            "flag_88f6": bool((b3 >> 3) & 1),
            "flag_da7b_b7": bool((b3 >> 2) & 1),
            "settle_idx": settle_idx,
            "settle_ticks": adj_settling[settle_idx] if settle_idx < len(adj_settling) else None,
            "arg_fff359a8": (b4 >> 2) & 0x3,
        })

    adj_items = []
    for i in range(ADJ_ITEM_COUNT):
        i_addr = ADDR_ADJ_ITEMS + i * 8
        sr, rt, ek, z, name_ptr = struct.unpack(">BBBBI", mslice(i_addr, 8))
        name = mcstr(name_ptr) or ""
        srow = setup_rows[sr] if sr < len(setup_rows) else None
        r_handler = adj_routines[rt - 1]["handler"] if 1 <= rt <= len(adj_routines) else None
        adj_items.append({
            "item": i,
            "addr": f"0x{i_addr:08X}",
            "name": name,
            "setup_row": sr,
            "freq_hz": srow["freq_hz"] if srow else None,
            "mode_name": srow["mode_name"] if srow else None,
            "routine_type": rt,
            "routine_type_hex": f"0x{rt:02X}",
            "routine_handler": r_handler,
            "edit_kind": ek,
            "cal_ram_ptr": f"0x{val_ptrs[i]:04X}" if i in val_ptrs else None,
            "power_ref_ram_ptr": f"0x{ref_ptrs[i]:04X}" if i in ref_ptrs else None,
        })

    cal_defaults = mslice(ADDR_ADJ_DEFAULTS, ADJ_CAL_SIZE)
    factory_adjustment = {
        "entry_civ": "FE FE 88 E0 1A E0 <'SX-3393 Adjust' (14 ASCII bytes)> FD",
        "entry_keys": "SPEED/PITCH + MIC/RF PWR with service input PORT1.2 grounded",
        "remote_commands": ["1A E0 (enter)", "1A E1 (leave)", "1A E2 (select item)", "1A E3 (execute)", "1A E4 (read status 0x2C1D)", "1A E5 (write value)"],
        "calibration_block": {
            "ram_base": "0xD455",
            "eeprom_base": "0x1FC00",
            "signature_eeprom": "0x1FFE0",
            "signature_text": "SX3393 V0.70-000",
            "size_bytes": ADJ_CAL_SIZE,
            "default_rom_addr": f"0x{ADDR_ADJ_DEFAULTS:08X}",
            "default_bytes_hex": cal_defaults.hex(" ").upper(),
        },
        "test_frequencies_hz": adj_freqs,
        "settling_ticks": adj_settling,
        "page_bounds": adj_page_bounds,
        "preset_fff97136": [f"0x{x:02X}" for x in preset_18603],
        "preset_fff97139": [f"0x{x:02X}" for x in preset_88fa],
        "bias_selector_fff9741f": list(mslice(ADDR_ADJ_BIAS_SEL, 6)),
        "bias_ptrs": bias_ptrs,
        "drive_scripts": drive_scripts,
        "routines": adj_routines,
        "setup_rows": setup_rows,
        "items": adj_items,
    }

    # ------------------------------------------------------------------
    # 7. Main CPU Power-on Key Combinations & Restart Reasons
    # ------------------------------------------------------------------
    main_cpu_service_modes = {
        "restart_reasons_d5b8": [
            {"code": 1, "meaning": "Enter factory adjustment mode (1A E0 or keys)"},
            {"code": 2, "meaning": "Reload adjustment data, settings, and VFO state from EEPROM (1A E1 leave adjust)"},
            {"code": 3, "meaning": "All reset (Set menu or CI-V 1A D0)"},
            {"code": 4, "meaning": "Emergency mode ON (region 0xAF1C b4, TUNER key or CI-V 1A D1 01)"},
            {"code": 5, "meaning": "Emergency mode OFF (region 0xAF1C b4, TUNER key or CI-V 1A D1 00)"},
            {"code": 6, "meaning": "Controller in boot/recovery state, link restarted (0xAAF7 = 1)"},
            {"code": 7, "meaning": "Controller recovered"},
            {"code": 8, "meaning": "Partial reset (Set menu)"},
        ],
        "power_on_key_combos": [
            {"keys": "SPEECH/LOCK + MPAD + SET", "bits": "0xB5B6.5, 0xB5B6.7, 0xB5B8.3", "condition": "Wake from standby (0xD613=1)", "action": "All reset", "handler": fn_ref(0xFFF1C2DF, main_funcs)},
            {"keys": "SPEECH/LOCK + P.AMP/ATT", "bits": "0xB5B6.5, 0xB5B7.0", "condition": "While locked & region flag 0xAF1C.0", "action": "Restore auto-repeater tables", "handler": fn_ref(0xFFF1C305, main_funcs)},
            {"keys": "TUNER", "bits": "0xB5B7.5", "condition": "Region flag 0xAF1C.4", "action": "Toggle Emergency mode (4.630 MHz)", "handler": fn_ref(0xFFF1C550, main_funcs)},
            {"keys": "SPEED/PITCH + MIC/RF PWR", "bits": "0xB5B7.1, 0xB5B7.4", "condition": "Service input PORT1.2 grounded", "action": "Factory adjustment mode (0xD5B7=1)", "handler": fn_ref(0xFFF1C350, main_funcs)},
            {"keys": "MIC/RF PWR + DR", "bits": "0xB5B7.4, 0xB5B8.5", "condition": "Service input PORT1.2 grounded & DV unit present", "action": "DV check mode (0xAAF5=1)", "handler": fn_ref(0xFFF1C383, main_funcs)},
            {"keys": "NOTCH + MPAD + PWR", "bits": "0xB5B8.6, 0xB5B6.7, 0xB5B6.6", "condition": "DV unit present", "action": "Repeater control for this session (0xE9E0.3)", "handler": fn_ref(0xFFF1C5D5, main_funcs)},
            {"keys": "SPEECH/LOCK + MIC/RF PWR + PWR", "bits": "0xB5B6.5, 0xB5B7.4, 0xB5B6.6", "condition": "DV unit present", "action": "Toggle DV voice-error display (0xC0D0.0)", "handler": fn_ref(0xFFF1C626, main_funcs)},
            {"keys": "SET + DR", "bits": "0xB5B8.3, 0xB5B8.5", "condition": "Wake from standby", "action": "Toggle digital carrier sense", "handler": fn_ref(0xFFF1C6B9, main_funcs)},
            {"keys": "DR + QUICK", "bits": "0xB5B8.5, 0xB5B8.2", "condition": "Wake from standby", "action": "Temporary USB serial set (0xAAF6=1)", "handler": fn_ref(0xFFF1C4F3, main_funcs)},
            {"keys": "MPAD + MIC/RF PWR + P.AMP/ATT + QUICK", "bits": "0xB5B6.7, 0xB5B7.4, 0xB5B7.0, 0xB5B8.2", "condition": "Exact 4 keys & MY1 = '   THGIRYPOC'", "action": "Hidden copyright screen 'ICOM INC. (C)2013' (0xD5B7=4)", "handler": fn_ref(0xFFF1C3DE, main_funcs)},
            {"keys": "AUTOTUNE/RX>CS + DR + PWR", "bits": "0xB5B8.1, 0xB5B8.5, 0xB5B6.6", "condition": "Wake from standby", "action": "Controller recovery start (0xAAF7=1)", "handler": fn_ref(0xFFF1C589, main_funcs)},
        ],
    }

    # ------------------------------------------------------------------
    # 8. Controller Front-Panel Service / Factory Test Mode
    # ------------------------------------------------------------------
    key_matrix_raw = cslice(ADDR_CTRL_KEY_MATRIX, 17)
    captions_raw = []
    for step in range(CTRL_TEST_STEP_COUNT):
        p0, p1, p2 = struct.unpack("<3I", cslice(ADDR_CTRL_TEST_CAPTIONS + step * 12, 12))
        captions_raw.append((ccstr(p0) or "", ccstr(p1) or "", ccstr(p2) or ""))

    key_matrix = []
    for step in range(17):
        b = key_matrix_raw[step]
        byte_off = b & 0x0F
        bit_idx = (b >> 4) & 0x0F
        key_matrix.append({
            "step": step,
            "key_name": captions_raw[step][2],
            "raw_byte": f"0x{b:02X}",
            "report_addr": f"0x{0x20001E32 + byte_off:08X}",
            "bit": bit_idx,
        })

    knob_enc_ptrs = struct.unpack("<2I", cslice(ADDR_CTRL_KNOB_ENC, 8))
    knob_pot_ptrs = struct.unpack("<2I", cslice(ADDR_CTRL_KNOB_POT, 8))

    # Per-step LED / contrast / backlight behavior verified in test_show_step (0x0806533C)
    test_steps = []
    for step, (l0, l1, l2) in enumerate(captions_raw):
        contrast, backlight, led_mask, led_brightness = 128, 128, 0x00, 0
        if step == 28:
            led_mask, led_brightness = 0x40, 255  # TX
        elif step == 29:
            led_mask, led_brightness = 0x80, 255  # RX
        elif step == 30:
            led_mask, led_brightness = 0x20, 255  # PBT
        elif step == 31:
            led_mask, led_brightness = 0x10, 255  # RIT
        elif step == 36:
            contrast = 0
        elif step == 37:
            contrast = 255
        elif step == 38:
            backlight = 0
        elif step == 39:
            backlight = 255
        elif step == 40:
            led_mask, led_brightness = 0xF0, 0
        elif step == 41:
            led_mask, led_brightness = 0xF0, 255

        if step <= 16:
            cat = "key_matrix"
            km = key_matrix[step]
            cond = f"Hold {km['key_name']} ({km['report_addr']} b{km['bit']}) alone for 2 timer counts"
        elif step == 17:
            cat = "dial_click"
            cond = "Press/engage dial-click switch (0x20001E35 b2)"
        elif step in (18, 19):
            cat = "main_dial"
            cond = f"Rotate main dial {'CW (+36)' if step == 18 else 'CCW (-36)'} counts on 0x20001E3B/3C"
        elif step in (20, 21):
            cat = "rf_sql_pot"
            cond = f"Turn RF/SQL knob (0x20001E41) {'to >= 0xFD (MAX)' if step == 20 else 'to < 3 (MIN)'}"
        elif step in (22, 23):
            cat = "af_pot"
            cond = f"Turn AF knob (0x20001E40) {'to >= 0xFD (MAX)' if step == 22 else 'to < 3 (MIN)'}"
        elif step in (24, 25):
            cat = "bank_encoder"
            cond = f"Turn BANK encoder (0x20001E3F) {'+5 clicks CW' if step == 24 else '-5 clicks CCW'}"
        elif step in (26, 27):
            cat = "mch_encoder"
            cond = f"Turn M-CH encoder (0x20001E3E) {'+5 clicks CW' if step == 26 else '-5 clicks CCW'}"
        elif 28 <= step <= 31:
            cat = "led_check"
            cond = "Visual check; MPAD next, XFC previous"
        elif 32 <= step <= 41:
            cat = "lcd_and_pwm"
            cond = "Visual LCD pattern / contrast / backlight / LED PWM check; MPAD next, XFC previous"
        elif 42 <= step <= 44:
            cat = "speaker_and_jack"
            if step == 42:
                cond = "Audio switch PE0/PE1 -> INT SP; MPAD advances only if PA8 jack detect LOW"
            else:
                cond = "Audio switch PE0/PE1 -> EXT SP / PHONES; MPAD advances only if PA8 jack detect HIGH"
        elif 45 <= step <= 54:
            cat = "mic_and_paddle"
            mic_conds = {
                45: "Key DOT (0x20001E35 b5) or MPAD skip",
                46: "Key DASH (0x20001E35 b4) or MPAD skip",
                47: "Press MIC UP (0x20001E36 b7) or MPAD skip",
                48: "Press MIC DOWN (0x20001E36 b6) or MPAD skip",
                49: "Verify AF OUT signal (PA11 HIGH required for MPAD advance)",
                50: "Verify SQL OUT signal (PE7 HIGH; PA11 HIGH required for MPAD advance)",
                51: "Detect HM-151 microphone (0x20001E35 b3) or MPAD skip",
                52: "Press HM-151 F-INP/ENT key (code 65 in 0x20001E43) or MPAD skip",
                53: "Press MIC PTT (0x20001E35 b1) or MPAD skip",
                54: "Verify MIC signal (PA11 HIGH required for MPAD advance)",
            }
            cond = mic_conds[step]
        else:
            cat = "touch_cal_handoff"
            cond = "Press MPAD -> step 56 enters mode 4 (touch-screen calibration)"

        test_steps.append({
            "step": step,
            "category": cat,
            "line0": l0,
            "line1": l1,
            "line2": l2,
            "contrast": contrast,
            "backlight": backlight,
            "led_mask": f"0x{led_mask:02X}",
            "led_brightness": led_brightness,
            "pass_condition": cond,
        })

    controller_service_mode = {
        "power_on_modes": [
            {"mode": 0, "keys": "None of the special combinations", "action": "Normal operation"},
            {"mode": 1, "keys": "MPAD + XFC + DR + QUICK, AF knob 0x20-0x40, RF/SQL knob 0xC0-0xE0", "action": "Identification beacon: sends 'ICOM INC. (C)2013' (record 0x50) every 0.5 s"},
            {"mode": 4, "keys": "MIC/RF PWR + QUICK (or Main CPU record byte 0 = 2, or test step 56)", "action": "Touch-screen 4-corner calibration, saved to flash 0x080BF800"},
            {"mode": 5, "keys": "CLEAR + NOTCH", "action": "Factory test starting at step 0 (keys)"},
            {"mode": 6, "keys": "CLEAR + NOTCH + NB", "action": "Factory test starting at step 17 (knobs & dial)"},
            {"mode": 7, "keys": "CLEAR + NOTCH + P.AMP/ATT", "action": "Factory test starting at step 32 (LCD & PWM)"},
            {"mode": 8, "keys": "CLEAR + NOTCH + MENU", "action": "Factory test starting at step 42 (speakers & microphone)"},
        ],
        "usart3_link": {
            "baud": 38400,
            "format": "8N1",
            "frame": "FE <offset> <data...> FD",
            "escaping": "Data bytes 0xFD..0xFF escaped as FF followed by (byte - 0xF0), i.e. 0D..0F",
            "main_to_ctrl": "2-byte big-endian offset + data into 952-byte display record at 0x200017B4; first byte F0=full report request, F1=ACK, F2=NOP, F8=set 0x20001F8C b7",
            "ctrl_to_main": "1-byte offset + changed slice of 32-byte report at 0x20001E24; F1=ACK F0; 0x50=mode-1 beacon; report byte 0 repeated every 0.1 s",
        },
        "touch_calibration": {
            "flash_addr": "0x080BF800",
            "trigger_record_byte0": 2,
            "check_handler": fn_ref(0x080647F6, ctrl_funcs),
        },
        "handlers": {
            "app_hardware_init": fn_ref(0x08064390, ctrl_funcs),
            "detect_power_on_key_combo": fn_ref(0x0806442C, ctrl_funcs),
            "check_enter_update_command": fn_ref(0x080647CE, ctrl_funcs),
            "factory_test_main": fn_ref(0x08064C28, ctrl_funcs),
            "factory_test_keys_and_knobs": fn_ref(0x08064DA4, ctrl_funcs),
            "factory_test_speakers": fn_ref(0x08064E9C, ctrl_funcs),
            "factory_test_microphone": fn_ref(0x08064F6A, ctrl_funcs),
            "test_show_step": fn_ref(0x0806533C, ctrl_funcs),
        },
        "key_matrix_addr": f"0x{ADDR_CTRL_KEY_MATRIX:08X}",
        "key_matrix": key_matrix,
        "knob_tables": {
            "encoders_addr": f"0x{ADDR_CTRL_KNOB_ENC:08X}",
            "bank_ram_addr": f"0x{knob_enc_ptrs[0]:08X}",
            "mch_ram_addr": f"0x{knob_enc_ptrs[1]:08X}",
            "pots_addr": f"0x{ADDR_CTRL_KNOB_POT:08X}",
            "rf_sql_ram_addr": f"0x{knob_pot_ptrs[0]:08X}",
            "af_ram_addr": f"0x{knob_pot_ptrs[1]:08X}",
        },
        "test_captions_addr": f"0x{ADDR_CTRL_TEST_CAPTIONS:08X}",
        "test_steps": test_steps,
    }

    return {
        "metadata": {
            "generator": "scripts/dump_civ_tables.py",
            "main_fw": {
                "path": "extracted/04_main_fw.bin",
                "size_bytes": len(main),
                "sha256": sha256_bytes(main),
                "base_addr": f"0x{MAIN_BASE:08X}",
                "endianness": "big",
                "firmware_version": mslice(ADDR_FW_VERSION, 8).decode("ascii"),
                "clone_firmware_tag": mslice(ADDR_FW_TAG, 8).decode("ascii"),
            },
            "controller_fw": {
                "path": "extracted/05_controller_fw.bin",
                "size_bytes": len(ctrl),
                "sha256": sha256_bytes(ctrl),
                "base_addr": f"0x{CTRL_BASE:08X}",
                "mcu": "STM32F101VF",
                "endianness": "little",
            },
            "counts": {
                "civ_command_slots": len(civ_commands),
                "civ_implemented_commands": sum(1 for c in civ_commands if c["implemented"]),
                "civ_descriptors": len(descriptors),
                "civ_1a05_items": len(items_1a05),
                "clone_commands": len(clone_commands),
                "update_service_commands": len(update_service["commands"]),
                "factory_adjustment_items": len(adj_items),
                "factory_adjustment_routines": len(adj_routines),
                "factory_adjustment_frequencies": len(adj_freqs),
                "factory_adjustment_setup_rows": len(setup_rows),
                "controller_test_steps": len(test_steps),
                "controller_test_keys": len(key_matrix),
            },
        },
        "civ_bus": {
            "baud_table_addr": f"0x{ADDR_CIV_BAUD_TABLE:08X}",
            "baud_table": baud_table,
            "mode_map_addr": f"0x{ADDR_MODE_MAP:08X}",
            "mode_map": mode_map,
            "mode_reverse_map_addr": f"0x{ADDR_MODE_REV_MAP:08X}",
            "mode_reverse_map": mode_reverse_map,
            "ctcss_table_addr": f"0x{ADDR_CTCSS_TABLE:08X}",
            "ctcss_tones_tenths_hz": ctcss_tones,
            "dtcs_table_addr": f"0x{ADDR_DTCS_TABLE:08X}",
            "dtcs_codes": dtcs_codes,
            "special_strings": {
                "dv_check": {"addr": f"0x{ADDR_STR_DV_CHECK:08X}", "text": mslice(ADDR_STR_DV_CHECK, 16).decode("ascii")},
                "adjust": {"addr": f"0x{ADDR_STR_ADJUST:08X}", "text": mslice(ADDR_STR_ADJUST, 14).decode("ascii")},
            },
            "unimplemented_commands": ["0x12", "0x1D", "0x22", "0x23", "0x24", "0x27", "0x28"],
        },
        "civ_commands": civ_commands,
        "civ_1a05_settings": {
            "table_addr": f"0x{ADDR_CIV_1A05_MAP:08X}",
            "group_tables": {
                "0": {"addr": f"0x{ADDR_GROUP0_TABLE:08X}", "stride": 32, "description": "Quick-menu levels"},
                "1": {"addr": f"0x{ADDR_GROUP1_TABLE:08X}", "stride": 32, "description": "Standard set-mode items"},
                "2": {"addr": f"0x{ADDR_GROUP2_TABLE:08X}", "stride": 36, "description": "Text, offset, and own-position items"},
            },
            "encoding_types": {str(k): v for k, v in CIV_1A05_ENCODINGS.items()},
            "items": items_1a05,
        },
        "clone_protocol": clone_protocol,
        "update_service": update_service,
        "factory_adjustment": factory_adjustment,
        "main_cpu_service_modes": main_cpu_service_modes,
        "controller_service_mode": controller_service_mode,
    }


def _md_esc(s: str) -> str:
    return s.replace("|", "\\|").replace("\r", "").replace("\n", " ")


def _fmt_fn(ref: dict[str, Any] | None) -> str:
    if not ref:
        return "-"
    return f"`{ref['name']}` (`{ref['addr']}`)"


def render_markdown(data: dict[str, Any]) -> str:
    lines: list[str] = []
    add = lines.append

    meta = data["metadata"]
    add("# ICOM IC-7100 Complete CI-V, Factory Adjustment & Service Mode Reference")
    add("")
    add(
        f"Comprehensive binary-verified reference for the ICOM IC-7100 (internal model **SX-3393**, "
        f"Main CPU firmware **`{meta['main_fw']['firmware_version']}`** / Release E5, "
        f"clone tag **`{meta['main_fw']['clone_firmware_tag']}`** at `0xFFF9B480`) covering:"
    )
    add("1. CI-V Serial Bus, Auto-Baud, Collision Arbitration & Unsolicited Transceive Queues")
    add("2. Complete CI-V Command & Subcommand Matrix (`0x00`–`0x28`, all 136 active descriptors)")
    add("3. Complete `1A 05` Set-Mode Item Table (`0001`–`0221`, all 221 items)")
    add("4. Undocumented Service CI-V Commands (`1A D0`–`D3`, `1A E0`–`E5`), Serial Cloning (`E0`–`E8` / `.icf`), and Firmware Update Service (`00`–`06`)")
    add("5. Main CPU Factory Adjustment & Calibration System (all 109 items, 32 routines, 22 test frequencies, 147 setup rows, 248-byte calibration block)")
    add("6. Main CPU & Controller Front-Panel Service / Factory Test Modes (all power-on key combos, all 56 test steps, key matrix, LED/PWM/audio/mic checks, touch calibration, and USART3 link)")
    add("")
    add(
        "> **Reproducible machine-readable data:** All tables in this guide are extracted directly from "
        f"`extracted/04_main_fw.bin` (RX610 Big-Endian, base `0xFFF00000`, SHA-256 `{meta['main_fw']['sha256'][:16]}...`) "
        f"and `extracted/05_controller_fw.bin` (STM32F101VF Little-Endian, base `0x08000000`, SHA-256 `{meta['controller_fw']['sha256'][:16]}...`) "
        "by `scripts/dump_civ_tables.py` into `Rev Eng/guides/civ_command_table.json`. Every handler address is cross-linked "
        "to verified function names in `Rev Eng/main_cpu/*.md` and `Rev Eng/controller_cpu/*.md` (0 unresolved links)."
    )
    add("")
    add("## Table of Contents")
    add("- [1. CI-V Bus, Physical Layer & Dispatch](#1-ci-v-bus-physical-layer--dispatch)")
    add("- [2. Complete CI-V Command & Subcommand Matrix (0x00–0x28)](#2-complete-ci-v-command--subcommand-matrix-0x000x28)")
    add("- [3. Complete 1A 05 Set-Mode Item Table (0001–0221)](#3-complete-1a-05-set-mode-item-table-00010221)")
    add("- [4. Undocumented CI-V Commands, Cloning (E0–E8) & Update Service (00–06)](#4-undocumented-ci-v-commands-cloning-e0e8--update-service-0006)")
    add("- [5. Main CPU Factory Adjustment & Calibration Reference](#5-main-cpu-factory-adjustment--calibration-reference)")
    add("- [6. Main CPU & Controller Front-Panel Service / Factory Test Modes](#6-main-cpu--controller-front-panel-service--factory-test-modes)")
    add("")

    # Section 1
    add("## 1. CI-V Bus, Physical Layer & Dispatch")
    add("")
    add("### 1.1 Physical Port, Framing & Baud Table (`0xFFF8826A`)")
    add("")
    add("- **Peripheral:** Main CPU RX610 **SCI2** (`0x88250`–`0x88257`), shared between the rear 3.5 mm CI-V REMOTE jack and USB1 virtual COM port. Frame format: `FE FE <to> <from> <cmd> [<subcmd>] [<data...>] FD`.")
    add("- **Default transceiver address:** `0x88` (RAM `0xC31D` / EEPROM `0x1CD6A`, configurable `0x01`–`0xDF`). Broadcast/transceive destination: `0x00`. Reply OK: `FE FE <from> <own> FB FD`; reply NG: `FE FE <from> <own> FA FD`.")
    add("- **Auto-baud (`C31C = 5`):** Starts at 9600 bps with `0x8A3B` bit 7 clear; IRQ2 on `PORT1.2` measures start-bit pulse width against TPU2 using the timing thresholds in `0xFFF8826A` and applies the matching `SMR.CKS` / `BRR` via `civ_apply_baud` (`0xFFF06DD6`).")
    add("- **Echo & Collision Arbitration (`0x8A3B`, `civ_port_task` `0xFFF06F87`):** Half-duplex wired-OR bus. Every transmitted byte is echoed back to the SCI2 RX ISR, which clocks out the next byte. A byte mismatch triggers a `0xFC` collision jam (state `4`), followed by a random quiet-wait backoff (`civ_restart_quiet_wait` `0xFFF07097`: 9–20 ticks normally, 36–47 ticks at 300 baud, or 5/20 ticks in short-wait mode) and retry.")
    add("")
    add("| Index | Baud (bps) | `SMR.CKS` | `BRR` | Auto-Baud Threshold (`u16` ticks) |")
    add("|---:|---:|---:|---:|---:|")
    for b in data["civ_bus"]["baud_table"]:
        add(f"| {b['index']} | {b['baud']} | {b['smr_cks']} | `{b['brr_hex']}` ({b['brr']}) | {b['auto_baud_ticks']} |")
    add("")
    add("### 1.2 Unsolicited Broadcast & Output Queues (`0x8A3C`, `0x8A3D`, `0x8A3E`)")
    add("")
    add("When the bus is idle (`0x8A3B == 0`) and broadcasts are not suppressed (`0x8ABF` bit 7 clear via `civ_suppress_broadcast` `0xFFF06EBE`), `civ_send_next` (`0xFFF070F8`) drains pending unsolicited messages in priority order:")
    add("- **Transceive broadcasts (`0xC31E = 1`, destination `0x00`):** `0x00` operating frequency (`0x8A3D` b6, `civ_queue_freq` `0xFFF06EED`) and `0x01` operating mode/filter (`0x8A3D` b7, `civ_queue_mode` `0xFFF06F1B`).")
    add("- **CI-V Output for ANT (`0xC432 = 1`, fixed destination `0x01`):** `1C 00` TX/RX state (`civ_queue_tx_state` `0xFFF06F2D`) and `1C 03` transmit frequency (`0x8A3D` b4, `civ_queue_tx_freq` `0xFFF06EFF`).")
    add("- **D-STAR Auto-Output (`20 00`/`01`/`02`, sent to last requester `0x8A43`):** enabled by `0x8A3C` b7 (RX call signs `20 00 01`), b6 (RX 20-char message `20 01 01`), b5 (RX status change `20 02 01`).")
    add("")
    add("### 1.3 Descriptor Table Architecture (`0xFFF7D3A8` & `0xFFF7D4E0`)")
    add("")
    add("Incoming frames (`0x89C1`..: `0x89C3` sender, `0x89C4` command, `0x89C5` subcommand/data) are dispatched by `0xFFF0BA9F`:")
    add("1. Command byte `0x00`–`0x26` indexes the 39-entry command map at `0xFFF7D3A8` (`{u8 first_desc_idx, u8 pad[3], u32 subcmd_list_ptr}`). Commands above `0x26` (such as `0x27`–`0x28` on newer Icom models) or slots with `first_desc_idx == 0` (`0x12`, `0x1D`, `0x22`, `0x23`, `0x24`) immediately return NG (`FA`).")
    add("2. If `subcmd_list_ptr != 0`, the byte list (terminated by `0xFD`) is scanned; a leading `0xFE` entry matches a bare command with no subcommand (e.g. `07`, `08`, `0E`, `0F`, `17`). The matched offset is added to `first_desc_idx` to index the 137-entry descriptor table at `0xFFF7D4E0` (`16 bytes/entry`: `{u32 flags, u32 set_handler, u32 read_builder, u32 read_precheck}`).")
    add("3. **Read vs. Write selection:** If `data_len == read_data_len` and `read_builder != 0`, the dispatcher runs `read_precheck` (if present) and then `read_builder`. Otherwise, if `set_handler != 0` and `min_write_len <= data_len <= max_write_len`, it runs `set_handler` and replies `FB` (return 0) or `FA` (return 2; transceive commands `00`/`01` suppress reply).")
    add("")
    add("**Descriptor Flag Bitfields (`flags`, `u32`):**")
    add("")
    add("| Bit(s) | Code | Meaning |")
    add("|---|---|---|")
    add("| b31 | `N` | Allowed in normal operating mode (`0xD5B7 == 0`) |")
    add("| b30 | `A` | Allowed in factory adjustment mode (`0xD5B7 == 1`) |")
    add("| b29 | `T` | Allowed while antenna tuner is actively tuning |")
    add("| b28 | `S` | Allowed in standby CI-V listening state (`0xAAF8 == 3`) |")
    add("| b27 | `D` | Refused in DR mode while SD card is busy |")
    add("| b26 | `B` | Refused while SD card is busy (`0xFFF68CB4`) |")
    add("| b25 | `C` | Refused in blocking SD states (`0xFFF68CCA`); closes open popups/windows after OK |")
    add("| b24–23 | `r` | Expected data length for a **read** request (`0`–`3` bytes) |")
    add("| b22–18 | `w_min` | Minimum data length for a **write** request (`0`–`31` bytes) |")
    add("| b17–11 | `w_max` | Maximum data length for a **write** request (`0`–`127` bytes) |")
    add("")
    add("### 1.4 Common Payload Encodings")
    add("")
    add("- **Frequency (5 BCD bytes, LSB-first):** e.g. `14.100000 MHz` -> `00 00 10 14 00`. Parsed by `civ_parse_freq` (`0xFFF07324`). Missing high bytes on `05`/`25` are filled from the current frequency (or `0` on `00` / blank channel).")
    add("- **Mode Codes (`0xFFF98187` forward, `0xFFF98151` reverse):**")
    add("")
    add("| Internal Index | Mode Name | CI-V Byte |")
    add("|---:|---|---:|")
    for m in data["civ_bus"]["mode_map"]:
        add(f"| {m['internal_mode']} | {m['name']} | `{m['civ_mode_hex']}` |")
    add("")
    add("- **Levels & Meters (`14 xx`, `15 xx`):** 2 big-endian BCD bytes `00 00`–`02 55` (0–255). Scaled via `civ_scale_from_255` (`0xFFF072F3`) / `civ_scale_to_255` (`0xFFF0730B`).")
    add("- **CTCSS Tones (`1B 00`/`01`, table `0xFFF885F6`, 50 tones):** 3 BCD bytes `00 XX YY` in 0.1 Hz units (`67.0` Hz = `00 06 70` through `254.1` Hz = `00 25 41`).")
    add("- **DTCS Codes (`1B 02`, table `0xFFF8867C`, 104 codes):** 1 polarity byte (high nibble TX 0=N/1=R, low nibble RX 0=N/1=R) + 2 BCD bytes encoding the 3-digit octal code (`023`–`754`).")
    add("- **Duplex Offset (`0C`/`0D`, `1A 00`/`01`):** 3 BCD bytes LSB-first in 100 Hz units.")
    add("- **47-Byte Operating Record (`1A 00` offsets 4..50 & 51..97; `1A 01` after band+reg):** `[0..4]` freq, `[5..6]` mode+filter(1–3), `[7]` data mode 0/1, `[8]` hi=duplex(0–2) lo=tone(0–3), `[9]` hi=DSQL(0–2), `[10..12]` repeater tone, `[13..15]` TSQL tone, `[16..18]` DTCS pol+code, `[19]` CSQL 0–99, `[20..22]` duplex offset, `[23..30]` UR, `[31..38]` R1, `[39..46]` R2 (if R1 ends in `G`, R2 must be blank). `1A 00` full write is 114 bytes: `bank(1) + ch(2 BCD 0001-0109) + split/sel(1; 0xFF erases ch 1-99) + RX_rec(47) + TX_rec(47) + name(16)`.")
    add("")

    # Section 2
    add("## 2. Complete CI-V Command & Subcommand Matrix (0x00–0x28)")
    add("")
    add("Unimplemented command slots returning immediate NG (`FA`): **`0x12`**, **`0x1D`**, **`0x22`**, **`0x23`**, **`0x24`** (mapped to sentinel descriptor 0), plus **`0x27`** and **`0x28`** (above command map upper bound `0x26`).")
    add("")
    add("| # | Cmd | Sub | Flags | R len | W len | Set Handler | Read Builder | Read Precheck | Description |")
    add("|---:|---|---|---|---|---|---|---|---|---|")
    for cmd in data["civ_commands"]:
        if not cmd["implemented"]:
            add(f"| 0 | `{cmd['cmd_hex']}` | - | - | - | - | - | - | - | *Unimplemented (sentinel descriptor 0 -> NG `FA`)* |")
            continue
        for e in cmd["entries"]:
            sub = f"`{e['subcmd_hex']}`" if e["subcmd_hex"] else "-"
            if e["subcmd_hex"] == "0xFE":
                sub = "`-` (`0xFE`)"
            fl = e["flags"]
            rlen = str(fl["read_data_len"]) if e["supports_read"] else "-"
            if e["supports_write"]:
                wlen = str(fl["min_write_len"]) if fl["min_write_len"] == fl["max_write_len"] else f"{fl['min_write_len']}–{fl['max_write_len']}"
            else:
                wlen = "-"
            add(
                f"| {e['desc_idx']} | `{e['cmd_hex']}` | {sub} | `{fl['code']}` | {rlen} | {wlen} | "
                f"{_fmt_fn(e['set_handler'])} | {_fmt_fn(e['read_builder'])} | {_fmt_fn(e['read_precheck'])} | "
                f"{_md_esc(e['description'])} |"
            )
    add("| - | `0x27`–`0x28` | - | - | - | - | - | - | - | *Above table bound (`> 0x26`) -> NG `FA` (no spectrum scope / voice TX CI-V in IC-7100)* |")
    add("")

    # Section 3
    add("## 3. Complete `1A 05` Set-Mode Item Table (`0001`–`0221`)")
    add("")
    add("Command `1A 05 <hi_bcd> <lo_bcd> [<value...>]` looks up the 4-digit BCD item (`0001`–`0221`) via `civ_1A_05_lookup` (`0xFFF08C88`) in the 221-entry table at `0xFFF88282` (`{u8 encoding_type, u8 group, u16 group_index}`). Items hidden for the radio's region or requiring an absent DV unit (`0xE9DF == 0`) return NG (`FA`).")
    add("- **Group 0 (`0xFFF87280`, 32 B/entry):** 10 quick-menu level items (`civ_1A_05_write_group0` `0xFFF08D70`).")
    add("- **Group 1 (`0xFFF81D1C`, 32 B/entry):** 205 standard set-mode items (`civ_1A_05_write_group1` `0xFFF0911D`); menu captions come from controller flash `0x080559A4` (stride 32 B; narrow-zero glyph `0x0F` normalized to `0`). Items `0217`–`0220` have empty set-menu captions in flash because they belong to quick-menu / display options (`Weather Alert`, `Memory Name Display`, `Display Type`, `Compass Direction`).")
    add("- **Group 2 (`0xFFF85B58`, 36 B/entry):** 6 composite offset/text/position items (`civ_1A_05_write_group2` `0xFFF08DD6`).")
    add("")
    add("### 3.1 `1A 05` Encoding Types (`0`–`14`)")
    add("")
    add("| Type | Encoding & Wire Format |")
    add("|---:|---|")
    for k, v in data["civ_1a05_settings"]["encoding_types"].items():
        add(f"| {k} | {_md_esc(v)} |")
    add("")
    add("### 3.2 All 221 `1A 05` Items")
    add("")
    add("| Item | Grp | Type | RAM | Min..Max | Default | Apply Callback | Menu Name / Description |")
    add("|---|---:|---:|---|---|---:|---|---|")
    for it in data["civ_1a05_settings"]["items"]:
        ram = f"`{it['ram_addr']}`" if it["ram_addr"] else "-"
        rng = f"{it['min']}..{it['max']}" if it["min"] is not None and it["max"] is not None else "-"
        dfn = str(it["default"]) if it["default"] is not None else "-"
        enc_short = it["encoding_name"].split(" ")[0]
        name_str = _md_esc(it["name"])
        if it.get("note"):
            name_str += f" *({_md_esc(it['note'])})*"
        add(f"| `{it['item_bcd']}` | {it['group']} | `{it['encoding_type']}` ({enc_short}) | {ram} | {rng} | {dfn} | {_fmt_fn(it['apply_fn'])} | {name_str} |")
    add("")

    # Section 4
    add("## 4. Undocumented CI-V Commands, Cloning (`E0`–`E8`) & Update Service (`00`–`06`)")
    add("")
    add("### 4.1 Undocumented & Factory Service CI-V Commands (`1A D0`–`D3`, `1A E0`–`E5`)")
    add("")
    add("| Command | Flags | Payload | Handler | Behavior & Constraints |")
    add("|---|---|---|---|---|")
    add("| `1A D0` | `NC` | 0 bytes | `civ_1A_D0_request_mode3` (`0xFFF09BBD`) | Calls `request_restart(3)` (`0xFFF1CF2E`), triggering a full **All Reset** (`0xD5B8 = 3`). |")
    add("| `1A D1` | `NC` | 1 byte (`00`/`01`) | `civ_1A_D1_request_mode45` (`0xFFF09BC6`) | Gated on region bit `0xAF1C` b4: `00` requests restart mode `5` (Emergency OFF); `01` requests mode `4` (Emergency ON). |")
    add("| `1A D2` | `N` | 16 bytes ASCII | `civ_1A_D2_enter_dv_check` (`0xFFF09BED`) | Compares payload with `SX-3393 DV Check` (`0xFFF98169`); if DV unit present (`0xE9DF`), sets `0xAAF5 = 1` (DV Check mode). |")
    add("| `1A D3` | `N` | 0 bytes | `civ_1A_D3_tuner_cmd` (`0xFFF09C29`) | Always returns NG (`2`) in IC-7100 because `0x8912` b1 is cleared in `power_up_init` and never set; if set & `0x893A == 0`, queues 6-byte serial-tuner frame `C0 F2 F0 00 00 AB`. |")
    add("| `1A E0` | `NC` | 14 bytes ASCII | `civ_1A_E0_enter_adjust` (`0xFFF09C4D`) | Compares payload with `SX-3393 Adjust` (`0xFFF98179`); on match calls `request_restart(1)` to enter **Factory Adjustment mode** (`0xD5B7 = 1`). |")
    add("| `1A E1` | `AC` | 0 bytes | `civ_1A_E1_leave_adjust` (`0xFFF09C73`) | Adjust mode only. When no step is running (`0x2C16 == 0`), calls `request_restart(2)` to reload EEPROM and return to normal mode. |")
    add("| `1A E2` | `A` | 1–2 BCD bytes | `civ_1A_E2_select_adjust_item` (`0xFFF09C87`) | Adjust mode only. Selects adjustment item `0`–`108` via `0xFFF03751`. |")
    add("| `1A E3` | `A` | 0 bytes | `civ_1A_E3_adjust_execute` (`0xFFF09CB5`) | Adjust mode only. Starts the automatic alignment routine for the selected item via `0xFFF03794`. |")
    add("| `1A E4` | `A` | 0 bytes (read) | `civ_read_1A_E4_adjust_status` (`0xFFF0B653`) | Adjust mode only. Returns current adjustment status/result byte `0x2C1D`. |")
    add("| `1A E5` | `A` | 2–4 BCD bytes | `civ_1A_E5_write_adjust_value` (`0xFFF09CC7`) | Adjust mode only. 1B BCD index + 1–3B BCD value (`0`–`65535`) written via `0xFFF037BC(index, value)`. |")
    add("")

    cp = data["clone_protocol"]
    add("### 4.2 Serial Cloning Protocol (`E0`–`E8`) & `.icf` SD Files")
    add("")
    add(f"- **Transport:** SCI2 at 9600 or 38400 bps (`E8 00 00 02 01` switches to 38400 bps). Frame format: `{cp['frame_format']}`.")
    add(f"- **Identification & Integrity:** Model bytes `{cp['model_id_bytes']}`, clone format signature `{cp['clone_format_mark']}` (EEPROM `0x1E390`), firmware tag `{cp['firmware_tag']}` (`{cp['firmware_tag_addr']}`), MD5 prefix `{cp['md5_prefix_hex']}` (`{cp['md5_prefix_addr']}`), copyright marker `{cp['copyright_str']}` (`0xFFF98242`).")
    add(f"- **Core Engine:** Validator {_fmt_fn(cp['validator'])}, executor {_fmt_fn(cp['executor'])}, frame builder {_fmt_fn(cp['frame_builder'])}. Lengths at `0xFFF9824B`, condition bitmasks at `0xFFF9825D`.")
    add("")
    add("| Cmd | Min Len | Max Len | Cond Mask | RX Handler | TX Builder | Function |")
    add("|---|---:|---:|---|---|---|---|")
    for c in cp["commands"]:
        add(f"| `{c['cmd_hex']}` | {c['min_len']} | {c['max_len']} | `{c['condition_mask']}` | {_fmt_fn(c['rx_handler'])} | {_fmt_fn(c['tx_builder'])} | {_md_esc(c['description'])} |")
    add("")
    add("**Non-Volatile Address Ranges & SD `.icf` Load Filters:**")
    add("")
    add("| Table | ROM Address | Included NV Ranges (inclusive) |")
    add("|---|---|---|")
    def _fmt_ranges(rs: list[dict[str, str]]) -> str:
        return ", ".join(f"`{r['start']}`–`{r['end']}`" for r in rs)
    add(f"| Clone All (PC / normal) | `{cp['nv_ranges']['clone_all']['addr']}` | {_fmt_ranges(cp['nv_ranges']['clone_all']['ranges'])} |")
    add(f"| Clone Alt (radio-to-radio master, skips `0x1CD33`) | `{cp['nv_ranges']['clone_alt']['addr']}` | {_fmt_ranges(cp['nv_ranges']['clone_alt']['ranges'])} |")
    for flt in cp["nv_ranges"]["sd_load_filters"]:
        add(f"| SD Filter {flt['index']}: {flt['name']} | `{flt['table_addr']}` | {_fmt_ranges(flt['ranges'])} |")
    add("")
    add("- **`.icf` Header (`icf_build_header` `0xFFF0DA4A`):** `33930001`, `#Comment=<16 chars>`, `#MapRev=1|2` (`2 - C433`), `#EtcData=<8 hex>` (packs region/options `AF1A`–`AF1D` with popcount mod 8 check in bits 6, 3, 0 via `icf_etcdata_build` `0xFFF0D8E7`), followed by 32-byte-aligned ASCII-hex lines and trailing `#CD=<MD5>` digest.")
    add("")

    us = data["update_service"]
    add("### 4.3 Firmware Update Service (`00`–`06`)")
    add("")
    add(f"- **Port & Dispatcher:** {us['port']}; main loop {_fmt_fn(us['dispatcher'])}.")
    add(f"- **DSP Update Handshake ({_fmt_fn(us['dsp_key_exchange']['matcher'])}, {_fmt_fn(us['dsp_key_exchange']['key_exchange'])}):** Radio watches for 9-byte ASCII signature `{us['dsp_key_exchange']['signatures']['dv_dsp']}` (DV DSP) or `{us['dsp_key_exchange']['signatures']['if_dsp']}` (IF DSP) and replies `0x55`. Then: {us['dsp_key_exchange']['handshake']}. Encoded `FE..FD` packets are buffered at `0xD6C0`: packet `00` = page write, `01` = expected checksum, `0F` = finish & reset (`0F <nonzero>` on DV DSP clears `0x8C289` FWEPROR to 0 before watchdog reset so `cold_start` re-enters update/recovery mode `0xAAF7 = 1`; on IF DSP it pulses `P9.2` low 260 ms to restart only the IF DSP).")
    add(f"- **Controller Bridge Trigger:** `{us['controller_bridge_trigger']}`.")
    add("")
    add("| Cmd | Target | Handler | Description |")
    add("|---|---|---|---|")
    for c in us["commands"]:
        add(f"| `{c['cmd_hex']}` | {c['target']} | {_fmt_fn(c['handler'])} | {_md_esc(c['description'])} |")
    add("")

    # Section 5
    fa = data["factory_adjustment"]
    add("## 5. Main CPU Factory Adjustment & Calibration Reference")
    add("")
    add("### 5.1 Entry, Remote Test-Rig Protocol & State Machine")
    add("")
    add(f"- **Front-panel entry:** Hold **`{fa['entry_keys']}`** on wake from standby (`combo_adjustment_mode` `0xFFF1C350`, sets `0xD5B7 = 1`).")
    add(f"- **CI-V test-rig entry:** Send `{fa['entry_civ']}` -> radio restarts into adjustment mode (`0xD5B8 = 1`) and loads temporary operating defaults without touching user memories.")
    add("- **Remote workflow:** `1A E2 <item_bcd>` selects item `0`–`108` -> `1A E3` triggers the automatic routine (or `1A E5 <idx> <val>` writes a manual trim) -> poll `1A E4` for status byte `0x2C1D` (`1` = OK, saved to EEPROM `0x1FC00`, auto-advances with beep `0x11`; `2` = NG, reloads EEPROM, beep `0x10`) -> `1A E1` exits adjustment mode (`0xD5B8 = 2`).")
    add("- **State machine (`0x2C10` struct, `adj_run_step` `0xFFF04789`):** `Idle` -> `Settle` (1 ms TPU1 up-counter `0x36EE` waits for `0x2C1A` ms from table `0xFFF8824C`: `" + ", ".join(f"{x} ms" for x in fa["settling_ticks"]) + "`) -> `Step` (calls `0xFFF7CFA8[routine_type - 1](step)`), which advances `setup_row + 1`, repeats the step, or finishes with `1` (OK) / `2` (NG).")
    add("- **Page bounds (`0xFFF88234`, 11 pages):** `" + ", ".join(str(x) for x in fa["page_bounds"][1:]) + "`.")
    add("")
    add("### 5.2 Calibration Block Layout (RAM `0xD455`, EEPROM `0x1FC00`, 248 Bytes)")
    add("")
    add("Defaults live in ROM at `0xFFF96FF6` (248 bytes); validity signature `SX3393 V0.70-000` is stored at EEPROM `0x1FFE0`.")
    add("")
    add("| RAM Address | EEPROM Offset | Size | Calibration Parameter | Items |")
    add("|---|---|---:|---|---|")
    cal_map = [
        ("`0xD455`–`0xD456`", "`0x1FC00`", "2", "13.8 V supply ADC reference reading", "1"),
        ("`0xD457`–`0xD458`", "`0x1FC02`", "2", "Idle drain current baseline reading", "1"),
        ("`0xD459`–`0xD45B`", "`0x1FC04`", "3", "Target drain currents: HF (`D459`), V/UHF (`D45A`), Driver (`D45B`)", "2–4"),
        ("`0xD45C`–`0xD45F`", "`0x1FC07`", "4", "PA/Driver bias DACs: HFID1V (`D45C`), VUID1V (`D45D`), HFID2V (`D45E`), DIDV (`D45F`)", "6, 7, 9, 11"),
        ("`0xD461`–`0xD467`", "`0x1FC0C`", "7", "TX Total Gain: HF1 (`D461`), HF2 (`D462`), HF3 (`D463`), 50M (`D464`), 70M (`D465`), VHF (`D466`), UHF (`D467`)", "18–22, 55, 65"),
        ("`0xD46B`–`0xD46F`", "`0x1FC16`", "5", "TX Power Min drive: HF, 50M, 70M, VHF, UHF", "24, 32, 40, 57, 67"),
        ("`0xD470`–`0xD474`", "`0x1FC1B`", "5", "TX Power 10% drive: HF, 50M, 70M, VHF, UHF", "25, 33, 41, 58, 68"),
        ("`0xD475`–`0xD479`", "`0x1FC20`", "5", "TX Power 50% drive: HF, 50M, 70M, VHF, UHF", "27, 35, 43, 59, 69"),
        ("`0xD47A`–`0xD47E`", "`0x1FC25`", "5", "TX Power 100% drive: HF, 50M, 70M, VHF, UHF", "28, 36, 44, 60, 70"),
        ("`0xD47F`–`0xD4A6`", "`0x1FC2A`", "40", "20 x `u16` forward-power meter references (Min/10%/50%/100% x 5 bands, table `0xFFF7D248`)", "24–28, 32–36, 40–44, 57–60, 67–70"),
        ("`0xD4A7`–`0xD4A9`", "`0x1FC52`", "3", "TX Power Tuner drive: HF, 50M, 70M", "26, 34, 42"),
        ("`0xD4AA`–`0xD4AE`", "`0x1FC55`", "5", "POWER Down % limits: HF, 50M, 70M, VHF, UHF", "80–84"),
        ("`0xD4AF`–`0xD4B1`", "`0x1FC5A`", "3", "AM Carrier Ratio: HF, 50M, 70M", "30, 38, 46"),
        ("`0xD4B4`–`0xD4B7`", "`0x1FC5F`", "4", "ID-APC current limit points: HF, 70M, VHF, UHF", "13–16"),
        ("`0xD4B9`–`0xD4D0`", "`0x1FC64`", "24", "ALC meter points (`D4B9`..) and DRIVE ALC thresholds (`D4C9`..) per band group", "48, 49, 61, 71"),
        ("`0xD4D1`–`0xD4DC`", "`0x1FC7C`", "12", "DRIVE 4 x 3 table (scripts `0xFFF970EE`/`7100`/`7112`/`7124`)", "50, 51, 62, 72"),
        ("`0xD4DF`–`0xD506`", "`0x1FC8A`", "40", "SWR calibration records (4 x `u16`: fwd/ref matched & fwd/ref mismatched per band)", "52, 53, 63, 73"),
        ("`0xD507`", "`0x1FCB2`", "1", "REF OSC master oscillator trim", "75"),
        ("`0xD508`–`0xD509`", "`0x1FCB3`", "2", "VD-APC START (`D508`) and 75% (`D509`) voltage foldback thresholds", "77, 78"),
        ("`0xD50A`–`0xD50D`", "`0x1FCB5`", "4", "RX Total Gain: HF POFF, HF PON, VHF, UHF (IF DSP command `0x6B`)", "86, 87, 97, 103"),
        ("`0xD50E`–`0xD51F`", "`0x1FCB9`", "18", "Tuned BPF varactor DAC pairs (9 points: VHF1 L/M/H, VHF2 L/M/H, UHF L/M/H)", "90–95, 100–102"),
        ("`0xD520`", "`0x1FCCB`", "1", "RX IF Trap VHF null DAC", "96"),
        ("`0xD523`–`0xD53E`", "`0x1FCCE`", "28", "S-meter calibration points: HF (`D523`..), VHF (`D529`..), UHF (`D52F`..), WFM (`D533`..)", "88–89, 98–99, 104–108"),
        ("`0xD53F`–`0xD540`", "`0x1FCEA`", "2", "RX IFT peak DAC pair", "85"),
    ]
    for row in cal_map:
        add(f"| {row[0]} | {row[1]} | {row[2]} | {row[3]} | {row[4]} |")
    add("")
    add("### 5.3 Test Frequencies (`0xFFF7D028`, 22 Entries)")
    add("")
    add("| Idx | Frequency (Hz) | MHz | Idx | Frequency (Hz) | MHz |")
    add("|---:|---:|---:|---:|---:|---:|")
    freqs = fa["test_frequencies_hz"]
    for i in range(11):
        f1 = freqs[i]
        f2 = freqs[i + 11]
        add(f"| {i} | {f1:,} | {f1/1e6:.2f} | {i+11} | {f2:,} | {f2/1e6:.2f} |")
    add("")
    add("### 5.4 Setup Row Bitfields (`0xFFF97140`, 147 Rows x 5 Bytes)")
    add("")
    add("- **Byte 0 b7–2:** Test frequency index (`0`–`21` into `0xFFF7D028`).")
    add("- **Byte 1 b7–4:** Internal operating mode (`1`=USB, `4`=RTTY, `6`=AM, `9`=WFM); **b3–2:** argument to `preamp_set` (`0xFFF366B6`).")
    add("- **Byte 2 b7–6:** index into `0xFFF97136` (`00, 0D, 4C, 80`) for `0xFFF18603`; **b5–3:** TX drive select (1=0, 2=Min, 3=50%, 4=100%, 5=`0x67`, 6=`0xFF`); **b2–0:** `0x88FA` preset index `1`–`6` into `0xFFF97139` (`00, 33, 99, 5B, 7F, C1`; `0`=unchanged).")
    add("- **Byte 3 b7–6:** `0x88F4` Sub CPU parameter-frame mode (`0xFFF3DEA8`: 0=keep, 1=0, 2=`0xFF`, 3=`0x66`); **b5:** `0x88F5` (TX tracking override `0xFFF36159`); **b4:** force driver bias `0x88FB = 0`; **b3:** `0x88F6` (`0x788` b9 override `0xFFF360BE`); **b2:** `0xDA7B` b7.")
    add("- **Byte 4 b7–4:** settling time index (`0`–`6` into `0xFFF8824C`, 5–2500 ms); **b3–2:** argument to `0xFFF359A8`.")
    add("")
    add("### 5.5 Adjustment Routine Types (`0xFFF7CFA8`, Types `1`–`32`)")
    add("")
    add("| Type | Hex | Handler | Used By Items |")
    add("|---:|---|---|---|")
    for r in fa["routines"]:
        used = [str(it["item"]) for it in fa["items"] if it["routine_type"] == r["routine_type"]]
        used_s = ", ".join(used) if used else "*(manual / alternate / unused)*"
        add(f"| {r['routine_type']} | `{r['routine_type_hex']}` | {_fmt_fn(r['handler'])} | {used_s} |")
    add("")
    add("### 5.6 All 109 Factory Adjustment Items (`0xFFF7CC40`, Items `0`–`108`)")
    add("")
    add("*(Note: Adjustment caption strings in ROM intentionally use letter `O` instead of digit `0`, e.g. `POWER HF 1OO%`.)*")
    add("")
    add("| Item | ROM Caption | Setup Row | Freq (MHz) | Mode | Routine Type & Handler | Edit Kind | Cal RAM (`0xFFF7D080`) | Pwr Ref (`0xFFF7D248`) |")
    add("|---:|---|---:|---:|---|---|---:|---|---|")
    for it in fa["items"]:
        fq = f"{it['freq_hz']/1e6:.2f}" if it["freq_hz"] else "-"
        vp = f"`{it['cal_ram_ptr']}`" if it["cal_ram_ptr"] else "-"
        rp = f"`{it['power_ref_ram_ptr']}`" if it["power_ref_ram_ptr"] else "-"
        rh = f"`{it['routine_type_hex']}` {_fmt_fn(it['routine_handler'])}" if it["routine_handler"] else "`0x00` -"
        cap = _md_esc(it["name"].strip()) if it["name"].strip() else "*(item 0 sentinel)*"
        add(f"| {it['item']} | `{cap}` | {it['setup_row']} | {fq} | {it['mode_name']} | {rh} | {it['edit_kind']} | {vp} | {rp} |")
    add("")

    # Section 6
    add("## 6. Main CPU & Controller Front-Panel Service / Factory Test Modes")
    add("")
    add("### 6.1 Main CPU Power-On Key Combinations & Restart Codes (`0xD5B8`)")
    add("")
    add("Evaluated in `power_up_init` (`0xFFF1B771`) on wake from standby (`0xD613 = 1`) using controller status bytes `0xB5B6`–`0xB5B8` (bit `0xB5B6.6` is the power key):")
    add("")
    add("| Keys Held at Power-On | Status Bits | Condition | Action | Handler |")
    add("|---|---|---|---|---|")
    for c in data["main_cpu_service_modes"]["power_on_key_combos"]:
        add(f"| **{_md_esc(c['keys'])}** | `{c['bits']}` | {_md_esc(c['condition'])} | {_md_esc(c['action'])} | {_fmt_fn(c['handler'])} |")
    add("")
    add("**Software Session Restart Reasons (`request_restart` `0xFFF1CF2E`, RAM `0xD5B8`):**")
    add("")
    add("| `0xD5B8` | Meaning |")
    add("|---:|---|")
    for r in data["main_cpu_service_modes"]["restart_reasons_d5b8"]:
        add(f"| {r['code']} | {_md_esc(r['meaning'])} |")
    add("")

    cs = data["controller_service_mode"]
    add("### 6.2 Controller Front-Panel Power-On Key Modes (`0x20001E24`)")
    add("")
    add("Evaluated at controller startup by `detect_power_on_key_combo` (`0x0806442C`) after 0.1 s (50 ticks of `0x20001F10`) of input sampling; all unlisted keys must be released:")
    add("")
    add("| Mode (`0x20001E24`) | Keys / Conditions Held at Power-On | Action |")
    add("|---:|---|---|")
    for m in cs["power_on_modes"]:
        add(f"| **{m['mode']}** | {_md_esc(m['keys'])} | {_md_esc(m['action'])} |")
    add("")
    add("### 6.3 USART3 Serial Link Protocol (Main CPU SCI1 <-> Controller USART3)")
    add("")
    ul = cs["usart3_link"]
    add(f"- **Parameters:** {ul['baud']} baud, {ul['format']}. Frame: `{ul['frame']}`.")
    add(f"- **Byte escaping:** {ul['escaping']}.")
    add(f"- **Main -> Controller:** {ul['main_to_ctrl']}. Record byte 0 (`0x200017B4`): `1` triggers `check_enter_update_command` (`0x080647CE`) -> `boot_update_session` (`0x0800151A`); `2` triggers `check_calibrate_command` (`0x080647F6`) -> touch calibration (mode 4, saved to flash `{cs['touch_calibration']['flash_addr']}`).")
    add(f"- **Controller -> Main:** {ul['ctrl_to_main']}.")
    add("")
    add("### 6.4 Front-Panel Key Matrix (`0x08065420`) & Input Map")
    add("")
    add("Each byte in `0x08065420` encodes `{high nibble = bit, low nibble = offset from 0x20001E32}`:")
    add("")
    add("| Test Step | Key Name | Raw Byte | Report Address | Bit |")
    add("|---:|---|---|---|---:|")
    for km in cs["key_matrix"]:
        add(f"| {km['step']} | `{km['key_name']}` | `{km['raw_byte']}` | `{km['report_addr']}` | {km['bit']} |")
    add("")
    kt = cs["knob_tables"]
    add("- **Additional input bits:** `0x20001E35` b5=CW DOT, b4=CW DASH, b3=HM-151 detect, b2=dial-click switch, b1=PTT, b0=jack detect (`PA8`); `0x20001E36` b7=MIC UP, b6=MIC DOWN; `0x20001E43` = microphone keypad code (F-INP/ENT = `65`).")
    add(f"- **Encoders & Pots:** Main dial 16-bit counter `0x20001E3B`/`3C` (speed class `0x20001E3D`); encoder table `{kt['encoders_addr']}` -> BANK `{kt['bank_ram_addr']}`, M-CH `{kt['mch_ram_addr']}`; potentiometer table `{kt['pots_addr']}` -> RF/SQL `{kt['rf_sql_ram_addr']}`, AF `{kt['af_ram_addr']}`.")
    add("")
    add("### 6.5 Complete Controller Factory Test Sequence (Steps `0`–`55` + Step `56` Touch Calibration)")
    add("")
    add("Run by `factory_test_main` (`0x08064C28`) in modes `5` (step 0), `6` (step 17), `7` (step 32), and `8` (step 42). Step captions are extracted from ROM `0x08031ED0` (3 pointers x 56 steps); LED, contrast, and backlight PWM settings are driven by `test_show_step` (`0x0806533C`). **MPAD** advances (where allowed), **XFC** steps backward. Step `56` transitions directly to mode `4` (4-corner touch-screen calibration, stored at flash `0x080BF800`).")
    add("")
    add("| Step | Category | Line 0 | Line 1 | Line 2 | Contrast | Backlight | LED Mask / PWM | Pass / Advance Condition |")
    add("|---:|---|---|---|---|---:|---:|---|---|")
    for st in cs["test_steps"]:
        l0 = f"`{_md_esc(st['line0'])}`" if st["line0"] else "-"
        l1 = f"`{_md_esc(st['line1'])}`" if st["line1"] else "-"
        l2 = f"`{_md_esc(st['line2'])}`" if st["line2"] else "-"
        led = f"`{st['led_mask']}` / {st['led_brightness']}"
        add(f"| {st['step']} | {st['category']} | {l0} | {l1} | {l2} | {st['contrast']} | {st['backlight']} | {led} | {_md_esc(st['pass_condition'])} |")
    add("")

    return "\n".join(lines) + "\n"


def main() -> int:
    root = Path(__file__).resolve().parents[1]
    parser = argparse.ArgumentParser(description="Extract IC-7100 CI-V, adjustment, and service tables to JSON (and optionally Markdown).")
    parser.add_argument(
        "-o",
        "--output",
        type=Path,
        default=root / "Rev Eng" / "guides" / "civ_command_table.json",
        help="Output JSON path (default: Rev Eng/guides/civ_command_table.json)",
    )
    parser.add_argument(
        "--write-md",
        type=Path,
        nargs="?",
        const=root / "Rev Eng" / "guides" / "civ_and_service_commands.md",
        default=None,
        help="Also render Markdown reference guide (default path: Rev Eng/guides/civ_and_service_commands.md)",
    )
    args = parser.parse_args()

    data = extract_all(root)
    args.output.parent.mkdir(parents=True, exist_ok=True)
    args.output.write_text(json.dumps(data, indent=2, ensure_ascii=False) + "\n", encoding="utf-8", newline="\n")

    if args.write_md is not None:
        args.write_md.parent.mkdir(parents=True, exist_ok=True)
        md_text = render_markdown(data)
        args.write_md.write_text(md_text, encoding="utf-8", newline="\n")
        print(f"Wrote {args.write_md} ({args.write_md.stat().st_size:,} bytes, {md_text.count(chr(10))} lines)")

    counts = data["metadata"]["counts"]
    print(f"Wrote {args.output} ({args.output.stat().st_size:,} bytes)")
    for k, v in counts.items():
        print(f"  {k}: {v}")

    # Verify all cross-linked function names resolved (no fallback sub_ names)
    unresolved = []
    for cmd in data["civ_commands"]:
        for e in cmd["entries"]:
            for key in ("set_handler", "read_builder", "read_precheck"):
                h = e[key]
                if h and h["doc_file"] is None:
                    unresolved.append((f"CI-V {e['cmd_hex']} {e['subcmd_hex']} {key}", h["addr"]))
    for r in data["factory_adjustment"]["routines"]:
        h = r["handler"]
        if h and h["doc_file"] is None:
            unresolved.append((f"Adj routine {r['routine_type']}", h["addr"]))
    for c in data["clone_protocol"]["commands"]:
        for key in ("rx_handler", "tx_builder"):
            h = c[key]
            if h and h["doc_file"] is None:
                unresolved.append((f"Clone {c['cmd_hex']} {key}", h["addr"]))
    for key in ("validator", "executor", "frame_builder"):
        h = data["clone_protocol"][key]
        if h and h["doc_file"] is None:
            unresolved.append((f"Clone {key}", h["addr"]))
    for c in data["update_service"]["commands"]:
        h = c["handler"]
        if h and h["doc_file"] is None:
            unresolved.append((f"Update {c['cmd_hex']}", h["addr"]))
    for item in data["civ_1a05_settings"]["items"]:
        h = item["apply_fn"]
        if h and h["doc_file"] is None:
            unresolved.append((f"1A 05 {item['item_bcd']} apply_fn", h["addr"]))
    for name, h in data["controller_service_mode"]["handlers"].items():
        if h and h["doc_file"] is None:
            unresolved.append((f"Ctrl {name}", h["addr"]))
    print(f"Unresolved handler cross-links: {len(unresolved)}")
    for item in unresolved:
        print("  UNRESOLVED:", item)
    return 0 if not unresolved else 1


if __name__ == "__main__":
    raise SystemExit(main())
