import struct
import math
import hashlib
import os
import re

ROOT_DIR = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
EXE_PATH = os.path.join(ROOT_DIR, "Firm", "7100_fu_release_e5.exe")
OUT_DIR  = os.path.join(ROOT_DIR, "scripts", "updater_analysis", "extracted")
os.makedirs(OUT_DIR, exist_ok=True)

DATA_VA_BASE  = 0x4A1000
DATA_RAW_BASE = 0x09FC00

def va_to_raw(va):
    return (va - DATA_VA_BASE) + DATA_RAW_BASE

with open(EXE_PATH, "rb") as f:
    exe = f.read()

KEY_VA = 0x6C2140
KEY_RAW = va_to_raw(KEY_VA)
KEY = exe[KEY_RAW:KEY_RAW + 27]
assert KEY == b"printf.sprintf.fopen.fclose", f"Unexpected key: {KEY!r}"
print(f"Verified 27-byte key at VA 0x{KEY_VA:08X} (FileOff 0x{KEY_RAW:06X}): {KEY.decode('ascii')!r}\n")

def decrypt_blob(enc: bytes) -> bytes:
    out = bytearray(enc)
    v3 = 0
    v4 = 0
    klen = len(KEY)
    for i in range(len(out)):
        v4 = (v4 + KEY[v3]) & 0xFF
        v3 = (v3 + 1) % klen
        out[i] ^= v4
    return bytes(out)

def entropy(data: bytes) -> float:
    if not data:
        return 0.0
    counts = [0] * 256
    for b in data:
        counts[b] += 1
    n = len(data)
    return -sum((c / n) * math.log2(c / n) for c in counts if c)

# Exact 8 blobs from sub_405FDC (cases 1..5)
BLOBS = [
    # (id, name, role, va_hdr, rom_size, rom_base_sub_arg, base_offset_a1_60, magic_off_a1_24, ver_off_a1_28, loader_range, csum_range, write_range, chunk_sz, civ_id)
    (1, "main_loader",       "MAIN CPU Flash Loader",       0x4A3750, 0x1000000, 0xFF000000, 0x00000000, None,       None,      None,                 None,                   None,                   None, "ICOM3393M"),
    (2, "controller_loader", "CONTROLLER CPU Flash Loader", 0x4A3AC8, 0x00C0000, 0x08000000, 0x08000000, None,       None,      None,                 None,                   None,                   None, "ICOM3393F"),
    (3, "sub_loader",        "SUB CPU Flash Loader",        0x4A3F08, 0x0018000, 0x00000000, 0x00000000, None,       None,      None,                 None,                   None,                   None, "ICOM3393S"),
    (4, "main_fw",           "MAIN CPU Firmware",           0x4A43C0, 0x1000000, 0xFF000000, 0x00000000, 0x00FFC000, 0x00F00480, (0x00FFC000,0x00FFFFFF), (0x00F00000,0x00FFFFFF), (0x00F00000,0x00FFFFFF), 256, "ICOM3393M"),
    (5, "controller_fw",     "CONTROLLER CPU Firmware",     0x5A43C8, 0x00C0000, 0x08000000, 0x08000000, -1,         0x000BF7F8, (0x00000000,0x00003FFF), (0x00000000,0x000BF7FF), (0x00000000,0x000BF7FF), 128, "ICOM3393F"),
    (6, "sub_fw",            "SUB CPU Firmware",            0x663BF0, 0x0018000, 0x00000000, 0x00000000, 0x00000500, 0x000041C4, (0x00000000,0x00003FFF), (0x00000000,0x00017FFF), (0x00004000,0x00017FFF), 256, "ICOM3393S"),
    (7, "dv_dsp_fw",         "DV DSP Firmware",             0x67BBF8, 0x0040000, 0x00000000, 0x00000000, -1,         0x0001000E, (0x00000000,0x00000000), (0x00010000,0x0003FFFF), (0x00010000,0x0003FFFF), 256, "ICOM3393D"),
    (8, "if_dsp_fw",         "IF DSP Firmware",             0x6A2230, 0x0020000, 0x00000000, 0x00000000, -1,         0x0001FF04, (0x00000000,0x00000000), (0x00000000,0x0001FFFF), (0x00000000,0x0001FFFF), 256, "ICOM3393I"),
]

