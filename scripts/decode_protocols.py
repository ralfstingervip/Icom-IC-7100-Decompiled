#!/usr/bin/env python3
"""Passive frame decoder/dissector for all 5 Icom IC-7100 wire protocols.

Supported protocols (--protocol):
  controller : Main CPU (SCI1) <-> Controller CPU (USART3), 38400 8N1
               FE <payload> FD with 0xFF 0D/0E/0F escaping
  subcpu     : Main CPU <-> Sub CPU (SCI3_2), clocked sync LSB-first
               FB/FC/FD <payload> FE with 0xFF 0B..0F escaping
  ifdsp      : Main CPU <-> IF DSP (McASP1 32-bit MSB-first words + I2C 0x55)
  dvdsp      : Main CPU <-> DV DSP (McSPI Mode 3, [len][cmd][payload][FF])
  updater    : PC <-> Main CPU firmware updater (cleartext handshake +
               passive rolling-XOR stream decryptor + FE..FD packet decoder)
  clone      : PC/Radio <-> Main CPU serial cloning (FE FE <to> <from> <cmd> ... FD)
  icf        : SD-card .icf clone file verifier (#EtcData popcount + #CD MD5)

All decoding is strictly passive (read-only analysis of hex strings or captures).
Run `py -3.14 scripts/decode_protocols.py --selftest` to execute the built-in test suite.
"""

from __future__ import annotations

import argparse
import dataclasses
import hashlib
import json
import re
import struct
import sys
from pathlib import Path
from typing import Any, Dict, List, Optional, Sequence, Tuple


# ---------------------------------------------------------------------------
# Shared data structures & helpers
# ---------------------------------------------------------------------------

@dataclasses.dataclass
class DecodedFrame:
    protocol: str
    direction: str
    offset: int
    raw_hex: str
    ok: bool
    summary: str
    fields: Dict[str, Any] = dataclasses.field(default_factory=dict)
    warnings: List[str] = dataclasses.field(default_factory=list)
    error: Optional[str] = None

    def to_dict(self) -> Dict[str, Any]:
        return dataclasses.asdict(self)


def parse_hex_input(text: str) -> bytes:
    """Parse hex bytes ignoring whitespace, 0x prefixes, commas, and # comments."""
    lines = []
    for line in text.splitlines():
        line = line.split("#", 1)[0]
        lines.append(line)
    cleaned = re.sub(r"0[xX]", "", " ".join(lines))
    cleaned = re.sub(r"[\s,:_-]+", "", cleaned)
    if len(cleaned) % 2 != 0:
        raise ValueError(f"Odd number of hex nibbles ({len(cleaned)})")
    return bytes.fromhex(cleaned)


def sign_extend(value: int, bits: int) -> int:
    sign_bit = 1 << (bits - 1)
    return (value & (sign_bit - 1)) - (value & sign_bit)


def decode_bcd_digits(data: bytes) -> Tuple[Optional[int], bool]:
    """Decode packed MSB-first BCD bytes. Returns (value, valid)."""
    total = 0
    for b in data:
        hi = (b >> 4) & 0x0F
        lo = b & 0x0F
        if hi > 9 or lo > 9:
            return None, False
        total = total * 100 + hi * 10 + lo
    return total, True


def safe_ascii(data: bytes) -> str:
    return "".join(chr(b) if 0x20 <= b <= 0x7E else "." for b in data)


# ---------------------------------------------------------------------------
# Protocol 1: Main CPU <-> Controller CPU (38400 8N1, FE..FD + FF escape)
# ---------------------------------------------------------------------------

CONTROLLER_SCREEN_IDS: Dict[int, str] = {
    0x01: "Main VFO/Memory/Call",
    0x02: "D-STAR DR",
    0x03: "Direct Frequency Entry",
    0x04: "Band Select",
    0x05: "Menu List",
    0x06: "Menu Item Detail",
    0x07: "Set-Mode Option List",
    0x08: "Numbered Name List",
    0x09: "Grouped Name List",
    0x0A: "Value Adjust",
    0x0B: "Two-Field Adjust",
    0x0C: "Date Setting",
    0x0D: "Bar Value Adjust",
    0x0E: "Mode Checkboxes",
    0x0F: "NMEA Checkboxes",
    0x10: "GPS Symbol Choice",
    0x11: "GPS Symbol Edit",
    0x12: "Text Editor",
    0x13: "DV RX Call List",
    0x14: "DV RX Call Detail",
    0x15: "Message Page (*)",
    0x16: "Message Page (plain)",
    0x17: "Cloning",
    0x18: "SD Card Info",
    0x19: "Voice Player",
    0x1A: "Voice Recorder",
    0x1B: "GPS Position",
    0x1C: "GPS/Msg Detail",
    0x1D: "Opening Screen",
    0x1E: "Startup Large Notice",
    0x1F: "GPS Status",
    0x20: "Text Page",
}

CONTROLLER_PANEL_IDS: Dict[int, str] = {
    0x00: "M-1/2/3 or D-1/2",
    0x01: "TS (Tuning Step)",
    0x02: "MODE",
    0x03: "Split/Duplex TX Freq",
    0x04: "Service Mode",
    0x05: "AGC",
    0x06: "MIC/RF or KEY/PITCH",
    0x07: "FIL (Digital Filter)",
    0x08: "Setting-with-Bar",
    0x09: "RTTY Decode",
    0x0A: "Multi-Function Meter",
    0x0B: "NOTCH",
    0x0C: "SWR Graph",
    0x0D: "SCAN",
    0x0E: "SCOPE",
    0x0F: "KEYER SEND",
    0x10: "MEMO/MW",
    0x11: "RTTY Memory",
    0x12: "DTMF",
    0x13: "VOICE TX",
}

CONTROLLER_POPUP_IDS: Dict[int, str] = {
    0: "None",
    1: "Quick Menu",
    2: "Candidate List",
    3: "Char-Mode Choice",
    4: "Kuten Entry",
    5: "RX Info",
}

CONTROLLER_OVERLAY_IDS: Dict[int, str] = {
    0: "None",
    1: "BW/Shift Filter",
    2: "RIT",
    3: "SSB TBW",
    4: "Tone",
    5: "Short Notice",
}

CONTROLLER_MODES: Dict[int, str] = {
    0: "normal",
    1: "firmware_update",
    3: "bootloader",
    4: "touch_calibration",
    5: "factory_test_5",
    6: "factory_test_6",
    7: "factory_test_7",
    8: "factory_test_8",
}


def _annotate_display_map_slice(map_off: int, data: bytes) -> Dict[str, Any]:
    """Decode well-known control/overlay/publish fields inside a display-map write."""
    end = map_off + len(data)
    info: Dict[str, Any] = {}

    def has(pos: int, length: int = 1) -> bool:
        return map_off <= pos and pos + length <= end

    def byte_at(pos: int) -> int:
        return data[pos - map_off]

    if has(0x000):
        cmd_map = {0: "none", 1: "enter_fw_update", 2: "touch_calibration"}
        v = byte_at(0x000)
        info["command"] = cmd_map.get(v, f"unknown(0x{v:02X})")
    if has(0x001):
        v = byte_at(0x001)
        leds = [name for bit, name in ((7, "RX"), (6, "TX"), (5, "PBT"), (4, "RIT")) if v & (1 << bit)]
        info["leds"] = leds
    if has(0x002):
        v = byte_at(0x002)
        pe_pins = [name for bit, name in ((7, "PE0"), (6, "PE1"), (5, "PE7"), (4, "PE8"), (3, "PE9"), (2, "PE10"), (1, "PE15")) if v & (1 << bit)]
        info["port_e_high"] = pe_pins
    if has(0x003):
        info["dial_click_mode"] = bool(byte_at(0x003) & 0x80)
    if has(0x004):
        info["led_brightness"] = byte_at(0x004)
    if has(0x005):
        info["lcd_backlight"] = byte_at(0x005)
    if has(0x006):
        info["lcd_contrast"] = byte_at(0x006)
    if has(0x007):
        v = byte_at(0x007)
        info["display_mode"] = {1: "normal_screens", 2: "two_line_text"}.get(v, f"0x{v:02X}")
    if has(0x009):
        v = byte_at(0x009)
        info["font_flags"] = {
            "jp_font": bool(v & 0x80),
            "jp_text": bool(v & 0x40),
            "bold": bool(v & 0x20),
            "scroll_speed": bool(v & 0x10),
        }
    if has(0x00A):
        v = byte_at(0x00A)
        info["screen_id"] = {"id": v, "name": CONTROLLER_SCREEN_IDS.get(v, f"unknown(0x{v:02X})")}
    if has(0x098):
        v = byte_at(0x098)
        info["lower_panel_id"] = {"id": v, "name": CONTROLLER_PANEL_IDS.get(v, f"unknown(0x{v:02X})")}
    if has(0x24A):
        v = byte_at(0x24A)
        info["popup_id"] = {"id": v, "name": CONTROLLER_POPUP_IDS.get(v, f"unknown(0x{v:02X})")}
    if has(0x31C):
        info["message_window_id"] = byte_at(0x31C)
    if has(0x374):
        v = byte_at(0x374)
        info["overlay_id"] = {"id": v, "name": CONTROLLER_OVERLAY_IDS.get(v, f"unknown(0x{v:02X})")}
    if has(0x383):
        info["entry_window_id"] = byte_at(0x383)
    if has(0x3AD):
        info["publish_counter"] = byte_at(0x3AD)
    if has(0x3B6, 2):
        info["dial_speed_thresholds"] = [byte_at(0x3B6), byte_at(0x3B7)]
    return info


def _annotate_status_block_slice(stat_off: int, data: bytes) -> Dict[str, Any]:
    """Decode fields inside a Controller -> Main 32-byte status block write."""
    end = stat_off + len(data)
    info: Dict[str, Any] = {}

    def has(pos: int, length: int = 1) -> bool:
        return stat_off <= pos and pos + length <= end

    def byte_at(pos: int) -> int:
        return data[pos - stat_off]

    if has(0x00):
        v = byte_at(0x00)
        info["controller_mode"] = {"id": v, "name": CONTROLLER_MODES.get(v, f"unknown(0x{v:02X})")}
    if has(0x0E):
        v = byte_at(0x0E)
        info["pb_keys"] = {"raw": f"0x{v:02X}", "pb5": bool(v & 0x20), "xfc_pb6": bool(v & 0x40), "pb7": bool(v & 0x80)}
    if has(0x0F, 2):
        info["adc_keys_mask"] = f"0x{byte_at(0x0F):02X}{byte_at(0x10):02X}"
    if has(0x11):
        v = byte_at(0x11)
        info["digital_inputs"] = {
            "PA8": bool(v & 0x01),
            "PA12": bool(v & 0x02),
            "PD2": bool(v & 0x04),
            "mic_present_PA11": bool(v & 0x08),
            "PA4": bool(v & 0x10),
            "PA5": bool(v & 0x20),
            "mic_data_active": bool(v & 0x80),
        }
    if has(0x12):
        v = byte_at(0x12)
        info["mic_ext_keys"] = {
            "mic_up": bool(v & 0x80),
            "mic_down": bool(v & 0x40),
            "ext_keypad_bits": (v >> 2) & 0x0F,
        }
    if has(0x13):
        info["mic_adc_raw"] = byte_at(0x13)
    if has(0x14, 3):
        info["touch"] = {"window": byte_at(0x14), "page": byte_at(0x15), "item": byte_at(0x16)}
    if has(0x17, 2):
        info["main_dial_counter"] = (byte_at(0x17) << 8) | byte_at(0x18)
    if has(0x19):
        info["dial_speed_class"] = byte_at(0x19)
    if has(0x1A, 2):
        info["encoders"] = [byte_at(0x1A), byte_at(0x1B)]
    if has(0x1C, 2):
        info["potentiometers"] = [byte_at(0x1C), byte_at(0x1D)]
    if has(0x1E, 2):
        info["remote_mic_keycode"] = f"0x{byte_at(0x1E):02X}{byte_at(0x1F):02X}"
    return info


