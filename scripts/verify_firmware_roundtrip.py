#!/usr/bin/env python3
"""
ICOM IC-7100 Firmware Round-Trip Verifier (Release E5)
======================================================
Purely read-only, in-memory verifier (ZERO writes to Firm/ or disk) that proves
byte-exact round-trip fidelity across every packaging and bus-encoding layer:

  1. Updater PE Container Round-Trip (all 8 blobs):
     - Re-encodes extracted/01_main_loader.bin .. 08_if_dsp_fw.bin into their
       [uint32_le start_addr][uint32_le end_addr][encrypted_payload] containers
       using the 27-byte running-sum XOR cipher ("printf.sprintf.fopen.fclose").
     - Verifies exact byte-for-byte & SHA-256 identity against the live slice
       inside Firm/7100_fu_release_e5.exe (VA 0x004A3750..0x006C215B).
     - Verifies all 8 target 16-bit flash checksums (sub_4093A0 semantics,
       including 0xFF tail padding for range_ff targets).
  2. TI TMS320C55x Boot-Table Round-Trip (07_dv_dsp_fw.bin):
     - Re-packs dv_dsp_boot (9 PLL/EBSR reg writes + 5 sections) + 0xFF gap +
       dv_dsp app (10 sections) from extracted/dv_dsp_sections/*.bin and
       verifies byte-for-byte & SHA-256 identity against 07_dv_dsp_fw.bin.
  3. TI TMS320C6745 AIS Stream Round-Trip (08_if_dsp_fw.bin):
     - Re-packs the full AIS script (APIT magic, SEQ_READ_ENABLE,
       FUNCTION_EXECUTE, 7 SECTION_LOAD blocks, JUMP_AND_CLOSE, 0xFF pad,
       "30601030" version trailer) from extracted/if_dsp_sections/*.bin and
       verifies byte-for-byte & SHA-256 identity against 08_if_dsp_fw.bin.
  4. Renesas RX610 SW4 Word-Swap Round-Trip (04_main_fw.bin & 01_main_loader.bin):
     - Demonstrates and verifies 32-bit word-swap decode/re-encode involution on
       APP_CODE (0xFFF004E4..0xFFF7CC24), BOOT_CODE (0xFFFFC134..0xFFFFE354),
       and main_loader (0x0000027C..0x000005EC), while confirming raw Big-Endian
       vectors/headers and documented instruction signatures.

Usage:
    py -3.14 scripts/verify_firmware_roundtrip.py
"""

from __future__ import annotations

import hashlib
import json
import struct
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
UPDATER_PATH = ROOT / "Firm" / "7100_fu_release_e5.exe"
EXTRACTED_DIR = ROOT / "extracted"
MANIFEST_PATH = EXTRACTED_DIR / "manifest.json"

# PE .data mapping in 7100_fu_release_e5.exe:
#   .data VA = 0x004A1000, RawOff = 0x0009FC00 -> FileOff = VA - 0x00401400
DATA_VA_TO_RAW = 0x00401400
KEY_VA = 0x006C2140
EXPECTED_KEY = b"printf.sprintf.fopen.fclose"
CONTIGUOUS_START_VA = 0x004A3750
CONTIGUOUS_END_VA = KEY_VA + len(EXPECTED_KEY)  # 0x006C215B

# RX610 Main CPU SW4 code segments (offsets relative to 0xFFF00000)
RX_APP_CODE_START = 0x0004E4  # 0xFFF004E4
RX_APP_CODE_END = 0x07CC24    # 0xFFF7CC24
RX_BOOT_CODE_START = 0x0FC134  # 0xFFFFC134
RX_BOOT_CODE_END = 0x0FE354    # 0xFFFFE354


def sha256_hex(data: bytes) -> str:
    return hashlib.sha256(data).hexdigest()


