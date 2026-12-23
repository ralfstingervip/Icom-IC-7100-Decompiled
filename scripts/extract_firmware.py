#!/usr/bin/env python3
"""
ICOM IC-7100 Firmware Extractor (Release E5)
Extracts and decrypts all 8 embedded firmware/loader blobs from
Firm/7100_fu_release_e5.exe, verifies checksums, and unpacks
TI C55x boot tables (DV DSP) and TI AIS sections (IF DSP).
"""

import hashlib
import json
import os
import struct
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
UPDATER_PATH = ROOT / "Firm" / "7100_fu_release_e5.exe"
EXTRACTED_DIR = ROOT / "extracted"

# Address translation for .data section in 7100_fu_release_e5.exe:
# .data VA = 0x004A1000, RawOff = 0x0009FC00 -> FileOff = VA - 0x00401400
DATA_VA_TO_RAW = 0x00401400
KEY_VA = 0x006C2140
KEY_LEN = 27
EXPECTED_KEY = b"printf.sprintf.fopen.fclose"

BLOBS = [
    {
        "id": "01_main_loader",
        "name": "main_loader",
        "role": "MAIN CPU RAM Flash Loader",
        "target_id": "ICOM3393M",
        "mcu": "Renesas RX610 (R5F56106WNBG)",
        "arch": "Renesas RXv1 (Big-Endian data)",
        "ida_proc": "rx",
        "header_va": 0x004A3750,
        "load_base": 0x0000027C,
        "expected_size": 880,
        "version": "RAM-loader",
        "csum_mode": "raw",
        "expected_csum16": 0x4DA3,
    },
    {
        "id": "02_controller_loader",
        "name": "controller_loader",
        "role": "CONTROLLER CPU RAM Flash Loader",
        "target_id": "ICOM3393F",
        "mcu": "STMicroelectronics STM32F101VF",
        "arch": "ARM Cortex-M3 (Thumb-2, Little-Endian)",
        "ida_proc": "ARM",
        "header_va": 0x004A3AC8,
        "load_base": 0x20000008,
        "expected_size": 1080,
        "version": "RAM-loader",
        "csum_mode": "raw",
        "expected_csum16": 0xBFF6,
    },
    {
        "id": "03_sub_loader",
        "name": "sub_loader",
        "role": "SUB CPU RAM Flash Loader",
        "target_id": "ICOM3393S",
        "mcu": "Renesas H8S/20102 (R4F20102NFA)",
        "arch": "Renesas H8S/2000 Advanced Mode (Big-Endian)",
        "ida_proc": "h8s300a",
        "header_va": 0x004A3F08,
        "load_base": 0x00FFE0FC,
        "expected_size": 1198,
        "version": "RAM-loader",
        "csum_mode": "raw",
        "expected_csum16": 0xA5BB,
    },
    {
        "id": "04_main_fw",
        "name": "main_cpu",
        "role": "MAIN CPU Firmware (App + Bootloader)",
        "target_id": "ICOM3393M",
        "mcu": "Renesas RX610 (R5F56106WNBG)",
        "arch": "Renesas RXv1 (Big-Endian data)",
        "ida_proc": "rx",
        "header_va": 0x004A43C0,
        "load_base": 0xFFF00000,
        "expected_size": 1048576,
        "version": "1.11-E00",
        "csum_mode": "raw",
        "expected_csum16": 0x7615,
    },
    {
        "id": "05_controller_fw",
        "name": "controller_cpu",
        "role": "CONTROLLER / FRONT CPU Firmware (Bootloader + App)",
        "target_id": "ICOM3393F",
        "mcu": "STMicroelectronics STM32F101VF",
        "arch": "ARM Cortex-M3 (Thumb-2, Little-Endian)",
        "ida_proc": "ARM",
        "header_va": 0x005A43C8,
        "load_base": 0x08000000,
        "expected_size": 784416,
        "version": "1.10-000",
        "csum_mode": "range_ff",
        "csum_start": 0x000000,
        "csum_end": 0x0BF7FF,
        "expected_csum16": 0xE927,
    },
    {
        "id": "06_sub_fw",
        "name": "sub_cpu",
        "role": "SUB CPU Firmware (Bootloader + App)",
        "target_id": "ICOM3393S",
        "mcu": "Renesas H8S/20102 (R4F20102NFA)",
        "arch": "Renesas H8S/2000 Advanced Mode (Big-Endian)",
        "ida_proc": "h8s300a",
        "header_va": 0x00663BF0,
        "load_base": 0x00000000,
        "expected_size": 98304,
        "version": "1.00-E00",
        "csum_mode": "raw",
        "expected_csum16": 0x4ED3,
    },
    {
        "id": "07_dv_dsp_fw",
        "name": "dv_dsp",
        "role": "DV DSP Firmware (TI C55x Boot Tables: Stage-1 + App)",
        "target_id": "ICOM3393D",
        "mcu": "Texas Instruments TMS320VC5505 / C5515",
        "arch": "TI TMS320C55x (16-bit DSP)",
        "ida_proc": "TMS32055",
        "header_va": 0x0067BBF8,
        "load_base": 0x00000000,
        "expected_size": 157230,
        "version": "1.00-0000",
        "csum_mode": "range_ff",
        "csum_start": 0x010000,
        "csum_end": 0x03FFFF,
        "expected_csum16": 0x79B2,
    },
    {
        "id": "08_if_dsp_fw",
        "name": "if_dsp",
        "role": "IF DSP Firmware (TI AIS Boot Image -> L2 RAM)",
        "target_id": "ICOM3393I",
        "mcu": "Texas Instruments TMS320C6745",
        "arch": "TI TMS320C674x (32-bit Floating-Point DSP, Little-Endian)",
        "ida_proc": "TMS320C6",
        "header_va": 0x006A2230,
        "load_base": 0x11800000,
        "expected_size": 130824,
        "version": "1030",
        "csum_mode": "range_ff",
        "csum_start": 0x000000,
        "csum_end": 0x01FFFF,
        "expected_csum16": 0xBB74,
    },
]