class ControllerLinkDecoder:
    """Passive decoder for Main <-> Controller UART frames (FE ... FD, FF esc)."""

    MAX_MAIN_TO_CTRL = 0x3BA  # 2-byte offset + 952 map bytes
    MAX_CTRL_TO_MAIN = 0x21   # 1-byte offset + 32 status bytes

    def decode_stream(self, data: bytes, direction: str = "auto") -> List[DecodedFrame]:
        frames: List[DecodedFrame] = []
        n = len(data)
        i = 0
        while i < n:
            if data[i] != 0xFE:
                i += 1
                continue
            start = i
            i += 1
            payload = bytearray()
            esc = False
            error: Optional[str] = None
            closed = False
            while i < n:
                b = data[i]
                if b == 0xFE:
                    error = "truncated frame interrupted by new 0xFE"
                    break
                if b == 0xFD:
                    if esc:
                        error = "truncated escape sequence before 0xFD"
                    i += 1
                    closed = True
                    break
                if esc:
                    if b in (0x0D, 0x0E, 0x0F):
                        payload.append(0xF0 | b)
                        esc = False
                    else:
                        error = f"invalid escape byte 0x{b:02X} after 0xFF (expected 0D/0E/0F)"
                        # advance to next FE or FD to resync cleanly
                        i += 1
                        while i < n and data[i] not in (0xFE, 0xFD):
                            i += 1
                        if i < n and data[i] == 0xFD:
                            i += 1
                        break
                elif b == 0xFF:
                    esc = True
                else:
                    payload.append(b)
                i += 1
            else:
                if not closed and error is None:
                    error = "truncated frame (missing closing 0xFD)"

            raw = data[start:i]
            if error is not None:
                frames.append(DecodedFrame(
                    protocol="controller",
                    direction=direction,
                    offset=start,
                    raw_hex=raw.hex(),
                    ok=False,
                    summary=f"MALFORMED: {error}",
                    error=error,
                ))
                continue

            frames.append(self._decode_payload(bytes(payload), direction, start, raw))
        return frames

    def _decode_payload(self, payload: bytes, direction: str, start: int, raw: bytes) -> DecodedFrame:
        if not payload:
            return DecodedFrame("controller", direction, start, raw.hex(), False, "empty payload", error="empty payload")

        b0 = payload[0]
        if b0 in (0xF0, 0xF1, 0xF2, 0xF8):
            if len(payload) != 1:
                return DecodedFrame("controller", direction, start, raw.hex(), False,
                                    f"control cmd 0x{b0:02X} with unexpected length {len(payload)}",
                                    error="unexpected payload length for control command")
            names = {0xF0: "HELLO/RESYNC (F0)", 0xF1: "HELLO_ACK (F1)", 0xF2: "NOP (F2)", 0xF8: "UNKNOWN_F8 (sets 0x20001F8C b7)"}
            inferred = "tx" if b0 in (0xF2, 0xF8) else direction
            return DecodedFrame("controller", inferred, start, raw.hex(), True, names[b0], {"cmd": f"0x{b0:02X}"})

        # Determine direction if auto
        eff_dir = direction
        if eff_dir == "auto":
            if b0 == 0x50:
                eff_dir = "rx"
            elif b0 <= 0x03 and len(payload) >= 3:
                # Could be main->ctrl (2B offset) or ctrl->main (1B offset 0x00..0x03)
                # Keep-alive is 2 bytes: 00 <mode>; full 32B status is 33 bytes starting with 00
                if len(payload) == 2:
                    eff_dir = "rx"
                elif b0 == 0x00 and len(payload) == 33:
                    eff_dir = "rx"
                else:
                    eff_dir = "tx"
            elif b0 <= 0x1F:
                eff_dir = "rx"
            else:
                eff_dir = "tx"

        if eff_dir in ("tx", "main->ctrl"):
            if len(payload) > self.MAX_MAIN_TO_CTRL:
                return DecodedFrame("controller", "main->ctrl", start, raw.hex(), False,
                                    f"payload {len(payload)}B exceeds Controller RX limit {self.MAX_MAIN_TO_CTRL}B",
                                    error="payload exceeds 0x3BA")
            if len(payload) < 3:
                return DecodedFrame("controller", "main->ctrl", start, raw.hex(), False,
                                    "short Main->Controller frame (<3 bytes)", error="short display-map frame")
            map_off = (payload[0] << 8) | payload[1]
            body = payload[2:]
            if map_off == 0x03B8:
                text = safe_ascii(body)
                return DecodedFrame(
                    "controller", "main->ctrl", start, raw.hex(), True,
                    f"COPYRIGHT_BANNER off=0x03B8 text={text!r} (dropped by Controller)",
                    {"map_offset": map_off, "length": len(body), "ascii": text},
                    warnings=["offset 0x03B8 is past 952-byte map end; intentionally ignored by Controller"],
                )
            if map_off >= 0x3B8 or map_off + len(body) > 0x3B8:
                return DecodedFrame(
                    "controller", "main->ctrl", start, raw.hex(), False,
                    f"display-map write out of bounds: off=0x{map_off:03X} len={len(body)}",
                    {"map_offset": map_off, "length": len(body)},
                    error="display-map offset+length exceeds 0x3B8",
                )
            ann = _annotate_display_map_slice(map_off, body)
            fields = {"map_offset": f"0x{map_off:03X}", "length": len(body), "data_hex": body.hex()}
            if ann:
                fields["decoded"] = ann
            summary = f"DISPLAY_MAP off=0x{map_off:03X} len={len(body)}"
            if "screen_id" in ann:
                summary += f" screen={ann['screen_id']['name']}"
            if "publish_counter" in ann:
                summary += f" publish={ann['publish_counter']}"
            if "command" in ann:
                summary += f" cmd={ann['command']}"
            return DecodedFrame("controller", "main->ctrl", start, raw.hex(), True, summary, fields)

        # Controller -> Main
        if b0 == 0x50:
            text = safe_ascii(payload[1:])
            return DecodedFrame(
                "controller", "ctrl->main", start, raw.hex(), True,
                f"UPDATE_ID_BANNER text={text!r} (ignored by Main)",
                {"offset": "0x50", "ascii": text},
                warnings=["offset 0x50 >= 0x20; ignored by Main CPU"],
            )
        if len(payload) > self.MAX_CTRL_TO_MAIN:
            return DecodedFrame("controller", "ctrl->main", start, raw.hex(), False,
                                f"payload {len(payload)}B exceeds Main RX limit {self.MAX_CTRL_TO_MAIN}B",
                                error="payload exceeds 0x21")
        if len(payload) < 2:
            return DecodedFrame("controller", "ctrl->main", start, raw.hex(), False,
                                "short Controller->Main status frame", error="missing status data")
        stat_off = payload[0]
        body = payload[1:]
        if stat_off >= 0x20 or stat_off + len(body) > 0x20:
            return DecodedFrame("controller", "ctrl->main", start, raw.hex(), False,
                                f"status write out of bounds: off=0x{stat_off:02X} len={len(body)}",
                                error="status offset+length exceeds 0x20")
        ann = _annotate_status_block_slice(stat_off, body)
        fields = {"status_offset": f"0x{stat_off:02X}", "length": len(body), "data_hex": body.hex()}
        if ann:
            fields["decoded"] = ann
        summary = f"STATUS_BLOCK off=0x{stat_off:02X} len={len(body)}"
        if stat_off == 0 and len(body) == 1:
            summary += f" (keep-alive mode={ann['controller_mode']['name']})"
        elif "main_dial_counter" in ann:
            summary += f" dial={ann['main_dial_counter']}"
        elif "touch" in ann:
            t = ann["touch"]
            summary += f" touch=(win={t['window']},page={t['page']},item={t['item']})"
        return DecodedFrame("controller", "ctrl->main", start, raw.hex(), True, summary, fields)


# ---------------------------------------------------------------------------
# Protocol 2: Main CPU <-> Sub CPU (Sync serial LSB-first, FB/FC/FD .. FE)
# ---------------------------------------------------------------------------

SUBCPU_MODES: Dict[int, str] = {
    0x00: "LSB", 0x01: "USB", 0x02: "AM", 0x03: "CW", 0x04: "RTTY",
    0x05: "FM", 0x06: "WFM", 0x07: "CW-R", 0x08: "RTTY-R", 0x17: "DV",
}
SUBCPU_RTTY_MARK = {0: 1275, 1: 1615, 2: 2125}
SUBCPU_RTTY_SHIFT = {0: 170, 1: 200, 2: 425}


class SubCpuLinkDecoder:
    """Passive decoder for Main <-> Sub CPU frames (FB/FC/FD ... FE, FF 0B..0F esc)."""

    MAX_MAIN_RX_RAW = 122
    MAX_SUB_RX_RAW = 21

    def decode_stream(self, data: bytes, direction: str = "auto") -> List[DecodedFrame]:
        frames: List[DecodedFrame] = []
        n = len(data)
        i = 0
        while i < n:
            if data[i] not in (0xFB, 0xFC, 0xFD):
                i += 1
                continue
            start = i
            ftype = data[i]
            i += 1
            payload = bytearray()
            esc = False
            error: Optional[str] = None
            closed = False
            while i < n:
                b = data[i]
                if b in (0xFB, 0xFC, 0xFD):
                    error = f"truncated frame interrupted by new start 0x{b:02X}"
                    break
                if b == 0xFE:
                    if esc:
                        error = "truncated escape sequence before 0xFE"
                    i += 1
                    closed = True
                    break
                if esc:
                    if 0x0B <= b <= 0x0F:
                        payload.append(0xF0 | b)
                        esc = False
                    else:
                        error = f"invalid escape byte 0x{b:02X} after 0xFF (expected 0B..0F)"
                        i += 1
                        while i < n and data[i] not in (0xFB, 0xFC, 0xFD, 0xFE):
                            i += 1
                        if i < n and data[i] == 0xFE:
                            i += 1
                        break
                elif b == 0xFF:
                    esc = True
                else:
                    payload.append(b)
                i += 1
            else:
                if not closed and error is None:
                    error = "truncated frame (missing closing 0xFE)"

            raw = data[start:i]
            if error is not None:
                frames.append(DecodedFrame("subcpu", direction, start, raw.hex(), False, f"MALFORMED: {error}", error=error))
                continue

            frames.append(self._decode_frame(ftype, bytes(payload), direction, start, raw))
        return frames

    def _decode_frame(self, ftype: int, payload: bytes, direction: str, start: int, raw: bytes) -> DecodedFrame:
        if ftype == 0xFB:
            if len(payload) != 1:
                return DecodedFrame("subcpu", "main->sub", start, raw.hex(), False,
                                    f"FB control frame bad length {len(payload)}", error="FB frame requires 1 byte")
            code = payload[0]
            names = {0x01: "WAKE_FROM_STANDBY (FB 01 FE)", 0x02: "ENTER_FW_UPDATE (FB 02 FE)"}
            ok = code in names
            return DecodedFrame("subcpu", "main->sub", start, raw.hex(), ok,
                                names.get(code, f"UNKNOWN_FB_CMD 0x{code:02X}"),
                                {"cmd": f"0x{code:02X}"},
                                error=None if ok else f"unknown FB command 0x{code:02X}")

        if ftype == 0xFD:
            warns = ["FD external 9600-baud relay is never sent in stock FW (flag b2 stays 0)"]
            if len(raw) > self.MAX_MAIN_RX_RAW:
                return DecodedFrame("subcpu", "sub->main", start, raw.hex(), False,
                                    f"FD frame {len(raw)} raw bytes exceeds Main 122B limit", error="exceeds 122 raw bytes")
            return DecodedFrame("subcpu", "sub->main", start, raw.hex(), True,
                                f"EXT_SERIAL_RELAY len={len(payload)} ascii={safe_ascii(payload)!r}",
                                {"length": len(payload), "data_hex": payload.hex(), "ascii": safe_ascii(payload)},
                                warnings=warns)

        # ftype == 0xFC
        if len(payload) < 2:
            return DecodedFrame("subcpu", direction, start, raw.hex(), False, "FC frame too short", error="FC frame < 2 payload bytes")

        off = payload[0]
        body = payload[1:]
        eff_dir = direction
        if eff_dir == "auto":
            if off == 0x20 or (off == 0x00 and len(body) >= 32):
                eff_dir = "rx"
            else:
                eff_dir = "tx"

        if eff_dir in ("tx", "main->sub"):
            warns: List[str] = []
            if len(raw) > self.MAX_SUB_RX_RAW:
                warns.append(f"wire length {len(raw)} exceeds Sub CPU 21-byte DTC RX buffer")
            if off > 15 or off + len(body) > 16:
                return DecodedFrame("subcpu", "main->sub", start, raw.hex(), False,
                                    f"parameter write out of bounds: off={off} len={len(body)}",
                                    error="parameter offset+length exceeds 16")
            fields = self._decode_param_slice(off, body, warns)
            summary = f"PARAM_WRITE off={off} len={len(body)}"
            if "freq_hz" in fields:
                summary += f" freq={fields['freq_hz']}Hz"
            if "mode" in fields:
                summary += f" mode={fields['mode']}"
            if "flags" in fields:
                active = [k for k, v in fields["flags"].items() if v]
                summary += f" flags=[{','.join(active)}]"
            return DecodedFrame("subcpu", "main->sub", start, raw.hex(), True, summary, fields, warnings=warns)

        # Sub -> Main FC report
        if off == 0x20 and len(body) == 1:
            p6 = body[0]
            p6_fields = self._decode_p6(p6)
            return DecodedFrame("subcpu", "sub->main", start, raw.hex(), True,
                                f"PORT6_INPUT p6=0x{p6:02X}", {"offset": "0x20", "port6": p6_fields})
        if off == 0x00 and len(body) in (32, 33):
            diodes = body[0:4]
            ver_main = safe_ascii(body[4:10])
            ver_upd = safe_ascii(body[10:16])
            zeros = body[16:32]
            fields: Dict[str, Any] = {
                "offset": "0x00",
                "config_diodes_hex": diodes.hex(),
                "ver_main": ver_main,
                "ver_updater": ver_upd,
                "reserved_all_zero": all(x == 0 for x in zeros),
            }
            if len(body) == 33:
                fields["port6"] = self._decode_p6(body[32])
            return DecodedFrame("subcpu", "sub->main", start, raw.hex(), True,
                                f"FULL_REPORT diodes={diodes.hex()} main={ver_main} upd={ver_upd}", fields)
        return DecodedFrame("subcpu", "sub->main", start, raw.hex(), False,
                            f"unrecognized Sub->Main FC report off=0x{off:02X} len={len(body)}",
                            error="unexpected Sub->Main FC offset or length")

    @staticmethod
    def _decode_p6(p6: int) -> Dict[str, Any]:
        return {
            "raw": f"0x{p6:02X}",
            "speaker_phones_plug_b0": bool(p6 & 0x01),
            "remote_mic_plugged_active_low_b1": not bool(p6 & 0x02),
            "ext_tuner_connected_active_low_b2": not bool(p6 & 0x04),
            "unknown_b3_b5": (p6 >> 3) & 0x07,
        }

    @staticmethod
    def _decode_param_slice(off: int, body: bytes, warns: List[str]) -> Dict[str, Any]:
        end = off + len(body)
        out: Dict[str, Any] = {"offset": off, "length": len(body), "data_hex": body.hex()}

        def has(pos: int, length: int = 1) -> bool:
            return off <= pos and pos + length <= end

        def sl(pos: int, length: int) -> bytes:
            return body[pos - off:pos - off + length]

        if has(0, 5):
            freq, ok = decode_bcd_digits(sl(0, 5))
            if ok:
                out["freq_hz"] = freq
            else:
                warns.append("invalid BCD in frequency bytes 0..4")
        if has(5):
            m = sl(5, 1)[0]
            out["mode"] = SUBCPU_MODES.get(m, f"unknown(0x{m:02X})")
        if has(6):
            r = sl(6, 1)[0]
            out["rtty"] = {
                "mark_hz": SUBCPU_RTTY_MARK.get((r >> 4) & 0x0F, f"unknown({(r >> 4) & 0x0F})"),
                "shift_hz": SUBCPU_RTTY_SHIFT.get(r & 0x0F, f"unknown({r & 0x0F})"),
            }
        if has(7, 2):
            pitch, ok = decode_bcd_digits(sl(7, 2))
            if ok:
                out["cw_pitch_hz"] = pitch
                if not (300 <= pitch <= 900):
                    warns.append(f"CW pitch {pitch} Hz outside 300..900 (Sub defaults to 600 Hz)")
            else:
                warns.append("invalid BCD in CW pitch bytes 7..8")
        if has(9):
            rf = sl(9, 1)[0]
            out["rit_flags"] = {"negative": ((rf >> 4) & 0x0F) == 1, "enabled": bool(rf & 0x01)}
        if has(10, 2):
            rit_hz, ok = decode_bcd_digits(sl(10, 2))
            if ok:
                out["rit_offset_hz"] = rit_hz
            else:
                warns.append("invalid BCD in RIT offset bytes 10..11")
        if has(12):
            out["pb0_usb_serial_mode"] = bool(sl(12, 1)[0] & 0x01)
        if has(13):
            out["da0_tx_level"] = sl(13, 1)[0]
        if has(14):
            out["da1_fan_drive"] = sl(14, 1)[0]
        if has(15):
            fl = sl(15, 1)[0]
            out["flags"] = {
                "tx": bool(fl & 0x01),
                "xfc_held": bool(fl & 0x02),
                "ext_serial_rx_enable": bool(fl & 0x04),
                "req_report_inputs": bool(fl & 0x10),
                "req_report_versions": bool(fl & 0x20),
                "req_init_synth": bool(fl & 0x40),
            }
            if fl & 0x04:
                warns.append("ext_serial_rx_enable (b2) is never set by stock Main CPU firmware")
        return out