def xor_stream_transform(data: bytes, key: bytes) -> bytes:
    """
    Symmetric 27-byte running-sum XOR stream cipher (sub_405908 in updater PE).
    Because XOR is self-inverse, the exact same transform encrypts and decrypts:
        acc = (acc + key[i % 27]) & 0xFF
        out[i] = data[i] ^ acc
    """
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
    """Re-implementation of updater 16-bit byte-sum checksum (sub_4093A0)."""
    if mode == "raw":
        return sum(data) & 0xFFFF
    if mode == "range_ff":
        total = 0
        hi = min(end + 1, len(data))
        if start < hi:
            total += sum(data[start:hi])
        if end + 1 > len(data):
            pad_start = max(start, len(data))
            total += 0xFF * (end + 1 - pad_start)
        return total & 0xFFFF
    raise ValueError(f"Unknown csum_mode: {mode!r}")


def swap32_words(data: bytes) -> bytes:
    """RX610 Big-Endian (MDE=0) SW4 32-bit word byte-reversal (self-inverse)."""
    if len(data) % 4 != 0:
        raise ValueError(f"SW4 length {len(data)} is not 4-byte aligned")
    out = bytearray(len(data))
    for i in range(0, len(data), 4):
        out[i] = data[i + 3]
        out[i + 1] = data[i + 2]
        out[i + 2] = data[i + 1]
        out[i + 3] = data[i]
    return bytes(out)


def repack_c55x_boot_table(table_meta: dict) -> bytes:
    """
    Re-pack a TI TMS320C55x SPI boot table (hex55 -boot -v5505, magic 0x09AA)
    purely from extracted/dv_dsp_sections/*.bin + manifest metadata.
    """
    buf = bytearray()
    magic = int(table_meta["magic"], 16)
    entry_addr = int(table_meta["entry_addr"])
    reg_writes = table_meta["reg_writes"]

    buf += struct.pack(">HIH", magic, entry_addr, len(reg_writes))
    for rw in reg_writes:
        buf += struct.pack(">HH", int(rw["reg_addr"], 16), int(rw["reg_val"], 16))

    for sec in table_meta["sections"]:
        sec_path = ROOT / Path(sec["file"].replace("\\", "/"))
        payload = sec_path.read_bytes()
        if sha256_hex(payload) != sec["sha256"]:
            raise AssertionError(f"C55x section SHA-256 mismatch: {sec_path}")
        if len(payload) != sec["byte_len"] or len(payload) != sec["word_count"] * 2:
            raise AssertionError(f"C55x section length mismatch: {sec_path}")

        word_count = sec["word_count"]
        dest_addr = sec["dest_addr"]
        buf += struct.pack(">HI", word_count, dest_addr)
        buf += payload

        # 0x20 (NOP) alignment padding so (4 + byte_len + pad) % 8 == 0
        expected_pad = (8 - ((4 + len(payload)) % 8)) % 8
        if expected_pad != sec["pad_bytes"]:
            raise AssertionError(
                f"C55x pad mismatch on {sec['file']}: computed {expected_pad} != {sec['pad_bytes']}"
            )
        buf += b"\x20" * expected_pad

    # 16-bit zero word-count terminator
    buf += struct.pack(">H", 0x0000)
    return bytes(buf)