def decrypt_blob(data: bytes, key: bytes) -> bytes:
    """Exact re-implementation of 7100_fu_release_e5.exe sub_405908."""
    out = bytearray(data)
    key_len = len(key)
    idx = 0
    acc = 0
    for i in range(len(out)):
        acc = (acc + key[idx]) & 0xFF
        idx += 1
        if idx == key_len:
            idx = 0
        out[i] ^= acc
    return bytes(out)


def calc_csum16(data: bytes, mode: str, start: int = 0, end: int = 0) -> int:
    if mode == "raw":
        return sum(data) & 0xFFFF
    elif mode == "range_ff":
        total = 0
        # Bytes within data
        hi = min(end + 1, len(data))
        if start < hi:
            total += sum(data[start:hi])
        # Unwritten tail padded with 0xFF
        if end + 1 > len(data):
            pad_start = max(start, len(data))
            total += 0xFF * (end + 1 - pad_start)
        return total & 0xFFFF
    raise ValueError(f"Unknown csum_mode: {mode}")


def parse_c55x_boot_table(data: bytes, base_offset: int, out_dir: Path, prefix: str) -> dict:
    """
    Parse TI TMS320C5505/C5515/C5517 SPI boot table (hex55 -boot -v5505, sig 0x09AA).
    Big-Endian 16-bit words:
      uint16 magic (0x09AA)
      uint32 entry_byte_addr (or 24-bit entry)
      uint16 reg_count
      reg_count * (uint16 reg_addr, uint16 reg_val)
      Sections:
        uint16 word_count (0x0000 terminates)
        uint32 dest_addr  (C55x word address / byte address depending on section; let's preserve exact value!)
        uint8  payload[word_count * 2]
        optional padding to 8-byte alignment relative to section start? Let's verify exact format!
    """
    out_dir.mkdir(parents=True, exist_ok=True)
    pos = base_offset
    magic = struct.unpack_from(">H", data, pos)[0]
    assert magic == 0x09AA, f"Expected 0x09AA at 0x{pos:X}, got 0x{magic:04X}"
    pos += 2

    entry_hi, entry_lo = struct.unpack_from(">HH", data, pos)
    entry_addr = (entry_hi << 16) | entry_lo
    pos += 4

    reg_count = struct.unpack_from(">H", data, pos)[0]
    pos += 2

    reg_writes = []
    for _ in range(reg_count):
        raddr, rval = struct.unpack_from(">HH", data, pos)
        pos += 4
        reg_writes.append({"reg_addr": f"0x{raddr:04X}", "reg_val": f"0x{rval:04X}"})

    # Parse sections: TI C5505 boot table uses 32-bit word_count? Wait: let's check both!
    # In C5505/C5515 ROM bootloader (SPRABD7):
    #   word 0: 0x09AA
    #   word 1..2: 32-bit entry point (byte address in C55x memory space!)
    #   word 3: reg_count
    #   reg_count * 2 words: (addr, val)
    #   Then each section:
    #     word 0..1: 32-bit size in 16-bit words (or 16-bit?) -> Wait! Let's inspect actual bytes!
    sections = []
    sec_idx = 0
    while pos + 2 <= len(data):
        w0 = struct.unpack_from(">H", data, pos)[0]
        if w0 == 0x0000:
            # Check if 32-bit terminator (0x00000000) or 16-bit (0x0000)
            if pos + 4 <= len(data) and struct.unpack_from(">I", data, pos)[0] == 0:
                pos += 4
            else:
                pos += 2
            break

        # Let's check exact header layout:
        # From analyst report: "[uint16 word_count, uint32 dest_addr, data[word_count*2]]
        # padded with 0x20 so 4 + word_count*2 + pad is 8-byte aligned"
        # Wait: let's check if w0 is word_count (16-bit) or if 32-bit!
        sec_start = pos
        word_count = w0
        dest_addr = struct.unpack_from(">I", data, pos + 2)[0]
        payload_start = pos + 6
        byte_len = word_count * 2
        payload = data[payload_start : payload_start + byte_len]
        pos = payload_start + byte_len

        # Check alignment padding (0x20 NOP bytes)
        pad_bytes = 0
        # Wait: check if next bytes are 0x20 padding until next valid section/terminator
        # Analyst noted: (4 + word_count*2 + pad) % 8 == 0 -> i.e. (pos - sec_start - 2) % 8 == 0 or (byte_len + 4) % 8 == 0
        # Let's check actual pad bytes in data!
        rem = (4 + byte_len) % 8
        expected_pad = (8 - rem) % 8
        if expected_pad > 0 and pos + expected_pad <= len(data):
            cand = data[pos : pos + expected_pad]
            if all(b == 0x20 for b in cand):
                pad_bytes = expected_pad
                pos += expected_pad

        sec_file = out_dir / f"{prefix}_sec{sec_idx:02d}_0x{dest_addr:06X}.bin"
        sec_file.write_bytes(payload)
        sections.append({
            "index": sec_idx,
            "file": str(sec_file.relative_to(ROOT)),
            "file_offset": f"0x{sec_start:06X}",
            "payload_offset": f"0x{payload_start:06X}",
            "dest_addr": dest_addr,
            "dest_addr_hex": f"0x{dest_addr:06X}",
            "word_count": word_count,
            "byte_len": byte_len,
            "pad_bytes": pad_bytes,
            "sha256": hashlib.sha256(payload).hexdigest(),
        })
        sec_idx += 1

    return {
        "prefix": prefix,
        "table_offset": f"0x{base_offset:06X}",
        "table_end": f"0x{pos:06X}",
        "magic": f"0x{magic:04X}",
        "entry_addr": entry_addr,
        "entry_addr_hex": f"0x{entry_addr:06X}",
        "reg_writes": reg_writes,
        "sections": sections,
    }