# ---------------------------------------------------------------------------
# Protocol 3: Main CPU <-> IF DSP (32-bit MSB-first McASP1 + I2C 0x55)
# ---------------------------------------------------------------------------

IFDSP_MODES: Dict[int, str] = {
    0x00: "USB", 0x01: "LSB", 0x02: "CW", 0x03: "CW-R", 0x04: "RTTY", 0x05: "RTTY-R",
    0x0A: "AM", 0x0B: "FM_NARROW", 0x0C: "FM_NORMAL", 0x0D: "FM_9600_DATA",
    0x0F: "WFM_BYPASS", 0x10: "DV",
}

IFDSP_MAIN_FLAG_BITS: List[Tuple[int, str]] = [
    (23, "TX"), (22, "RX"), (21, "CW_SIDETONE_KEY"), (20, "CTCSS_TX"),
    (19, "DTCS_TX"), (18, "CTCSS_RX"), (17, "DTCS_RX"), (16, "CW_KEY"),
    (15, "RTTY_MARK_SPACE"), (14, "NB"), (13, "NR"), (12, "ANF"),
    (11, "TONE_OUT_DEMOD"), (10, "AF_UNMUTE"), (9, "IF_BLANK_4MS"), (8, "AGC_ON"),
    (7, "FAST_AGC"), (6, "MANUAL_NOTCH"), (5, "LEVEL_MEAS_SWEEP"), (4, "TX_RF_ENV"),
    (3, "TONE_1750HZ"), (2, "MIC_MUTE"), (1, "ACC_USB_MOD_MUTE"), (0, "DTCS_TURNOFF_134_4HZ"),
]