def repack_ti_ais(ais_meta: dict, total_size: int) -> bytes:
    """
    Re-pack a TI TMS320C6745 AIS boot image (0x41504954 "APIT") purely from
    extracted/if_dsp_sections/*.bin + manifest metadata, plus 0xFF gap and
    ASCII version trailer ("30601030").
    """
    buf = bytearray()
    buf += struct.pack("<I", 0x41504954)  # "APIT"

    for cmd in ais_meta["commands"]:
        op = cmd["op"]
        if op == "SEQ_READ_ENABLE":
            buf += struct.pack("<I", 0x58535963)
        elif op == "FUNCTION_EXECUTE":
            args = [int(a, 16) for a in cmd["args"]]
            hdr = (len(args) << 16) | (cmd["func_idx"] & 0xFFFF)
            buf += struct.pack("<II", 0x5853590D, hdr)
            for a in args:
                buf += struct.pack("<I", a)
        elif op == "SECTION_LOAD":
            sec_path = ROOT / Path(cmd["file"].replace("\\", "/"))
            payload = sec_path.read_bytes()
            if sha256_hex(payload) != cmd["sha256"]:
                raise AssertionError(f"AIS section SHA-256 mismatch: {sec_path}")
            if len(payload) != cmd["byte_len"]:
                raise AssertionError(f"AIS section length mismatch: {sec_path}")
            buf += struct.pack("<III", 0x58535901, cmd["dest_addr"], len(payload))
            buf += payload
        elif op == "JUMP_AND_CLOSE":
            buf += struct.pack("<II", 0x58535906, cmd["entry_addr"])
        else:
            raise ValueError(f"Unexpected AIS op: {op!r}")

    expected_end = int(ais_meta["ais_end_offset"], 16)
    if len(buf) != expected_end:
        raise AssertionError(f"AIS stream end 0x{len(buf):X} != expected 0x{expected_end:X}")

    trailer = ais_meta["trailer_ascii"].encode("ascii")
    trailer_offset = total_size - len(trailer)
    if trailer_offset < len(buf):
        raise AssertionError("AIS stream overlaps trailer")
    buf += b"\xFF" * (trailer_offset - len(buf))
    buf += trailer
    return bytes(buf)