def parse_ti_ais(data: bytes, out_dir: Path) -> dict:
    """Parse TI TMS320C6745 AIS (Application Image Script) boot image."""
    out_dir.mkdir(parents=True, exist_ok=True)
    magic = struct.unpack_from("<I", data, 0)[0]
    assert magic == 0x41504954, f"Expected AIS magic 0x41504954, got 0x{magic:08X}"

    pos = 4
    commands = []
    sections = []
    entry_addr = None
    sec_idx = 0

    while pos + 4 <= len(data):
        opcode = struct.unpack_from("<I", data, pos)[0]
        pos += 4
        if opcode == 0x58535963:  # SEQ_READ_ENABLE
            commands.append({"op": "SEQ_READ_ENABLE", "offset": f"0x{pos-4:06X}"})
        elif opcode == 0x5853590D:  # FUNCTION_EXECUTE
            hdr = struct.unpack_from("<I", data, pos)[0]
            pos += 4
            func_idx = hdr & 0xFFFF
            num_args = (hdr >> 16) & 0xFFFF
            args = list(struct.unpack_from(f"<{num_args}I", data, pos))
            pos += 4 * num_args
            commands.append({
                "op": "FUNCTION_EXECUTE",
                "offset": f"0x{pos - 8 - 4*num_args:06X}",
                "func_idx": func_idx,
                "args": [f"0x{a:08X}" for a in args],
            })
        elif opcode == 0x58535901:  # SECTION_LOAD
            dest_addr, byte_len = struct.unpack_from("<II", data, pos)
            payload_off = pos + 8
            pos += 8
            payload = data[pos : pos + byte_len]
            pos += byte_len
            sec_file = out_dir / f"if_dsp_sec{sec_idx:02d}_0x{dest_addr:08X}.bin"
            sec_file.write_bytes(payload)
            sec_info = {
                "index": sec_idx,
                "file": str(sec_file.relative_to(ROOT)),
                "payload_offset": f"0x{payload_off:06X}",
                "dest_addr": dest_addr,
                "dest_addr_hex": f"0x{dest_addr:08X}",
                "byte_len": byte_len,
                "end_addr_hex": f"0x{dest_addr + byte_len:08X}",
                "sha256": hashlib.sha256(payload).hexdigest(),
            }
            sections.append(sec_info)
            commands.append({"op": "SECTION_LOAD", **sec_info})
            sec_idx += 1
        elif opcode == 0x58535906:  # JUMP_AND_CLOSE
            entry_addr = struct.unpack_from("<I", data, pos)[0]
            pos += 4
            commands.append({
                "op": "JUMP_AND_CLOSE",
                "entry_addr": entry_addr,
                "entry_addr_hex": f"0x{entry_addr:08X}",
            })
            break
        else:
            raise ValueError(f"Unexpected AIS opcode 0x{opcode:08X} at 0x{pos-4:06X}")

    return {
        "magic": "APIT (0x41504954)",
        "ais_end_offset": f"0x{pos:06X}",
        "entry_addr": entry_addr,
        "entry_addr_hex": f"0x{entry_addr:08X}" if entry_addr is not None else None,
        "trailer_ascii": data[0x1FF00:0x1FF08].decode("ascii", errors="replace"),
        "commands": commands,
        "sections": sections,
    }