class IfDspLinkDecoder:
    """Passive decoder for Main <-> IF DSP 32-bit big-endian McASP1 words."""

    def decode_stream(self, data: bytes, direction: str = "tx") -> List[DecodedFrame]:
        frames: List[DecodedFrame] = []
        eff_dir = "tx" if direction == "auto" else direction
        n = len(data)
        for off in range(0, n, 4):
            chunk = data[off:off + 4]
            if len(chunk) < 4:
                frames.append(DecodedFrame("ifdsp", eff_dir, off, chunk.hex(), False,
                                           f"truncated 32-bit word ({len(chunk)} bytes)", error="truncated 32-bit word"))
                break
            word = struct.unpack(">I", chunk)[0]
            if eff_dir in ("tx", "main->dsp"):
                frames.append(self.decode_command_word(word, off, chunk))
            else:
                frames.append(self.decode_status_word(word, off, chunk))
        return frames

    def decode_command_word(self, word: int, off: int = 0, raw: Optional[bytes] = None) -> DecodedFrame:
        raw_bytes = raw if raw is not None else struct.pack(">I", word)
        cmd = (word >> 24) & 0xFF
        p24 = word & 0xFFFFFF
        b2 = (word >> 16) & 0xFF
        b1 = (word >> 8) & 0xFF
        b0 = word & 0xFF
        warns: List[str] = []
        fields: Dict[str, Any] = {"cmd": f"0x{cmd:02X}", "word": f"0x{word:08X}"}

        if cmd == 0x00:
            active = [name for bit, name in IFDSP_MAIN_FLAG_BITS if p24 & (1 << bit)]
            fields["flags"] = active
            return DecodedFrame("ifdsp", "main->dsp", off, raw_bytes.hex(), True, f"MAIN_FLAGS [{','.join(active)}]", fields)
        if cmd == 0x01:
            bits = [(4, "ACC_USB_12KHZ_IF"), (3, "USE_RX_HPF_LPF_0x4F"), (2, "VOICE_SQUELCH"), (1, "CW_TUNE_MEAS"), (0, "RX_BLANK_HOLD")]
            active = [name for bit, name in bits if p24 & (1 << bit)]
            fields["flags2"] = active
            return DecodedFrame("ifdsp", "main->dsp", off, raw_bytes.hex(), True, f"AUX_FLAGS [{','.join(active)}]", fields)
        if cmd == 0x20:
            shape = "soft" if (p24 & (1 << 23)) else "sharp"
            mirror = bool(p24 & (1 << 22))
            edge2 = (p24 >> 9) & 0x1FF
            edge1 = p24 & 0x1FF
            fields.update({"shape": shape, "sideband_mirror": mirror, "edge1_hz": edge1 * 25, "edge2_hz": edge2 * 25})
            return DecodedFrame("ifdsp", "main->dsp", off, raw_bytes.hex(), True,
                                f"TWIN_PBT shape={shape} e1={edge1*25}Hz e2={edge2*25}Hz", fields)
        if cmd == 0x21:
            shift_raw = sign_extend((p24 >> 11) & 0x1FFF, 13)
            shape = "soft" if (p24 & (1 << 10)) else "sharp"
            sideband = bool(p24 & (1 << 9))
            bw_idx = p24 & 0x3F
            fields.update({"shift_hz": shift_raw * 5, "shape": shape, "sideband": sideband, "bw_index": bw_idx})
            return DecodedFrame("ifdsp", "main->dsp", off, raw_bytes.hex(), True,
                                f"FIXED_FILTER shift={shift_raw*5:+d}Hz shape={shape} bw_idx={bw_idx}", fields)
        if cmd == 0x22:
            tx_mode = IFDSP_MODES.get(b2, f"0x{b2:02X}")
            rx_mode = IFDSP_MODES.get(b1, f"0x{b1:02X}")
            cw_rise_ms = [2, 4, 6, 8][(b0 >> 4) & 0x03]
            ssb_tx_bw = b0 & 0x0F
            fields.update({"tx_mode": tx_mode, "rx_mode": rx_mode, "cw_rise_ms": cw_rise_ms, "ssb_tx_bw": ssb_tx_bw})
            return DecodedFrame("ifdsp", "main->dsp", off, raw_bytes.hex(), True,
                                f"MODE rx={rx_mode} tx={tx_mode} cw_rise={cw_rise_ms}ms ssb_bw={ssb_tx_bw}", fields)
        if cmd == 0x23:
            fields.update({"rf_gain": b1, "agc_tc_index": b0 & 0x0F})
            return DecodedFrame("ifdsp", "main->dsp", off, raw_bytes.hex(), True, f"RF_GAIN_AGC rf={b1} agc_idx={b0 & 0x0F}", fields)
        if cmd == 0x24:
            depth = b2 & 0x0F
            fields.update({"nb_depth": depth, "nb_width": b1, "nb_level": b0})
            return DecodedFrame("ifdsp", "main->dsp", off, raw_bytes.hex(), True, f"NOISE_BLANKER depth={depth} width={b1} lvl={b0}", fields)
        if cmd == 0x25:
            sign = -1 if (p24 & (1 << 23)) else 1
            width = (p24 >> 16) & 0x03
            offset_hz = sign * (p24 & 0x3FF) * 5
            fields.update({"notch_offset_hz": offset_hz, "notch_width": width})
            return DecodedFrame("ifdsp", "main->dsp", off, raw_bytes.hex(), True, f"MANUAL_NOTCH off={offset_hz:+d}Hz width={width}", fields)
        if cmd == 0x27:
            fields.update({"if_gain": b1, "band_cal_unused": b0})
            return DecodedFrame("ifdsp", "main->dsp", off, raw_bytes.hex(), True, f"IF_GAIN gain={b1} cal={b0}", fields)
        if cmd == 0x40:
            fields.update({"comp_level": b2, "tx_bass": (b1 >> 4) & 0xF, "tx_treble": b1 & 0xF,
                           "rx_bass": (b0 >> 4) & 0xF, "rx_treble": b0 & 0xF})
            return DecodedFrame("ifdsp", "main->dsp", off, raw_bytes.hex(), True,
                                f"TONE_EQ_COMP comp={b2} tx=({(b1>>4)&0xF},{b1&0xF}) rx=({(b0>>4)&0xF},{b0&0xF})", fields)
        if cmd == 0x41:
            pitch_hz = 300 + ((b1 & 0x7F) * 5)
            tpf = bool(b0 & 0x80)
            fields.update({"cw_pitch_hz": pitch_hz, "rtty_tpf": tpf, "rtty_mark_idx": (b0 >> 2) & 0x3, "rtty_shift_idx": b0 & 0x3})
            return DecodedFrame("ifdsp", "main->dsp", off, raw_bytes.hex(), True, f"CW_RTTY pitch={pitch_hz}Hz tpf={tpf}", fields)
        if cmd == 0x42:
            fields.update({"beep_vol": b2, "sidetone_vol": b1, "af_vol": b0})
            return DecodedFrame("ifdsp", "main->dsp", off, raw_bytes.hex(), True, f"VOLUMES beep={b2} side={b1} af={b0}", fields)
        if cmd == 0x43:
            fields.update({"beep_freq_hz": b2 * 10, "duration": b1, "isr_immediate": True})
            return DecodedFrame("ifdsp", "main->dsp", off, raw_bytes.hex(), True,
                                f"BEEP freq={b2*10}Hz dur={b1}{' (stop)' if b2 == 0 else ''}", fields)
        if cmd == 0x48:
            lang = (p24 >> 22) & 0x3
            phrase = (p24 >> 8) & 0x3FFF
            fields.update({"lang": lang, "phrase_id": phrase, "level": b0})
            return DecodedFrame("ifdsp", "main->dsp", off, raw_bytes.hex(), True,
                                f"VOICE_PHRASE lang={lang} id={phrase} lvl={b0}", fields)
        if cmd == 0x49:
            delay_ms = [0, 50, 100, 200][b0 & 0x3]
            fields.update({"vox_gain": b2, "anti_vox": b1, "delay_ms": delay_ms})
            return DecodedFrame("ifdsp", "main->dsp", off, raw_bytes.hex(), True,
                                f"VOX gain={b2} anti={b1} delay={delay_ms}ms", fields)
        if cmd == 0x4A:
            fields.update({"acc_usb_mod": b2, "acc_usb_out": b1, "mic_gain": b0})
            return DecodedFrame("ifdsp", "main->dsp", off, raw_bytes.hex(), True,
                                f"MOD_LEVELS acc_mod={b2} acc_out={b1} mic={b0}", fields)
        if cmd == 0x4B:
            fields.update({"play_to_tx": bool(b2 & 0x80), "rec_tx": bool(b2 & 0x40), "rec_rx": bool(b2 & 0x20), "play_level": b1})
            return DecodedFrame("ifdsp", "main->dsp", off, raw_bytes.hex(), True,
                                f"RECORDER play_tx={bool(b2&0x80)} rec_tx={bool(b2&0x40)} rec_rx={bool(b2&0x20)} lvl={b1}", fields)
        if cmd == 0x4C:
            fields["nr_level"] = b0 & 0x0F
            return DecodedFrame("ifdsp", "main->dsp", off, raw_bytes.hex(), True, f"NR_LEVEL {b0 & 0x0F}", fields)
        if cmd == 0x4D:
            fields["tx_monitor_level"] = b0
            return DecodedFrame("ifdsp", "main->dsp", off, raw_bytes.hex(), True, f"TX_MONITOR {b0}", fields)
        if cmd == 0x4E:
            pitch_hz = 300 + (b0 & 0x7F) * 5
            fields["cw_autotune_target_hz"] = pitch_hz
            return DecodedFrame("ifdsp", "main->dsp", off, raw_bytes.hex(), True, f"CW_AUTOTUNE_TARGET {pitch_hz}Hz", fields)
        if cmd == 0x4F:
            hpf = (p24 >> 5) & 0x1F
            lpf = p24 & 0x1F
            hpf_str = "through" if (hpf == 0 or hpf > 24) else f"{hpf*100}Hz"
            lpf_str = "through" if (lpf == 0 or lpf > 24) else f"{lpf*100}Hz"
            fields.update({"hpf_hz": None if hpf_str == "through" else hpf * 100, "lpf_hz": None if lpf_str == "through" else lpf * 100})
            return DecodedFrame("ifdsp", "main->dsp", off, raw_bytes.hex(), True, f"RX_HPF_LPF hpf={hpf_str} lpf={lpf_str}", fields)
        if cmd == 0x61:
            dtcs_pol = bool(p24 & (1 << 9))
            dtcs_code = p24 & 0x1FF
            fields.update({"ctcss_index": b2, "dtcs_polarity": dtcs_pol, "dtcs_code": dtcs_code})
            return DecodedFrame("ifdsp", "main->dsp", off, raw_bytes.hex(), True,
                                f"CTCSS_DTCS ctcss_idx={b2} dtcs={dtcs_code} pol={'R' if dtcs_pol else 'N'}", fields)
        if cmd == 0x62:
            fields.update({"dtmf_on": bool(b0 & 0x10), "dtmf_digit": b0 & 0x0F})
            return DecodedFrame("ifdsp", "main->dsp", off, raw_bytes.hex(), True, f"DTMF on={bool(b0&0x10)} digit={b0&0x0F}", fields)
        if cmd == 0x6B:
            target_db = ((b0 >> 2) & 0x3F) * 0.5 + 17.3
            start_flag = bool(b0 & 0x02)
            fields.update({"target_sinad_db": target_db, "start": start_flag})
            return DecodedFrame("ifdsp", "main->dsp", off, raw_bytes.hex(), True,
                                f"SINAD_TEST target={target_db:.1f}dB start={start_flag}", fields)
        if cmd in (0x80, 0x81):
            warns.append("stored only on IF DSP; never read or sent by stock firmware")
            return DecodedFrame("ifdsp", "main->dsp", off, raw_bytes.hex(), True, f"UNUSED_CMD_0x{cmd:02X}", fields, warnings=warns)
        if 0xA0 <= cmd <= 0xAF:
            last_page = bool(word & (1 << 27))
            page = (word >> 16) & 0x7FF
            fields.update({"last_page_commit": last_page, "page": page, "byte_offset": b1, "data": b0})
            return DecodedFrame("ifdsp", "main->dsp", off, raw_bytes.hex(), True,
                                f"FW_UPDATE_BYTE page={page} off=0x{b1:02X} data=0x{b0:02X}{' COMMIT' if last_page else ''}", fields)
        if cmd == 0xE0:
            which = "boot_loader" if (b0 & 1) else "application"
            fields["version_kind"] = which
            return DecodedFrame("ifdsp", "main->dsp", off, raw_bytes.hex(), True, f"VERSION_QUERY ({which})", fields)
        if cmd == 0xE1:
            return DecodedFrame("ifdsp", "main->dsp", off, raw_bytes.hex(), True, "BEGIN_FW_UPDATE (requires GP7[8] high)", fields)

        return DecodedFrame("ifdsp", "main->dsp", off, raw_bytes.hex(), False,
                            f"UNKNOWN_IFDSP_CMD 0x{cmd:02X}", fields, error=f"unknown IF DSP command 0x{cmd:02X}")

    def decode_status_word(self, word: int, off: int = 0, raw: Optional[bytes] = None) -> DecodedFrame:
        raw_bytes = raw if raw is not None else struct.pack(">I", word)
        nib = (word >> 28) & 0xF
        b3 = (word >> 24) & 0xFF
        b2 = (word >> 16) & 0xFF
        b1 = (word >> 8) & 0xFF
        b0 = word & 0xFF
        fields: Dict[str, Any] = {"tag_nibble": f"0x{nib:X}", "word": f"0x{word:08X}"}

        if nib == 0x0:
            flags = {
                "cw_sidetone_active": bool(b3 & 0x02),
                "rf_env_nonzero": bool(b1 & 0x80),
                "voice_squelch_detected": bool(b1 & 0x20),
                "voice_playing": bool(b1 & 0x01),
                "beep_sounding": bool(b0 & 0x40),
                "vox_triggered": bool(b0 & 0x20),
                "anti_vox_active": bool(b0 & 0x10),
                "tx_9600_overload": bool(b0 & 0x08),
            }
            active = [k for k, v in flags.items() if v]
            fields["flags"] = flags
            return DecodedFrame("ifdsp", "dsp->main", off, raw_bytes.hex(), True, f"STATUS_FLAGS [{','.join(active)}]", fields)
        if nib == 0x1:
            s_meter = (word >> 16) & 0x3FF
            fields.update({"s_meter": s_meter, "block_counter": b1, "fm_noise": b0})
            return DecodedFrame("ifdsp", "dsp->main", off, raw_bytes.hex(), True,
                                f"RX_METERS s={s_meter} blk={b1} fm_noise={b0}", fields)
        if nib == 0x2:
            fields["speech_comp_level"] = b2
            return DecodedFrame("ifdsp", "dsp->main", off, raw_bytes.hex(), True, f"TX_METER comp={b2}", fields)
        if nib == 0x7:
            valid = bool(word & (1 << 15))
            err_hz = sign_extend(word & 0x3FF, 10)
            fields.update({"valid": valid, "cw_error_hz": err_hz})
            return DecodedFrame("ifdsp", "dsp->main", off, raw_bytes.hex(), True,
                                f"CW_TUNING valid={valid} err={err_hz:+d}Hz", fields)
        if nib == 0x8:
            s_meter = (word >> 16) & 0x3FF
            fields.update({"s_meter": s_meter, "failed": bool(b1 & 0x02), "busy": bool(b1 & 0x01), "result_if_gain": b0})
            return DecodedFrame("ifdsp", "dsp->main", off, raw_bytes.hex(), True,
                                f"SINAD_STATUS s={s_meter} busy={bool(b1&1)} fail={bool(b1&2)} if_gain={b0}", fields)
        if nib == 0xF:
            c0, c1, c2 = chr(b2) if 0x20 <= b2 <= 0x7E else "?", chr(b1) if 0x20 <= b1 <= 0x7E else "?", chr(b0) if 0x20 <= b0 <= 0x7E else "?"
            ver = f"{c0}{c1}{c2}{b3 & 0xF:X}"
            fields["version"] = ver
            return DecodedFrame("ifdsp", "dsp->main", off, raw_bytes.hex(), True, f"VERSION {ver}", fields)

        return DecodedFrame("ifdsp", "dsp->main", off, raw_bytes.hex(), False,
                            f"UNKNOWN_IFDSP_REPLY nibble=0x{nib:X}", fields, error=f"unknown IF DSP status nibble 0x{nib:X}")


def decode_ifdsp_i2c_audio_block(block: bytes, direction: str = "record") -> DecodedFrame:
    """Summarize a 160-byte (80 x int16 PCM @ 8 kHz, 10 ms) I2C 0x55 audio block."""
    if len(block) != 160:
        return DecodedFrame("ifdsp_i2c", direction, 0, block[:16].hex(), False,
                            f"invalid I2C audio block length {len(block)} (expected 160)", error="expected 160 bytes")
    samples = struct.unpack("<80h", block)
    peak = max(abs(s) for s in samples)
    return DecodedFrame(
        "ifdsp_i2c", direction, 0, block[:16].hex() + "...", True,
        f"I2C_0x55_AUDIO 80 samples @ 8kHz peak={peak}",
        {"i2c_addr_7bit": "0x55", "sample_count": 80, "peak_abs": peak, "min": min(samples), "max": max(samples)},
    )


# ---------------------------------------------------------------------------
# Protocol 4: Main CPU <-> DV DSP (McSPI Mode 3, [len][cmd][payload][FF])
# ---------------------------------------------------------------------------

DV_MAIN_TO_DSP_SPECS: Dict[Tuple[int, int], Tuple[str, Optional[str]]] = {
    (0x03, 0x00): ("LINK_START_VER_REQ", None),
    (0x04, 0x01): ("MODE_FLAGS", None),
    (0x29, 0x03): ("TX_DSTAR_HEADER", None),
    (0x03, 0x05): ("SET_DSQL_CODE", None),
    (0x08, 0x07): ("TX_SLOW_DATA", None),
    (0x12, 0x30): ("MODEM_PARAMS_8xU16", None),
    (0x0C, 0x31): ("SYNC_PARAMS_5xU16", None),
    (0x04, 0x40): ("TEST_MODE", "Main 0xFFF458BE bug: blocked while 0xDC61==0 && 0xDC62==0"),
    (0x04, 0xC1): ("ENTER_FLASH_LOADER", None),
    (0x0A, 0xCF): ("FLASH_LOADER_DATA", None),
    # Unused / DSP-bugged / Main-only commands
    (0x04, 0x0A): ("CLOCK_MULT_UNUSED", "DSP bug: passes key 0x040A instead of payload, replies 04 0B 04 0A"),
    (0xA2, 0x10): ("PCM_PLAYBACK_UNUSED", "accepted by DSP, never sent by Main"),
    (0x08, 0x12): ("AMBE_PLAYBACK_UNUSED", "Main has setter only, no sender"),
    (0x04, 0x14): ("REC_PLAY_GAIN_UNUSED", "accepted by DSP, never sent by Main"),
    (0x04, 0x15): ("SPK_MIC_GAIN_UNUSED", "accepted by DSP, never sent by Main"),
    (0x04, 0x16): ("TONE_FILTER_UNUSED", "accepted by DSP, never sent by Main"),
    (0x0E, 0x22): ("TX_DD_BLOCK_UNUSED", "accepted by DSP, never sent by Main"),
    (0x04, 0x20): ("MAIN_ONLY_0x20", "Main has unused sender; ignored by DV DSP"),
    (0x07, 0x21): ("MAIN_ONLY_0x21", "Main has unused sender; ignored by DV DSP"),
    (0x03, 0x50): ("MAIN_ONLY_0x50", "Main has unused sender (blocked by 0xDC63 bug); ignored by DV DSP"),
}