prev_end_va = None
for (idx, name, role, va_hdr, rom_size, rom_base_arg, base_off, magic_off, ver_off, boot_rng, csum_rng, wr_rng, chunk_sz, civ_id) in BLOBS:
    raw_hdr = va_to_raw(va_hdr)
    start_addr, end_addr = struct.unpack_from("<II", exe, raw_hdr)
    payload_size = end_addr - start_addr + 1
    va_data = va_hdr + 8
    raw_data = raw_hdr + 8
    next_va = va_data + payload_size

    gap_str = ""
    if prev_end_va is not None:
        gap = va_hdr - prev_end_va
        gap_str = f" (gap from prev: {gap} bytes)"
    prev_end_va = next_va

    enc = exe[raw_data:raw_data + payload_size]
    dec = decrypt_blob(enc)

    out_path = os.path.join(OUT_DIR, f"{idx:02d}_{name}.bin")
    with open(out_path, "wb") as f:
        f.write(dec)

    ent_enc = entropy(enc)
    ent_dec = entropy(dec)
    sha = hashlib.sha256(dec).hexdigest()

    print(f"================================================================================")
    print(f"[{idx}] {role} ({name})  |  Target ID: {civ_id}")
    print(f"    Header VA: 0x{va_hdr:08X} (FileOff 0x{raw_hdr:06X}){gap_str}")
    print(f"    Data   VA: 0x{va_data:08X} (FileOff 0x{raw_data:06X}) .. 0x{next_va:08X} (FileOff 0x{raw_data+payload_size:06X})")
    print(f"    Header   : start_addr=0x{start_addr:08X}, end_addr=0x{end_addr:08X}")
    print(f"    Size     : {payload_size} bytes (0x{payload_size:X})")
    print(f"    Entropy  : encrypted={ent_enc:.4f} -> decrypted={ent_dec:.4f}")
    print(f"    SHA-256  : {sha}")
    print(f"    First 32B: {dec[:32].hex()}")
    print(f"    Last  32B: {dec[-32:].hex()}")

    # Simulate the updater's ROM image buffer for reading magic, version, and checksum
    # Note: sub_4093E4 places data at logical offset (start_addr - base_off) of length payload_size,
    # and sub_409504 returns 0xFF outside [start_addr-base_off, end_addr-base_off].
    img_start = start_addr - base_off
    def rom_read(off, length):
        res = bytearray()
        for k in range(length):
            p = off + k
            if img_start <= p < img_start + payload_size:
                res.append(dec[p - img_start])
            else:
                res.append(0xFF)
        return bytes(res)

    if magic_off is not None and magic_off != -1:
        mbytes = rom_read(magic_off, 16)
        print(f"    Magic @ ROM+0x{magic_off:X}: {mbytes!r}")

    if ver_off is not None:
        if idx == 5:  # controller_fw: indirect pointer!
            ptr_bytes = rom_read(ver_off, 8)
            ptr = struct.unpack_from("<I", ptr_bytes, 0)[0]
            print(f"    VerPtr @ ROM+0x{ver_off:X}: {ptr_bytes.hex()} -> ptr=0x{ptr:08X} (ROM+0x{ptr - base_off:X})")
            vbytes = rom_read(ptr - base_off, 16)
            print(f"    Version @ 0x{ptr:08X}: {vbytes!r}")
        elif idx == 7:  # dv_dsp_fw: 18 bytes UTF-16BE / 16-bit padded!
            vbytes = rom_read(ver_off, 18)
            vstr = bytes(vbytes[1::2]).decode('latin1', errors='replace')
            print(f"    Version @ ROM+0x{ver_off:X} (18B): {vbytes.hex()} -> '{vstr}'")
        elif idx == 8:  # if_dsp_fw: 4 bytes
            vbytes = rom_read(ver_off, 16)
            print(f"    Version @ ROM+0x{ver_off:X}: {vbytes!r}")
        else:
            vbytes = rom_read(ver_off, 16)
            print(f"    Version @ ROM+0x{ver_off:X}: {vbytes!r}")

    if csum_rng is not None:
        cs_lo, cs_hi = csum_rng
        csum = 0
        for p in range(cs_lo, cs_hi + 1):
            if img_start <= p < img_start + payload_size:
                csum = (csum + dec[p - img_start]) & 0xFFFF
            else:
                csum = (csum + 0xFF) & 0xFFFF
        print(f"    16-bit Sum [0x{cs_lo:X}..0x{cs_hi:X}] (padded 0xFF): 0x{csum:04X}")

    # Also compute raw 16-bit sum of payload alone
    raw_sum16 = sum(dec) & 0xFFFF
    print(f"    Raw payload 16-bit byte sum: 0x{raw_sum16:04X}")

    # Find interesting printable strings (ASCII)
    strs = []
    for m in re.finditer(rb'[\x20-\x7e]{6,}', dec):
        s = m.group().decode('ascii')
        if any(k in s.upper() for k in ['ICOM', '7100', '3393', 'VER', 'REV', 'DATE', 'BOOT', 'FLASH', 'LOAD', 'CPU', 'DSP', 'SH', 'RX', 'H8', 'R8C', 'STM', 'ARM', 'CORTEX', 'TMS', 'ADSP', 'BLACKFIN', 'SHARC', 'BF', 'RENESAS', 'TEXAS', 'COPY', 'SCAN', 'CTCSS', 'MSK', 'D-STAR', 'DV', 'IF', 'SUB', 'MAIN', 'FRONT', 'CTRL', 'LCD', 'USB', 'CIV', 'CI-V', 'AMBE', 'VOCODER', 'COPYRIGHT', '201', '200']):
            strs.append((m.start(), s[:80]))
    if strs:
        print(f"    Notable ASCII strings ({len(strs)} found, showing up to 15):")
        for off, s in strs[:15]:
            print(f"      +0x{off:06X} (addr 0x{start_addr+off:08X}): {s!r}")

print(f"\nLast blob ended at VA 0x{prev_end_va:08X}, Key starts at VA 0x{KEY_VA:08X} (gap={KEY_VA - prev_end_va} bytes)")