def main():
    EXTRACTED_DIR.mkdir(parents=True, exist_ok=True)
    exe = UPDATER_PATH.read_bytes()
    exe_sha256 = hashlib.sha256(exe).hexdigest()

    key_off = KEY_VA - DATA_VA_TO_RAW
    key = exe[key_off : key_off + KEY_LEN]
    assert key == EXPECTED_KEY, f"Key mismatch: {key!r}"
    print(f"[+] Source updater: {UPDATER_PATH} ({len(exe):,} bytes, SHA-256={exe_sha256})")
    print(f"[+] Verified 27-byte key @ VA 0x{KEY_VA:08X} (FileOff 0x{key_off:06X}): {key.decode('ascii')!r}")

    manifest = {
        "source_file": str(UPDATER_PATH.relative_to(ROOT)),
        "source_size": len(exe),
        "source_sha256": exe_sha256,
        "decryption_key_va": f"0x{KEY_VA:08X}",
        "decryption_key_ascii": key.decode("ascii"),
        "blobs": [],
    }

    for spec in BLOBS:
        hdr_off = spec["header_va"] - DATA_VA_TO_RAW
        start_addr, end_addr = struct.unpack_from("<II", exe, hdr_off)
        size = end_addr - start_addr + 1
        assert size == spec["expected_size"], (
            f"{spec['id']}: expected size {spec['expected_size']}, got {size}"
        )

        enc = exe[hdr_off + 8 : hdr_off + 8 + size]
        dec = decrypt_blob(enc, key)

        csum16 = calc_csum16(
            dec,
            spec["csum_mode"],
            spec.get("csum_start", 0),
            spec.get("csum_end", 0),
        )
        assert csum16 == spec["expected_csum16"], (
            f"{spec['id']}: csum16 mismatch 0x{csum16:04X} != 0x{spec['expected_csum16']:04X}"
        )

        out_path = EXTRACTED_DIR / f"{spec['id']}.bin"
        out_path.write_bytes(dec)
        sha = hashlib.sha256(dec).hexdigest()

        entry = {
            **spec,
            "file": str(out_path.relative_to(ROOT)),
            "header_start_addr": f"0x{start_addr:08X}",
            "header_end_addr": f"0x{end_addr:08X}",
            "load_base_hex": f"0x{spec['load_base']:08X}",
            "size": size,
            "csum16_verified": f"0x{csum16:04X}",
            "sha256": sha,
        }

        # Unpack structured boot containers
        if spec["id"] == "07_dv_dsp_fw":
            dv_dir = EXTRACTED_DIR / "dv_dsp_sections"
            boot0 = parse_c55x_boot_table(dec, 0x000000, dv_dir, "boot0")
            app = parse_c55x_boot_table(dec, 0x010000, dv_dir, "app")
            entry["c55x_boot_tables"] = {"boot0": boot0, "app": app}
            print(
                f"    -> DV DSP Boot0: {len(boot0['sections'])} sections, entry={boot0['entry_addr_hex']}, end={boot0['table_end']}"
            )
            print(
                f"    -> DV DSP App:   {len(app['sections'])} sections, entry={app['entry_addr_hex']}, end={app['table_end']}"
            )

        elif spec["id"] == "08_if_dsp_fw":
            if_dir = EXTRACTED_DIR / "if_dsp_sections"
            ais = parse_ti_ais(dec, if_dir)
            entry["ti_ais"] = ais
            print(
                f"    -> IF DSP AIS:   {len(ais['sections'])} sections, entry={ais['entry_addr_hex']}, trailer={ais['trailer_ascii']!r}"
            )

        manifest["blobs"].append(entry)
        print(
            f"[+] {spec['id']:22s} | {size:9,d} B | load=0x{spec['load_base']:08X} | csum16=0x{csum16:04X} OK | {sha[:16]}..."
        )

    manifest_path = EXTRACTED_DIR / "manifest.json"
    manifest_path.write_text(json.dumps(manifest, indent=2), encoding="utf-8")
    print(f"\n[+] Wrote manifest to {manifest_path}")


if __name__ == "__main__":
    main()