DV_DSP_TO_MAIN_SPECS: Dict[Tuple[int, int], Tuple[str, Optional[str]]] = {
    (0x0E, 0x00): ("VERSION_INFO", None),
    (0x04, 0x02): ("STATUS", None),
    (0x2C, 0x04): ("RX_DSTAR_HEADER", None),
    (0x03, 0x06): ("RX_DSQL_CODE", None),
    (0x08, 0x08): ("RX_SLOW_DATA", None),
    (0x04, 0x09): ("BER_REPORT", None),
    (0x04, 0x0B): ("CLOCK_MULT_REPLY", "never sent in practice; 04 0A bug echoes 04 0A"),
    (0x02, 0xC1): ("FLASH_LOADER_ACK", None),
    (0x02, 0xCE): ("FLASH_DATA_ACK", None),
    (0x03, 0xC0): ("UNUSED_MAIN_ACCEPT_C0", "in Main RX whitelist; never sent by DSP"),
    (0x07, 0xCC): ("UNUSED_MAIN_ACCEPT_CC", "in Main RX whitelist; never sent by DSP"),
    (0xA3, 0x11): ("PCM_RECORD_REJECTED", "len 0xA3 > Main RX max 0x30"),
    (0x08, 0x13): ("AMBE_RECORD_BUG", "DV DSP 0x00012EBC bug: transmits zeroed +0x46 instead of ring +0x637; rejected by Main"),
    (0x0E, 0x23): ("DD_RX_BUG", "DV DSP 0x00012EBC bug: transmits from +0x40 instead of +0x4C; rejected by Main"),
    (0x10, 0x51): ("DEBUG_REPORT_REJECTED", "len 0x10 rejected by Main RX (accepts 0x51 len 3..10 only)"),
}


class DvDspLinkDecoder:
    """Passive decoder for Main <-> DV DSP SPI Mode 3 frames ([len][cmd][payload][FF])."""

    def decode_stream(self, data: bytes, direction: str = "auto") -> List[DecodedFrame]:
        frames: List[DecodedFrame] = []
        n = len(data)
        i = 0
        while i < n:
            if data[i] == 0xFF:
                i += 1
                continue
            start = i
            length = data[i]
            if length < 2 or length > 0xA5:
                frames.append(DecodedFrame("dvdsp", direction, start, bytes([length]).hex(), False,
                                           f"invalid frame length 0x{length:02X} (resync to 0xFF)",
                                           error=f"length 0x{length:02X} out of valid range"))
                i += 1
                while i < n and data[i] != 0xFF:
                    i += 1
                continue
            total_wire = length + 1  # includes trailing 0xFF
            if start + total_wire > n:
                raw = data[start:n]
                frames.append(DecodedFrame("dvdsp", direction, start, raw.hex(), False,
                                           f"truncated DV DSP frame (need {total_wire}B, got {len(raw)}B)",
                                           error="truncated frame"))
                break
            raw = data[start:start + total_wire]
            if raw[-1] != 0xFF:
                frames.append(DecodedFrame("dvdsp", direction, start, raw.hex(), False,
                                           f"missing trailing 0xFF (got 0x{raw[-1]:02X}, resyncing)",
                                           error="missing trailing 0xFF"))
                i = start + 1
                while i < n and data[i] != 0xFF:
                    i += 1
                continue
            i = start + total_wire
            frames.append(self._decode_frame(length, raw[1], raw[2:-1], direction, start, raw))
        return frames

    def _decode_frame(self, length: int, cmd: int, payload: bytes, direction: str, start: int, raw: bytes) -> DecodedFrame:
        key = (length, cmd)
        eff_dir = direction
        if eff_dir == "auto":
            if key in DV_MAIN_TO_DSP_SPECS and key not in DV_DSP_TO_MAIN_SPECS:
                eff_dir = "tx"
            elif key in DV_DSP_TO_MAIN_SPECS and key not in DV_MAIN_TO_DSP_SPECS:
                eff_dir = "rx"
            elif cmd == 0x51 and 3 <= length <= 10:
                eff_dir = "rx"
            else:
                eff_dir = "tx"

        warns: List[str] = []
        fields: Dict[str, Any] = {"len": length, "cmd": f"0x{cmd:02X}", "payload_hex": payload.hex()}

        if eff_dir in ("tx", "main->dsp"):
            if key not in DV_MAIN_TO_DSP_SPECS:
                return DecodedFrame("dvdsp", "main->dsp", start, raw.hex(), False,
                                    f"UNKNOWN_MAIN_TO_DV len=0x{length:02X} cmd=0x{cmd:02X}", fields,
                                    error=f"unknown Main->DV pair (0x{length:02X}, 0x{cmd:02X})")
            name, warn = DV_MAIN_TO_DSP_SPECS[key]
            if warn:
                warns.append(warn)
            if cmd == 0x01:
                m1, m2 = payload[0], payload[1]
                fields["m1"] = {
                    "tx": bool(m1 & 0x01), "end_slow_data": bool(m1 & 0x02), "reset_rx": bool(m1 & 0x04),
                    "rx_on": bool(m1 & 0x08), "mic_mute": bool(m1 & 0x10), "rec_mute": bool(m1 & 0x20),
                    "path": (m1 >> 6) & 0x03,
                }
                fields["m2"] = {
                    "dv": bool(m2 & 0x01), "rec_src_tx": bool(m2 & 0x02), "record": bool(m2 & 0x04),
                    "playback": bool(m2 & 0x08), "pcm_mode": bool(m2 & 0x10), "b5_stored": bool(m2 & 0x20),
                    "ambe_to_spk": bool(m2 & 0x40), "ber_reports": bool(m2 & 0x80),
                }
            elif cmd == 0x03:
                fields["header"] = self._decode_dstar_header(payload)
            elif cmd == 0x05:
                fields["dsql_code"] = None if payload[0] == 0xFF else payload[0]
            elif cmd == 0x07:
                fields.update({"slow_type": f"0x{payload[0]:02X}", "slow_data_hex": payload[1:].hex()})
            elif cmd == 0x30:
                fields["modem_params_u16"] = list(struct.unpack(">8H", payload))
            elif cmd == 0x31:
                fields["sync_params_u16"] = list(struct.unpack(">5H", payload))
            elif cmd == 0x40:
                fields.update({"test_pattern": payload[0], "debug_replay": payload[1]})
            elif cmd == 0xC1:
                fields["key_valid"] = (payload == b"\x33\x93")
                if not fields["key_valid"]:
                    warns.append("flash loader key != 33 93")
            return DecodedFrame("dvdsp", "main->dsp", start, raw.hex(), True, f"{name} (len={length})", fields, warnings=warns)

        # DSP -> Main
        if cmd == 0x51 and 3 <= length <= 10:
            return DecodedFrame("dvdsp", "dsp->main", start, raw.hex(), True,
                                f"DEBUG_51 (len={length})", fields)
        if key not in DV_DSP_TO_MAIN_SPECS:
            return DecodedFrame("dvdsp", "dsp->main", start, raw.hex(), False,
                                f"UNKNOWN_DV_TO_MAIN len=0x{length:02X} cmd=0x{cmd:02X}", fields,
                                error=f"unknown DV->Main pair (0x{length:02X}, 0x{cmd:02X})")
        name, warn = DV_DSP_TO_MAIN_SPECS[key]
        if warn:
            warns.append(warn)
        if cmd == 0x02:
            s1, s2 = payload[0], payload[1]
            fields["status"] = {
                "tx": bool(s1 & 0x01), "dv_signal": bool(s1 & 0x02), "rx_end": bool(s1 & 0x04),
                "packet_loss": bool(s1 & 0x20), "playback_busy": bool(s1 & 0x40), "end_reason": s2,
            }
        elif cmd == 0x04:
            hdr = self._decode_dstar_header(payload[:39])
            crc = struct.unpack(">H", payload[39:41])[0]
            res = payload[41]
            hdr["crc_hex"] = f"0x{crc:04X}"
            hdr["result"] = {
                "raw": f"0x{res:02X}", "status_copy": res & 0x07,
                "invalid": bool(res & 0x08), "rebuilt_from_slow_data": bool(res & 0x10),
            }
            fields["header"] = hdr
        elif cmd == 0x06:
            fields["rx_dsql_code"] = payload[0]
        elif cmd == 0x08:
            fields.update({"slow_type": f"0x{payload[0]:02X}", "slow_data_hex": payload[1:].hex()})
        elif cmd == 0x09:
            fields["ber_raw_hex"] = payload.hex()
        return DecodedFrame("dvdsp", "dsp->main", start, raw.hex(), True, f"{name} (len={length})", fields, warnings=warns)

    @staticmethod
    def _decode_dstar_header(hdr39: bytes) -> Dict[str, Any]:
        return {
            "flags_hex": hdr39[0:3].hex(),
            "rpt2": safe_ascii(hdr39[3:11]),
            "rpt1": safe_ascii(hdr39[11:19]),
            "ur": safe_ascii(hdr39[19:27]),
            "my": safe_ascii(hdr39[27:35]),
            "my_ext": safe_ascii(hdr39[35:39]),
        }


# ---------------------------------------------------------------------------
# Protocol 5A: PC <-> Main CPU Firmware Updater (Rolling-XOR + FE..FD)
# ---------------------------------------------------------------------------

UPDATER_TARGETS: Dict[bytes, Dict[str, Any]] = {
    b"ICOM3393M": {"name": "Main CPU (RX610)", "page_size": 256, "c1_valid": {0x1E, 0x28, 0x63}},
    b"ICOM3393F": {"name": "Controller CPU (STM32)", "page_size": 128, "c1_valid": {20, 30, 99}},
    b"ICOM3393S": {"name": "Sub CPU (H8S)", "page_size": 256, "c1_valid": {0x1E, 0x28, 0x63}},
    b"ICOM3393D": {"name": "DV DSP (C55x)", "page_size": 256, "c1_valid": None},
    b"ICOM3393I": {"name": "IF DSP (C6745)", "page_size": 256, "c1_valid": None},
}

UPDATER_SELECTORS: Dict[int, str] = {
    0x00: "Main CPU update",
    0x01: "Sub CPU bridge",
    0x02: "Controller bridge",
    0x03: "DSP update (exit after IF restart)",
    0x04: "DSP update (stay)",
    0x05: "Read all versions (36 chars)",
    0x06: "2s wait + WDT reset",
}


class UpdaterRollingXor:
    """Passive rolling-XOR stream decryptor matching IC-7100 bootloaders/loaders."""

    def __init__(self, key: int, counter: int = 0x5D) -> None:
        self.key = key & 0xFF
        self.counter = counter & 0xFF

    @classmethod
    def from_challenge(cls, c0: int, c1: int) -> "UpdaterRollingXor":
        return cls(key=(c0 ^ c1) & 0xFF, counter=0x5D)

    def decrypt_bytes(self, cipher: bytes) -> bytes:
        out = bytearray(len(cipher))
        key = self.key
        ctr = self.counter
        for idx, c in enumerate(cipher):
            plain = c ^ ((key + ctr) & 0xFF)
            out[idx] = plain
            key = plain
            ctr = (ctr + 1) & 0xFF
        self.key = key
        self.counter = ctr
        return bytes(out)