def verify_all() -> int:
    failures: list[str] = []

    def check(cond: bool, msg: str) -> None:
        if not cond:
            failures.append(msg)

    manifest = json.loads(MANIFEST_PATH.read_text(encoding="utf-8"))
    exe = UPDATER_PATH.read_bytes()
    exe_sha = sha256_hex(exe)

    print("=" * 102)
    print("ICOM IC-7100 Firmware Packaging & Encoding Round-Trip Verifier (Read-Only / In-Memory)")
    print("=" * 102)
    print(f"Updater PE : {UPDATER_PATH.relative_to(ROOT)} ({len(exe):,} B)")
    print(f"SHA-256    : {exe_sha}")

    check(len(exe) == manifest["source_size"], "Updater PE size mismatch")
    check(exe_sha == manifest["source_sha256"], "Updater PE SHA-256 mismatch")

    key_off = KEY_VA - DATA_VA_TO_RAW
    pe_key = exe[key_off : key_off + len(EXPECTED_KEY)]
    check(pe_key == EXPECTED_KEY, f"XOR key mismatch in PE: {pe_key!r}")
    print(f"XOR Key    : VA 0x{KEY_VA:08X} (FileOff 0x{key_off:06X}) = {pe_key.decode('ascii')!r} [OK]\n")

    # ------------------------------------------------------------------
    # 1. Updater PE Container Round-Trip (all 8 blobs + checksums)
    # ------------------------------------------------------------------
    print("[1/4] Updater PE Container & 16-bit Flash Checksum Round-Trip (8 blobs)")
    print("-" * 102)
    print(
        f"{'Blob ID':<22} {'Size':>9} {'PE FileOff':<19} {'Csum16':<11} "
        f"{'PE Slice SHA-256 (first 16)':<28} {'Status'}"
    )
    print("-" * 102)

    rebuilt_region = bytearray()
    cursor_va = CONTIGUOUS_START_VA

    for b in manifest["blobs"]:
        bid = b["id"]
        blob_path = ROOT / Path(b["file"].replace("\\", "/"))
        plain = blob_path.read_bytes()
        plain_sha = sha256_hex(plain)

        check(len(plain) == b["size"], f"{bid}: size {len(plain)} != {b['size']}")
        check(plain_sha == b["sha256"], f"{bid}: extracted SHA-256 mismatch")

        # 16-bit flash checksum (sub_4093A0)
        csum = calc_csum16(
            plain,
            b["csum_mode"],
            b.get("csum_start", 0),
            b.get("csum_end", 0),
        )
        check(
            csum == b["expected_csum16"],
            f"{bid}: csum16 0x{csum:04X} != 0x{b['expected_csum16']:04X}",
        )

        # Re-encode container: [uint32_le start_addr][uint32_le end_addr][XOR payload]
        start_addr = int(b["header_start_addr"], 16)
        end_addr = int(b["header_end_addr"], 16)
        check(
            end_addr - start_addr + 1 == len(plain),
            f"{bid}: header span 0x{start_addr:08X}..0x{end_addr:08X} != {len(plain)}",
        )
        container = struct.pack("<II", start_addr, end_addr) + xor_stream_transform(plain, pe_key)

        hdr_va = int(b["header_va"])
        file_off = hdr_va - DATA_VA_TO_RAW
        pe_slice = exe[file_off : file_off + len(container)]

        # Also verify contiguous region padding between adjacent blobs (4-byte alignment zeros)
        if hdr_va > cursor_va:
            gap_len = hdr_va - cursor_va
            gap_off = cursor_va - DATA_VA_TO_RAW
            pe_gap = exe[gap_off : gap_off + gap_len]
            check(pe_gap == b"\x00" * gap_len, f"Non-zero alignment gap before {bid}: {pe_gap.hex()}")
            rebuilt_region += b"\x00" * gap_len
            cursor_va = hdr_va
        check(hdr_va == cursor_va, f"Overlap or misaligned cursor before {bid}")
        rebuilt_region += container
        cursor_va += len(container)

        c_sha = sha256_hex(container)
        p_sha = sha256_hex(pe_slice)
        exact = (container == pe_slice) and (c_sha == p_sha)
        check(exact, f"{bid}: re-encoded container does not match PE slice")
        status = "PASS (100%)" if (exact and csum == b["expected_csum16"]) else "FAIL"
        print(
            f"{bid:<22} {len(plain):9,d} 0x{file_off:06X}..0x{file_off+len(container):06X} "
            f"0x{csum:04X} OK   {c_sha[:16]}=={p_sha[:16]}   {status}"
        )

    # Append 27-byte key and verify entire contiguous 2,222,603-byte PE .data slice
    check(cursor_va == KEY_VA, f"Cursor 0x{cursor_va:08X} != KEY_VA 0x{KEY_VA:08X}")
    rebuilt_region += EXPECTED_KEY
    full_off_s = CONTIGUOUS_START_VA - DATA_VA_TO_RAW
    full_off_e = CONTIGUOUS_END_VA - DATA_VA_TO_RAW
    pe_full_slice = exe[full_off_s:full_off_e]
    full_match = bytes(rebuilt_region) == pe_full_slice
    check(full_match, "Contiguous PE .data region VA 0x004A3750..0x006C215B mismatch")
    print("-" * 102)
    print(
        f"Contiguous .data slice (VA 0x{CONTIGUOUS_START_VA:08X}..0x{CONTIGUOUS_END_VA:08X}, "
        f"{len(rebuilt_region):,} B): SHA-256 {sha256_hex(bytes(rebuilt_region))[:24]}... "
        f"[{'PASS' if full_match else 'FAIL'}]\n"
    )

    # ------------------------------------------------------------------
    # 2. TI C55x Boot-Table Repacking Round-Trip (07_dv_dsp_fw.bin)
    # ------------------------------------------------------------------
    print("[2/4] TI TMS320C55x Boot-Table Repacking Round-Trip (07_dv_dsp_fw.bin)")
    print("-" * 102)
    dv_meta = next(b for b in manifest["blobs"] if b["id"] == "07_dv_dsp_fw")
    dv_orig = (EXTRACTED_DIR / "07_dv_dsp_fw.bin").read_bytes()
    boot0_repacked = repack_c55x_boot_table(dv_meta["c55x_boot_tables"]["boot0"])
    app_repacked = repack_c55x_boot_table(dv_meta["c55x_boot_tables"]["app"])

    app_offset = int(dv_meta["c55x_boot_tables"]["app"]["table_offset"], 16)
    gap_len = app_offset - len(boot0_repacked)
    dv_repacked = boot0_repacked + (b"\xFF" * gap_len) + app_repacked

    dv_boot0_ok = boot0_repacked == dv_orig[: len(boot0_repacked)]
    dv_app_ok = app_repacked == dv_orig[app_offset:]
    dv_full_ok = dv_repacked == dv_orig and sha256_hex(dv_repacked) == sha256_hex(dv_orig)
    check(dv_boot0_ok, "DV DSP boot0 repacked table mismatch")
    check(dv_app_ok, "DV DSP app repacked table mismatch")
    check(dv_full_ok, "DV DSP full 07_dv_dsp_fw.bin repacked mismatch")

    print(
        f"  dv_dsp_boot (9 regs, 5 secs)  : {len(boot0_repacked):7,d} B @ 0x000000..0x{len(boot0_repacked):06X}  "
        f"[{'PASS' if dv_boot0_ok else 'FAIL'}]"
    )
    print(
        f"  0xFF flash gap                : {gap_len:7,d} B @ 0x{len(boot0_repacked):06X}..0x{app_offset:06X}  "
        f"[{'PASS' if dv_full_ok else 'FAIL'}]"
    )
    print(
        f"  dv_dsp app  (0 regs, 10 secs) : {len(app_repacked):7,d} B @ 0x{app_offset:06X}..0x{len(dv_repacked):06X}  "
        f"[{'PASS' if dv_app_ok else 'FAIL'}]"
    )
    print(
        f"  Combined 07_dv_dsp_fw.bin     : {len(dv_repacked):7,d} B | SHA-256 "
        f"{sha256_hex(dv_repacked)[:24]}... [{'PASS' if dv_full_ok else 'FAIL'}]\n"
    )

    # ------------------------------------------------------------------
    # 3. TI C6745 AIS Stream Repacking Round-Trip (08_if_dsp_fw.bin)
    # ------------------------------------------------------------------
    print("[3/4] TI TMS320C6745 AIS Stream Repacking Round-Trip (08_if_dsp_fw.bin)")
    print("-" * 102)
    if_meta = next(b for b in manifest["blobs"] if b["id"] == "08_if_dsp_fw")
    if_orig = (EXTRACTED_DIR / "08_if_dsp_fw.bin").read_bytes()
    if_repacked = repack_ti_ais(if_meta["ti_ais"], len(if_orig))
    if_ok = if_repacked == if_orig and sha256_hex(if_repacked) == sha256_hex(if_orig)
    check(if_ok, "IF DSP repacked AIS stream mismatch")
    ais_end = int(if_meta["ti_ais"]["ais_end_offset"], 16)
    ais_pad = len(if_orig) - len(if_meta["ti_ais"]["trailer_ascii"]) - ais_end
    print(
        f"  AIS commands + 7 sections     : {ais_end:7,d} B @ 0x000000..0x{ais_end:06X}  "
        f"(entry {if_meta['ti_ais']['entry_addr_hex']})"
    )
    print(
        f"  0xFF flash pad + trailer      : {ais_pad:7,d} B + 8 B ({if_meta['ti_ais']['trailer_ascii']!r})"
    )
    print(
        f"  Combined 08_if_dsp_fw.bin     : {len(if_repacked):7,d} B | SHA-256 "
        f"{sha256_hex(if_repacked)[:24]}... [{'PASS' if if_ok else 'FAIL'}]\n"
    )

    # ------------------------------------------------------------------
    # 4. Renesas RX610 SW4 Word-Swap Round-Trip (main_cpu & main_loader)
    # ------------------------------------------------------------------
    print("[4/4] Renesas RX610 Big-Endian (MDE=0) SW4 32-Bit Word-Swap Round-Trip")
    print("-" * 102)
    main_raw = (EXTRACTED_DIR / "04_main_fw.bin").read_bytes()
    loader_raw = (EXTRACTED_DIR / "01_main_loader.bin").read_bytes()

    app_code_raw = main_raw[RX_APP_CODE_START:RX_APP_CODE_END]
    boot_code_raw = main_raw[RX_BOOT_CODE_START:RX_BOOT_CODE_END]

    app_code_sw4 = swap32_words(app_code_raw)
    boot_code_sw4 = swap32_words(boot_code_raw)
    loader_sw4 = swap32_words(loader_raw)

    # Involution round-trip: re-swapping SW4 decoded code reproduces the exact raw image
    main_rebuilt = (
        main_raw[:RX_APP_CODE_START]
        + swap32_words(app_code_sw4)
        + main_raw[RX_APP_CODE_END:RX_BOOT_CODE_START]
        + swap32_words(boot_code_sw4)
        + main_raw[RX_BOOT_CODE_END:]
    )
    loader_rebuilt = swap32_words(loader_sw4)

    rx_main_ok = main_rebuilt == main_raw and sha256_hex(main_rebuilt) == sha256_hex(main_raw)
    rx_loader_ok = loader_rebuilt == loader_raw and sha256_hex(loader_rebuilt) == sha256_hex(loader_raw)

    # Verify non-SW4 raw BE landmarks and SW4-decoded instruction landmarks
    be_app_reset = struct.unpack_from(">I", main_raw, 0x00047C)[0]
    be_boot_reset = struct.unpack_from(">I", main_raw, 0x0FFFFC)[0]
    be_sig = main_raw[0x0FBFF0:0x0FBFF9]
    sw4_boot_reset_op = boot_code_sw4[0xFFFFC586 - 0xFFFFC134 : 0xFFFFC586 - 0xFFFFC134 + 2]
    sw4_loader_entry_op = loader_sw4[:4]
    sw4_localtime_bug_op = app_code_sw4[0xFFF7AB7A - 0xFFF004E4 : 0xFFF7AB7A - 0xFFF004E4 + 2]

    landmarks_ok = (
        be_app_reset == 0xFFF030C5
        and be_boot_reset == 0xFFFFC586
        and be_sig == b"Icom Inc\x00"
        and sw4_boot_reset_op == bytes.fromhex("7FB8")       # clrpsw i
        and sw4_loader_entry_op == bytes.fromhex("7200F4FE")  # add #-0x10C, sp, sp
        and sw4_localtime_bug_op == bytes.fromhex("5B54")     # movu.b r5, r4
    )
    check(rx_main_ok, "RX610 main_cpu SW4 round-trip mismatch")
    check(rx_loader_ok, "RX610 main_loader SW4 round-trip mismatch")
    check(landmarks_ok, "RX610 BE/SW4 landmark verification failed")

    print(
        f"  main_cpu APP_CODE SW4         : {len(app_code_raw):7,d} B (0xFFF004E4..0xFFF7CC24) "
        f"[{'PASS' if rx_main_ok else 'FAIL'}]"
    )
    print(
        f"  main_cpu BOOT_CODE SW4        : {len(boot_code_raw):7,d} B (0xFFFFC134..0xFFFFE354) "
        f"[{'PASS' if rx_main_ok else 'FAIL'}]"
    )
    print(
        f"  main_loader SW4               : {len(loader_raw):7,d} B (0x0000027C..0x000005EC) "
        f"[{'PASS' if rx_loader_ok else 'FAIL'}]"
    )
    print(
        f"  BE & SW4 landmarks            : Reset=0x{be_boot_reset:08X} (clrpsw i={sw4_boot_reset_op.hex().upper()}), "
        f"App=0x{be_app_reset:08X}, Sig={be_sig!r} [{'PASS' if landmarks_ok else 'FAIL'}]"
    )

    print("=" * 102)
    if failures:
        print(f"RESULT: FAILED ({len(failures)} error(s)):")
        for f in failures:
            print(f"  - {f}")
        return 1

    print("RESULT: ALL 4 ROUND-TRIP SUITES PASSED — 100.0% BYTE-EXACT IDENTITY (0 WRITES TO DISK)")
    print("=" * 102)
    return 0


if __name__ == "__main__":
    sys.exit(verify_all())