class UpdaterStreamDecoder:
    """Passive decoder for IC-7100 updater handshakes & decrypted FE..FD packets."""

    def decode_handshake(self, pc_tx: bytes) -> DecodedFrame:
        """Decode a PC->Target cleartext handshake prefix: <TargetID 9B> 00 <c0> <c1> [ver 8B]."""
        if len(pc_tx) < 12:
            return DecodedFrame("updater", "pc->target", 0, pc_tx.hex(), False,
                                "handshake too short (<12 bytes)", error="handshake requires at least 12 bytes")
        tid = pc_tx[:9]
        if tid not in UPDATER_TARGETS:
            return DecodedFrame("updater", "pc->target", 0, pc_tx.hex(), False,
                                f"unknown target ID {safe_ascii(tid)!r}", error="unknown target ID")
        if pc_tx[9] != 0x00:
            return DecodedFrame("updater", "pc->target", 0, pc_tx.hex(), False,
                                f"expected 0x00 after target ID, got 0x{pc_tx[9]:02X}", error="missing 0x00 sync byte")
        c0 = pc_tx[10]
        c1 = pc_tx[11]
        spec = UPDATER_TARGETS[tid]
        warns: List[str] = []
        if spec["c1_valid"] is not None and c1 not in spec["c1_valid"]:
            warns.append(f"c1=0x{c1:02X} not in accepted set for {spec['name']}")
        fields: Dict[str, Any] = {
            "target_id": tid.decode("ascii"),
            "target_name": spec["name"],
            "c0": f"0x{c0:02X}",
            "expected_c0_reply": f"0x{(~c0) & 0xFF:02X}",
            "c1": f"0x{c1:02X}",
            "init_key": f"0x{(c0 ^ c1) & 0xFF:02X}",
            "init_counter": "0x5D",
        }
        if len(pc_tx) >= 20:
            ver = safe_ascii(pc_tx[12:20])
            fields["version_tag"] = ver
            if spec["c1_valid"] is not None and ver == "0.00-000":
                warns.append("MCU targets reject version 0.00-000")
        return DecodedFrame("updater", "pc->target", 0, pc_tx.hex(), True,
                            f"HANDSHAKE {tid.decode('ascii')} c0=0x{c0:02X} c1=0x{c1:02X} key=0x{(c0^c1)&0xFF:02X}",
                            fields, warnings=warns)

    def decode_packets(self, stream: bytes, cipher: Optional[UpdaterRollingXor] = None) -> List[DecodedFrame]:
        """Decode (optionally rolling-XOR decrypting first) updater FE..FD packets."""
        plain = cipher.decrypt_bytes(stream) if cipher is not None else stream
        frames: List[DecodedFrame] = []
        n = len(plain)
        i = 0
        while i < n:
            if plain[i] != 0xFE:
                i += 1
                continue
            start = i
            i += 1
            payload = bytearray()
            esc = False
            error: Optional[str] = None
            closed = False
            while i < n:
                b = plain[i]
                if b == 0xFE:
                    error = "truncated updater packet interrupted by 0xFE"
                    break
                if b == 0xFD:
                    if esc:
                        error = "truncated escape before 0xFD"
                    i += 1
                    closed = True
                    break
                if esc:
                    if b in (0x0D, 0x0E, 0x0F):
                        payload.append(0xF0 | b)
                        esc = False
                    else:
                        error = f"invalid escape byte 0x{b:02X} after 0xFF"
                        i += 1
                        while i < n and plain[i] not in (0xFE, 0xFD):
                            i += 1
                        if i < n and plain[i] == 0xFD:
                            i += 1
                        break
                elif b == 0xFF:
                    esc = True
                else:
                    payload.append(b)
                i += 1
            else:
                if not closed and error is None:
                    error = "truncated updater packet (missing 0xFD)"

            raw = plain[start:i]
            if error is not None:
                frames.append(DecodedFrame("updater", "pc->target", start, raw.hex(), False, f"MALFORMED: {error}", error=error))
                continue
            frames.append(self._decode_packet(bytes(payload), start, raw))
        return frames

    @staticmethod
    def _decode_packet(payload: bytes, start: int, raw: bytes) -> DecodedFrame:
        if not payload:
            return DecodedFrame("updater", "pc->target", start, raw.hex(), False, "empty updater packet", error="empty payload")
        cmd = payload[0]
        body = payload[1:]
        if cmd in (0x00, 0x08):
            if len(body) < 4:
                return DecodedFrame("updater", "pc->target", start, raw.hex(), False,
                                    f"cmd 0x{cmd:02X} too short", error="missing 3-byte address + data")
            addr = (body[0] << 16) | (body[1] << 8) | body[2]
            page = body[3:]
            name = "WRITE_PAGE" if cmd == 0x00 else "COMPARE_BOOT_PAGE"
            warns = []
            if len(page) not in (128, 256):
                warns.append(f"unusual page data length {len(page)} (expected 128 or 256)")
            return DecodedFrame("updater", "pc->target", start, raw.hex(), True,
                                f"{name} addr=0x{addr:06X} len={len(page)}",
                                {"cmd": f"0x{cmd:02X}", "addr": f"0x{addr:06X}", "data_len": len(page)},
                                warnings=warns)
        if cmd == 0x01:
            if len(body) != 2:
                return DecodedFrame("updater", "pc->target", start, raw.hex(), False,
                                    f"CHECKSUM bad length {len(body)}", error="cmd 0x01 requires 2 checksum bytes")
            csum = (body[0] << 8) | body[1]
            return DecodedFrame("updater", "pc->target", start, raw.hex(), True,
                                f"VERIFY_CHECKSUM 0x{csum:04X}",
                                {"cmd": "0x01", "checksum_u16": f"0x{csum:04X}"})
        if cmd == 0x0F:
            if len(body) != 1:
                return DecodedFrame("updater", "pc->target", start, raw.hex(), False,
                                    f"END_SESSION bad length {len(body)}", error="cmd 0x0F requires 1 mode byte")
            mode = body[0]
            mode_name = {0x00: "RESET", 0x01: "EXIT/RESTART"}.get(mode, f"0x{mode:02X}")
            return DecodedFrame("updater", "pc->target", start, raw.hex(), True,
                                f"END_SESSION mode={mode_name}",
                                {"cmd": "0x0F", "mode": mode_name})
        return DecodedFrame("updater", "pc->target", start, raw.hex(), False,
                            f"UNKNOWN_UPDATER_CMD 0x{cmd:02X}", {"cmd": f"0x{cmd:02X}"},
                            error=f"unknown updater command 0x{cmd:02X}")


# ---------------------------------------------------------------------------
# Protocol 5B: Serial Cloning (FE FE <to> <from> <cmd> ... FD) & ICF Files
# ---------------------------------------------------------------------------

CLONE_LEN_LIMITS: Dict[int, Tuple[int, int]] = {
    0xE0: (9, 9), 0xE1: (47, 47), 0xE2: (9, 9), 0xE3: (9, 10),
    0xE4: (17, 81), 0xE5: (16, 16), 0xE6: (6, 6), 0xE8: (10, 28),
}


class CloneProtocolDecoder:
    """Passive decoder for IC-7100 serial clone frames (FE FE <to> <from> <cmd> ... FD)."""

    def decode_stream(self, data: bytes, direction: str = "auto") -> List[DecodedFrame]:
        frames: List[DecodedFrame] = []
        n = len(data)
        i = 0
        while i < n:
            if i + 1 < n and data[i] == 0xFE and data[i + 1] == 0xFE:
                start = i
                end_idx = data.find(0xFD, start + 2)
                next_fe = data.find(b"\xFE\xFE", start + 2)
                if end_idx == -1 or (next_fe != -1 and next_fe < end_idx):
                    stop = next_fe if next_fe != -1 else n
                    raw = data[start:stop]
                    frames.append(DecodedFrame("clone", direction, start, raw.hex(), False,
                                               "truncated clone frame (missing 0xFD)", error="missing 0xFD"))
                    i = stop
                    continue
                raw = data[start:end_idx + 1]
                i = end_idx + 1
                frames.append(self._decode_frame(raw, start))
            else:
                i += 1
        return frames

    @staticmethod
    def _model_ok(m4: bytes) -> bool:
        if len(m4) != 4:
            return False
        hi_ok = m4[0:2] in (b"\x33\x93", b"\x00\x00")
        lo_ok = m4[2:4] in (b"\x00\x01", b"\x00\x00")
        return hi_ok and lo_ok

    def _decode_frame(self, raw: bytes, start: int) -> DecodedFrame:
        if len(raw) < 6:
            return DecodedFrame("clone", "auto", start, raw.hex(), False, "clone frame < 6 bytes", error="frame too short")
        to_addr, from_addr, cmd = raw[2], raw[3], raw[4]
        payload = raw[5:-1]
        eff_dir = "to_radio" if to_addr == 0xEE else ("from_radio" if from_addr == 0xEE else "unknown")
        # Length counted with one FE (table 0xFFF9824B) = len(raw) - 1
        one_fe_len = len(raw) - 1
        fields: Dict[str, Any] = {
            "to": f"0x{to_addr:02X}", "from": f"0x{from_addr:02X}", "cmd": f"0x{cmd:02X}",
            "one_fe_len": one_fe_len,
        }
        warns: List[str] = []
        if cmd in CLONE_LEN_LIMITS:
            lo, hi = CLONE_LEN_LIMITS[cmd]
            if not (lo <= one_fe_len <= hi):
                return DecodedFrame("clone", eff_dir, start, raw.hex(), False,
                                    f"cmd 0x{cmd:02X} length {one_fe_len} outside [{lo}..{hi}]",
                                    fields, error="frame length out of allowed bounds")

        if cmd == 0xE0:
            ok = self._model_ok(payload)
            fields["model_hex"] = payload.hex()
            return DecodedFrame("clone", eff_dir, start, raw.hex(), ok,
                                f"CLONE_ID_REQ model={payload.hex()}", fields,
                                error=None if ok else "model mismatch")
        if cmd == 0xE1:
            model = payload[:4]
            comment = safe_ascii(payload[6:22])
            fw_tag = safe_ascii(payload[-8:])
            fields.update({"model_hex": model.hex(), "comment": comment, "fw_tag": fw_tag})
            return DecodedFrame("clone", eff_dir, start, raw.hex(), True,
                                f"CLONE_ID_REPLY model={model.hex()} fw={fw_tag!r}", fields)
        if cmd == 0xE2:
            ok = self._model_ok(payload)
            fields["model_hex"] = payload.hex()
            return DecodedFrame("clone", eff_dir, start, raw.hex(), ok,
                                f"CLONE_READ_REQ model={payload.hex()}", fields,
                                error=None if ok else "model mismatch")
        if cmd == 0xE3:
            ok = self._model_ok(payload[:4])
            fields["model_hex"] = payload[:4].hex()
            if len(payload) == 5:
                fields["option_byte"] = payload[4]
            return DecodedFrame("clone", eff_dir, start, raw.hex(), ok,
                                f"CLONE_IMAGE_START model={payload[:4].hex()}", fields,
                                error=None if ok else "model mismatch")
        if cmd == 0xE4:
            try:
                ascii_hex = payload.decode("ascii")
                raw_bin = bytes.fromhex(ascii_hex)
            except (UnicodeDecodeError, ValueError) as exc:
                return DecodedFrame("clone", eff_dir, start, raw.hex(), False,
                                    f"E4 invalid ASCII hex: {exc}", fields, error="invalid ASCII hex")
            if len(raw_bin) < 6:
                return DecodedFrame("clone", eff_dir, start, raw.hex(), False,
                                    "E4 decoded record too short", fields, error="short E4 record")
            addr = struct.unpack(">I", raw_bin[0:4])[0]
            rec_len = raw_bin[4]
            rec_data = raw_bin[5:-1]
            rx_csum = raw_bin[-1]
            calc_csum = (-sum(raw_bin[:-1])) & 0xFF
            fields.update({
                "addr": f"0x{addr:08X}", "rec_len": rec_len, "data_hex": rec_data.hex(),
                "checksum_rx": f"0x{rx_csum:02X}", "checksum_calc": f"0x{calc_csum:02X}",
            })
            if rec_len > 0x20 or len(rec_data) != rec_len:
                return DecodedFrame("clone", eff_dir, start, raw.hex(), False,
                                    f"E4 length mismatch (hdr={rec_len}, actual={len(rec_data)})",
                                    fields, error="E4 data length mismatch")
            if addr > 0x1DF3F:
                warns.append(f"address 0x{addr:05X} exceeds NV image end 0x1DF3F")
            if rx_csum != calc_csum:
                return DecodedFrame("clone", eff_dir, start, raw.hex(), False,
                                    f"E4 CHECKSUM MISMATCH addr=0x{addr:05X} rx=0x{rx_csum:02X} calc=0x{calc_csum:02X}",
                                    fields, warnings=warns, error="E4 checksum mismatch")
            return DecodedFrame("clone", eff_dir, start, raw.hex(), True,
                                f"CLONE_DATA addr=0x{addr:05X} len={rec_len} csum=OK", fields, warnings=warns)
        if cmd == 0xE5:
            if not payload.startswith(b"Icom Inc.") or len(payload) != 11:
                return DecodedFrame("clone", eff_dir, start, raw.hex(), False,
                                    "E5 invalid signature or length", fields, error="bad E5 signature")
            try:
                count_mod256 = int(payload[9:11].decode("ascii"), 16)
            except (UnicodeDecodeError, ValueError):
                return DecodedFrame("clone", eff_dir, start, raw.hex(), False,
                                    "E5 invalid hex record count", fields, error="bad E5 count hex")
            fields["record_count_mod256"] = count_mod256
            return DecodedFrame("clone", eff_dir, start, raw.hex(), True,
                                f"CLONE_IMAGE_END count_mod256={count_mod256}", fields)
        if cmd == 0xE6:
            res = payload[0]
            res_name = {0x00: "ACCEPTED", 0x01: "FAILED"}.get(res, f"0x{res:02X}")
            fields["result"] = res_name
            return DecodedFrame("clone", eff_dir, start, raw.hex(), res in (0, 1),
                                f"CLONE_RESULT {res_name}", fields,
                                error=None if res in (0, 1) else "unknown E6 result")
        if cmd == 0xE8:
            model = payload[:4]
            rest = payload[4:]
            ok = self._model_ok(model)
            fields["model_hex"] = model.hex()
            if rest == b"\x00\x00\x02\x00":
                action = "BAUD_9600"
            elif rest == b"\x00\x00\x02\x01":
                action = "BAUD_38400"
            elif rest == b"\x03":
                action = "STOP"
            else:
                action = f"OTHER({rest.hex()})"
            fields["action"] = action
            return DecodedFrame("clone", eff_dir, start, raw.hex(), ok,
                                f"CLONE_LINK_CTRL {action}", fields, error=None if ok else "model mismatch")

        return DecodedFrame("clone", eff_dir, start, raw.hex(), False,
                            f"UNKNOWN_CLONE_CMD 0x{cmd:02X}", fields, error=f"unknown clone cmd 0x{cmd:02X}")


def check_icf_etcdata(val: int) -> Tuple[bool, int, int, int]:
    """Verify #EtcData 32-bit word exactly as sub_FFF0DA02 does.

    Returns (valid, region_5bit, calc_popcount_mod8, stored_check_bits).
    """
    region = (val >> 18) & 0x1F
    ones = 0
    for bit in range(1, 31):  # sub_FFF0DA02 loops uVar2 = 1..30 (bit 31 excluded)
        if bit not in (3, 6):
            ones += (val >> bit) & 1
    stored = (((val >> 6) & 1) << 2) | (((val >> 3) & 1) << 1) | (val & 1)
    return (ones & 7) == stored, region, ones & 7, stored


def verify_icf_text(text: str) -> DecodedFrame:
    """Passively parse and verify an IC-7100 .icf file (#EtcData + #CD MD5)."""
    lines = [ln.rstrip("\r") for ln in text.splitlines() if ln.strip() != ""]
    if not lines:
        return DecodedFrame("icf", "file", 0, "", False, "empty ICF file", error="empty file")

    md5 = hashlib.md5(b"\x33\x33\x99\x33\x33\x93")
    fields: Dict[str, Any] = {"model_line": lines[0], "data_records": 0}
    warns: List[str] = []
    if lines[0] != "33930001":
        return DecodedFrame("icf", "file", 0, "", False, f"unexpected model header {lines[0]!r}", fields, error="bad model header")

    cd_hex: Optional[str] = None
    etc_ok: Optional[bool] = None
    for idx, ln in enumerate(lines[1:], start=2):
        if ln.startswith("#Comment="):
            fields["comment"] = ln[9:]
        elif ln.startswith("#MapRev="):
            fields["map_rev"] = ln[8:]
            if ln[8:] not in ("1", "2"):
                warns.append(f"unexpected MapRev {ln[8:]!r}")
        elif ln.startswith("#EtcData="):
            raw_etc = ln[9:]
            try:
                etc_val = int(raw_etc, 16)
            except ValueError:
                return DecodedFrame("icf", "file", 0, "", False, f"invalid #EtcData hex on line {idx}", fields, error="bad #EtcData")
            etc_ok, region, calc_c, stored_c = check_icf_etcdata(etc_val)
            fields["etcdata"] = {
                "raw": raw_etc, "region_5bit": region, "valid": etc_ok,
                "calc_check": calc_c, "stored_check": stored_c,
            }
        elif ln.startswith("#CD="):
            cd_hex = ln[4:].strip().upper()
        elif ln.startswith("#"):
            warns.append(f"unknown header directive on line {idx}: {ln}")
        else:
            try:
                rec = bytes.fromhex(ln)
            except ValueError:
                return DecodedFrame("icf", "file", 0, "", False, f"invalid hex data line {idx}", fields, error="bad data hex")
            if len(rec) < 5 or rec[4] != len(rec) - 5 or rec[4] > 0x20:
                return DecodedFrame("icf", "file", 0, "", False, f"bad record length on line {idx}", fields, error="bad record length")
            md5.update(rec)
            fields["data_records"] += 1

    calc_md5 = md5.hexdigest().upper()
    fields["md5_calc"] = calc_md5
    fields["md5_file"] = cd_hex
    errors: List[str] = []
    if etc_ok is False:
        errors.append("#EtcData popcount mismatch")
    if cd_hex is None:
        errors.append("missing #CD MD5 line")
    elif cd_hex != calc_md5:
        errors.append(f"#CD MD5 mismatch (file={cd_hex}, calc={calc_md5})")
    ok = not errors
    summary = f"ICF records={fields['data_records']} md5={'OK' if cd_hex == calc_md5 else 'FAIL'} etc={'OK' if etc_ok is not False else 'FAIL'}"
    return DecodedFrame("icf", "file", 0, "", ok, summary, fields, warnings=warns, error="; ".join(errors) if errors else None)


# ---------------------------------------------------------------------------
# Built-in Self-Test Suite (--selftest)
# ---------------------------------------------------------------------------

def _test_encrypt_updater(plain: bytes, key: int, counter: int = 0x5D) -> bytes:
    """Internal test-vector helper for selftest only (mirrors UpdaterRollingXor)."""
    out = bytearray(len(plain))
    k = key & 0xFF
    c = counter & 0xFF
    for idx, p in enumerate(plain):
        out[idx] = p ^ ((k + c) & 0xFF)
        k = p
        c = (c + 1) & 0xFF
    return bytes(out)


def _escape_fd_ff(payload: bytes) -> bytes:
    out = bytearray([0xFE])
    for b in payload:
        if b >= 0xFD:
            out.extend((0xFF, b & 0x0F))
        else:
            out.append(b)
    out.append(0xFD)
    return bytes(out)


def run_selftest() -> int:
    passed = 0
    failed = 0

    def check(name: str, cond: bool, detail: str = "") -> None:
        nonlocal passed, failed
        if cond:
            passed += 1
            print(f"  [PASS] {name}")
        else:
            failed += 1
            print(f"  [FAIL] {name}: {detail}")

    print("Running IC-7100 inter-CPU protocol decoder selftest...")

    # --- 1. Main <-> Controller ---
    cd = ControllerLinkDecoder()
    # Valid hello + ack + escaped display map containing FD/FE/FF + publish counter + copyright banner
    f_ctrl_tx = (
        b"\xFE\xF0\xFD"
        + b"\xFE\xF1\xFD"
        + _escape_fd_ff(bytes([0x00, 0x04, 0xFD, 0xFE, 0xFF, 0x01]))  # off 0x004..0x007
        + b"\xFE\x03\xAD\x2A\xFD"  # publish counter = 0x2A
        + b"\xFE\x03\xB8ICOM INC. (C)2013\r\n\xFD"
    )
    res = cd.decode_stream(f_ctrl_tx, direction="tx")
    check("controller: TX valid stream count", len(res) == 5 and all(r.ok for r in res), str(res))
    check("controller: TX FF 0D/0E/0F unescape", res[2].fields["decoded"]["led_brightness"] == 0xFD
          and res[2].fields["decoded"]["lcd_backlight"] == 0xFE
          and res[2].fields["decoded"]["lcd_contrast"] == 0xFF
          and res[2].fields["decoded"]["display_mode"] == "normal_screens")
    check("controller: TX publish counter", res[3].fields["decoded"]["publish_counter"] == 0x2A)
    check("controller: TX copyright banner warning", bool(res[4].warnings))

    # Controller -> Main status (keep-alive, dial BE, touch, 0x50 banner)
    f_ctrl_rx = (
        b"\xFE\x00\x03\xFD"  # bootloader mode keep-alive
        + b"\xFE\x17\x12\x34\x02\xFD"  # dial=0x1234, speed=2
        + b"\xFE\x14\x01\x05\x03\xFD"  # touch
        + b"\xFE\x50ICOM INC. (C)2013\xFD"
    )
    res_rx = cd.decode_stream(f_ctrl_rx, direction="rx")
    check("controller: RX status stream", len(res_rx) == 4 and all(r.ok for r in res_rx))
    check("controller: RX bootloader mode", res_rx[0].fields["decoded"]["controller_mode"]["name"] == "bootloader")
    check("controller: RX big-endian dial", res_rx[1].fields["decoded"]["main_dial_counter"] == 0x1234
          and res_rx[1].fields["decoded"]["dial_speed_class"] == 2)
    check("controller: RX touch", res_rx[2].fields["decoded"]["touch"] == {"window": 1, "page": 5, "item": 3})

    # Controller malformed: invalid escape FF 05, truncated frame, out-of-bounds offset
    bad_ctrl = b"\xFE\x00\x01\xFF\x05\xFD" + b"\xFE\x00\x01\x02" + b"\xFE\x03\xB9\x00\xFD"
    res_bad = cd.decode_stream(bad_ctrl, direction="tx")
    check("controller: malformed bad escape + truncated + OOB", len(res_bad) == 3 and all(not r.ok for r in res_bad), str(res_bad))

    # --- 2. Main <-> Sub CPU ---
    sd = SubCpuLinkDecoder()
    # Main->Sub: wake, update, full 16B param block with DA0=0xFB (FF 0B) and DA1=0xFF (FF 0F)
    # Freq 145.000000 MHz -> 01 45 00 00 00, Mode FM (05), RTTY 2125/170 (20), CW pitch 650 (06 50),
    # RIT -120Hz ON (11, 01 20), PB0=1, DA0=0xFB, DA1=0xFF, flags=TX|XFC (0x03)
    sub_tx = (
        b"\xFB\x01\xFE"
        + b"\xFB\x02\xFE"
        + bytes([0xFC, 0x00, 0x01, 0x45, 0x00, 0x00, 0x00, 0x05, 0x20, 0x06, 0x50, 0x11, 0x01, 0x20, 0x01,
                 0xFF, 0x0B, 0xFF, 0x0F, 0x03, 0xFE])
    )
    res_stx = sd.decode_stream(sub_tx, direction="tx")
    check("subcpu: TX wake/update/params", len(res_stx) == 3 and all(r.ok for r in res_stx), str(res_stx))
    pf = res_stx[2].fields
    check("subcpu: TX BCD freq/mode/pitch/RIT/DAC escape",
          pf["freq_hz"] == 145_000_000 and pf["mode"] == "FM" and pf["cw_pitch_hz"] == 650
          and pf["rit_flags"]["negative"] and pf["rit_offset_hz"] == 120
          and pf["da0_tx_level"] == 0xFB and pf["da1_fan_drive"] == 0xFF and pf["flags"]["tx"])

    # Sub->Main: full report + P6 report + FD relay
    sub_rx = (
        b"\xFC\x00\xDE\xAD\xBE\xEF341E00100E00" + (b"\x00" * 16) + b"\x05\xFE"
        + b"\xFC\x20\x01\xFE"
        + b"\xFDHELLO\xFE"
    )
    res_srx = sd.decode_stream(sub_rx, direction="rx")
    check("subcpu: RX full report + P6 + FD relay", len(res_srx) == 3 and all(r.ok for r in res_srx), str(res_srx))
    check("subcpu: RX versions & active-low sense",
          res_srx[0].fields["ver_main"] == "341E00" and res_srx[0].fields["ver_updater"] == "100E00"
          and res_srx[1].fields["port6"]["speaker_phones_plug_b0"] is True
          and res_srx[1].fields["port6"]["remote_mic_plugged_active_low_b1"] is True)

    # Sub malformed: bad escape FF 0A + truncated
    res_sbad = sd.decode_stream(b"\xFC\x0D\xFF\x0A\xFE\xFB\x01", direction="tx")
    check("subcpu: malformed escape + truncated", len(res_sbad) == 2 and all(not r.ok for r in res_sbad))

    # --- 3. Main <-> IF DSP ---
    ifd = IfDspLinkDecoder()
    # Words: 0x00 main flags (TX+AGC+AF_UNMUTE), 0x21 fixed filter (-100Hz = -20*5, sharp, bw=5),
    # 0x22 mode (TX=USB, RX=CW, rise=4ms, ssb_bw=2), 0x43 beep 800Hz dur=10, 0xAF last page commit
    shift_neg20 = (-20) & 0x1FFF
    w_filt = (0x21 << 24) | (shift_neg20 << 11) | 5
    w_tx = struct.pack(">5I", 0x00800500, w_filt, 0x22000212, 0x43500A00, 0xA801025A)
    res_iftx = ifd.decode_stream(w_tx, direction="tx")
    check("ifdsp: TX 5 command words", len(res_iftx) == 5 and all(r.ok for r in res_iftx), str(res_iftx))
    check("ifdsp: TX signed filter shift -100Hz", res_iftx[1].fields["shift_hz"] == -100 and res_iftx[1].fields["bw_index"] == 5)
    check("ifdsp: TX mode + beep + fw update commit",
          res_iftx[2].fields["rx_mode"] == "CW" and res_iftx[2].fields["cw_rise_ms"] == 4
          and res_iftx[3].fields["beep_freq_hz"] == 800
          and res_iftx[4].fields["last_page_commit"] is True and res_iftx[4].fields["page"] == 1)

    # DSP->Main replies: flags, S-meter=512, CW tuning -25Hz valid, Version "3060" (0xF0333036), truncated tail
    cw_neg25 = (-25) & 0x3FF
    w_rx = struct.pack(">4I", 0x02008040, (0x1 << 28) | (512 << 16) | 0x0510, (0x7 << 28) | (1 << 15) | cw_neg25, 0xF0333036) + b"\xAA\xBB"
    res_ifrx = ifd.decode_stream(w_rx, direction="rx")
    check("ifdsp: RX 4 status words + truncated word", len(res_ifrx) == 5 and all(r.ok for r in res_ifrx[:4]) and not res_ifrx[4].ok)
    check("ifdsp: RX S-meter, signed CW err, version 3060",
          res_ifrx[1].fields["s_meter"] == 512 and res_ifrx[2].fields["cw_error_hz"] == -25 and res_ifrx[3].fields["version"] == "3060")
    i2c_res = decode_ifdsp_i2c_audio_block(b"\x00\x01" * 80)
    check("ifdsp: I2C 0x55 160B PCM block", i2c_res.ok and i2c_res.fields["peak_abs"] == 256)
    check("ifdsp: I2C bad length rejected", not decode_ifdsp_i2c_audio_block(b"\x00" * 10).ok)

    # --- 4. Main <-> DV DSP ---
    dvd = DvDspLinkDecoder()
    hdr39 = b"\x00\x00\x00" + b"JP1YIU G" + b"JP1YIU B" + b"CQCQCQ  " + b"JA1ABC  7100"
    dv_tx = (
        b"\xFF\xFF"  # idle bytes
        + b"\x03\x00\x00\xFF"
        + b"\x04\x01\x09\x81\xFF"
        + b"\x29\x03" + hdr39 + b"\xFF"
        + b"\x04\xC1\x33\x93\xFF"
        + b"\x04\x0A\x12\x34\xFF"  # unused/bugged
    )
    res_dvtx = dvd.decode_stream(dv_tx, direction="tx")
    check("dvdsp: TX 5 frames + idle skip", len(res_dvtx) == 5 and all(r.ok for r in res_dvtx), str(res_dvtx))
    check("dvdsp: TX header callsigns & 04 0A bug warning",
          res_dvtx[2].fields["header"]["my"] == "JA1ABC  " and res_dvtx[3].fields["key_valid"] and bool(res_dvtx[4].warnings))

    dv_rx = (
        b"\x04\x02\x02\x00\xFF"
        + b"\x2C\x04" + hdr39 + b"\x12\x34\x10\xFF"
        + b"\x02\xC1\xFF"
        + b"\x08\x13\x01\x02\x03\x04\x05\x06\xFF"  # broken AMBE sender
        + b"\x04\x02\x00\x00\xAA"  # bad trailing byte (not 0xFF)
    )
    res_dvrx = dvd.decode_stream(dv_rx, direction="rx")
    check("dvdsp: RX 4 valid + 1 bad trailing FF", len(res_dvrx) == 5 and all(r.ok for r in res_dvrx[:4]) and not res_dvrx[4].ok, str(res_dvrx))
    check("dvdsp: RX header rebuilt flag & AMBE bug warning",
          res_dvrx[1].fields["header"]["result"]["rebuilt_from_slow_data"] is True and bool(res_dvrx[3].warnings))

    # --- 5A. Firmware Updater (Handshake + Rolling-XOR + FE..FD) ---
    ud = UpdaterStreamDecoder()
    hs_raw = b"ICOM3393M\x00\x5A\x63" + b"1.11-E00"
    hs = ud.decode_handshake(hs_raw)
    check("updater: handshake decode & key derivation", hs.ok and hs.fields["init_key"] == f"0x{0x5A ^ 0x63:02X}" and hs.fields["expected_c0_reply"] == f"0x{(~0x5A) & 0xFF:02X}")

    # Build encrypted stream: write 128B page containing FD/FE/FF + checksum 0x1234 + end session RESET
    page_plain = _escape_fd_ff(bytes([0x00, 0x08, 0x00, 0x10]) + bytes([0xFD, 0xFE, 0xFF]) + bytes(125))
    csum_plain = _escape_fd_ff(bytes([0x01, 0x12, 0x34]))
    end_plain = _escape_fd_ff(bytes([0x0F, 0x00]))
    enc_stream = _test_encrypt_updater(page_plain + csum_plain + end_plain, key=0x5A ^ 0x63, counter=0x5D)
    dec_pkts = ud.decode_packets(enc_stream, cipher=UpdaterRollingXor.from_challenge(0x5A, 0x63))
    check("updater: rolling-XOR decrypt + 3 packets", len(dec_pkts) == 3 and all(p.ok for p in dec_pkts), str(dec_pkts))
    check("updater: page addr/len + checksum + end",
          dec_pkts[0].fields["addr"] == "0x080010" and dec_pkts[0].fields["data_len"] == 128
          and dec_pkts[1].fields["checksum_u16"] == "0x1234" and dec_pkts[2].fields["mode"] == "RESET")

    # --- 5B. Serial Cloning + ICF ---
    cld = CloneProtocolDecoder()
    # Construct valid E4 record: addr 0x00000100, len 4, data 11 22 33 44
    e4_bin = bytes([0x00, 0x00, 0x01, 0x00, 0x04, 0x11, 0x22, 0x33, 0x44])
    e4_csum = (-sum(e4_bin)) & 0xFF
    e4_good = b"\xFE\xFE\xEE\xE0\xE4" + (e4_bin + bytes([e4_csum])).hex().upper().encode("ascii") + b"\xFD"
    e4_bad = b"\xFE\xFE\xEE\xE0\xE4" + (e4_bin + bytes([e4_csum ^ 0x01])).hex().upper().encode("ascii") + b"\xFD"
    clone_stream = (
        b"\xFE\xFE\xEE\xE0\xE0\x33\x93\x00\x01\xFD"
        + b"\xFE\xFE\xEE\xE0\xE8\x33\x93\x00\x01\x00\x00\x02\x01\xFD"
        + e4_good
        + b"\xFE\xFE\xEE\xE0\xE5Icom Inc.01\xFD"
        + b"\xFE\xFE\xE0\xEE\xE6\x00\xFD"
        + e4_bad
    )
    res_cl = cld.decode_stream(clone_stream)
    check("clone: 5 valid frames + 1 bad E4 checksum",
          len(res_cl) == 6 and all(r.ok for r in res_cl[:5]) and not res_cl[5].ok, str(res_cl))
    check("clone: E8 38400 + E4 addr + E5 count",
          res_cl[1].fields["action"] == "BAUD_38400" and res_cl[2].fields["addr"] == "0x00000100"
          and res_cl[3].fields["record_count_mod256"] == 1)

    # ICF verifier: build valid #EtcData (region=5 at bits 22..18 -> 0b00101 has 2 ones; check=2 -> bit 3 set)
    etc_base = (5 << 18)
    _, _, calc_pop, _ = check_icf_etcdata(etc_base)
    etc_valid = etc_base | (((calc_pop >> 2) & 1) << 6) | (((calc_pop >> 1) & 1) << 3) | (calc_pop & 1)
    icf_rec = bytes([0x00, 0x00, 0x00, 0x00, 0x04, 0xAA, 0xBB, 0xCC, 0xDD])
    icf_md5 = hashlib.md5(b"\x33\x33\x99\x33\x33\x93" + icf_rec).hexdigest().upper()
    icf_good = f"33930001\r\n#Comment=TEST\r\n#MapRev=2\r\n#EtcData={etc_valid:08X}\r\n{icf_rec.hex().upper()}\r\n#CD={icf_md5}\r\n"
    icf_bad_md5 = icf_good.replace(icf_md5, "0" * 32)
    icf_bad_etc = icf_good.replace(f"{etc_valid:08X}", f"{(etc_valid ^ 1):08X}")
    r_icf_ok = verify_icf_text(icf_good)
    check("icf: valid #EtcData + #CD MD5", r_icf_ok.ok and r_icf_ok.fields["etcdata"]["region_5bit"] == 5, str(r_icf_ok))
    check("icf: corrupted #CD MD5 rejected", not verify_icf_text(icf_bad_md5).ok)
    check("icf: corrupted #EtcData popcount rejected", not verify_icf_text(icf_bad_etc).ok)

    print(f"\nSelftest result: {passed}/{passed + failed} passed, {failed} failed.")
    return 0 if failed == 0 else 1


# ---------------------------------------------------------------------------
# CLI Entry Point
# ---------------------------------------------------------------------------

def main(argv: Optional[Sequence[str]] = None) -> int:
    parser = argparse.ArgumentParser(description="Passive IC-7100 inter-CPU & host protocol frame decoder.")
    parser.add_argument("--selftest", action="store_true", help="Run built-in self-test suite across all 5 protocols.")
    parser.add_argument("--protocol", choices=["controller", "subcpu", "ifdsp", "ifdsp_i2c", "dvdsp", "updater", "updater_handshake", "clone", "icf"],
                        help="Protocol to decode.")
    parser.add_argument("--dir", dest="direction", default="auto", choices=["auto", "tx", "rx"],
                        help="Traffic direction: tx (Main->peer / PC->target), rx (peer->Main), or auto.")
    parser.add_argument("--hex", dest="hex_str", help="Hex byte string to decode.")
    parser.add_argument("--file", dest="file_path", help="Binary capture (or text .icf) file to decode.")
    parser.add_argument("--c0", type=lambda s: int(s, 0), help="Updater challenge byte c0 (enables rolling-XOR decryption).")
    parser.add_argument("--c1", type=lambda s: int(s, 0), help="Updater access byte c1 (paired with --c0).")
    parser.add_argument("--key", type=lambda s: int(s, 0), help="Initial rolling-XOR key byte (alternative to --c0/--c1).")
    parser.add_argument("--counter", type=lambda s: int(s, 0), default=0x5D, help="Initial rolling-XOR counter (default 0x5D).")
    parser.add_argument("--json", action="store_true", help="Output decoded frames as JSON.")
    args = parser.parse_args(argv)

    if args.selftest:
        return run_selftest()

    if not args.protocol:
        parser.error("specify --protocol <name> or --selftest")
    if not args.hex_str and not args.file_path:
        parser.error("specify --hex <bytes> or --file <path>")

    if args.protocol == "icf":
        text = Path(args.file_path).read_text(encoding="utf-8", errors="replace") if args.file_path else args.hex_str
        results = [verify_icf_text(text)]
    else:
        raw = parse_hex_input(args.hex_str) if args.hex_str else Path(args.file_path).read_bytes()
        if args.protocol == "controller":
            results = ControllerLinkDecoder().decode_stream(raw, direction=args.direction)
        elif args.protocol == "subcpu":
            results = SubCpuLinkDecoder().decode_stream(raw, direction=args.direction)
        elif args.protocol == "ifdsp":
            results = IfDspLinkDecoder().decode_stream(raw, direction=args.direction)
        elif args.protocol == "ifdsp_i2c":
            results = [decode_ifdsp_i2c_audio_block(raw, direction=args.direction)]
        elif args.protocol == "dvdsp":
            results = DvDspLinkDecoder().decode_stream(raw, direction=args.direction)
        elif args.protocol == "updater_handshake":
            results = [UpdaterStreamDecoder().decode_handshake(raw)]
        elif args.protocol == "updater":
            cipher = None
            if args.c0 is not None and args.c1 is not None:
                cipher = UpdaterRollingXor.from_challenge(args.c0, args.c1)
            elif args.key is not None:
                cipher = UpdaterRollingXor(args.key, args.counter)
            results = UpdaterStreamDecoder().decode_packets(raw, cipher=cipher)
        elif args.protocol == "clone":
            results = CloneProtocolDecoder().decode_stream(raw, direction=args.direction)
        else:
            parser.error(f"unsupported protocol {args.protocol}")

    if args.json:
        print(json.dumps([r.to_dict() for r in results], indent=2))
    else:
        for idx, r in enumerate(results):
            status = "OK" if r.ok else "ERR"
            print(f"[{idx:03d}] @0x{r.offset:04X} {r.protocol}({r.direction}) [{status}] {r.summary}")
            for w in r.warnings:
                print(f"      WARN: {w}")
            if r.error:
                print(f"      ERROR: {r.error}")
    return 0 if all(r.ok for r in results) else 1


if __name__ == "__main__":
    sys.exit(main())
