import struct
import math
import os
import re

EXE_PATH = os.path.join(os.path.dirname(os.path.dirname(os.path.abspath(__file__))), "Firm", "7100_fu_release_e5.exe")

with open(EXE_PATH, 'rb') as f:
    data = f.read()

# .data: VA=0x000A1000 (ImageBase 0x400000 -> 0x4A1000), RawOff=0x0009FC00, RawSize=0x0022BC00
DATA_RAW = 0x09FC00
DATA_VA  = 0x4A1000
DATA_SZ  = 0x22BC00
dsec = data[DATA_RAW:DATA_RAW+DATA_SZ]

def entropy(b):
    if not b: return 0.0
    c = [0]*256
    for x in b: c[x] += 1
    n = len(b)
    return -sum((v/n)*math.log2(v/n) for v in c if v)

# Fine-grained entropy scan (4KB blocks) of .data
print("=== Fine-grained (4KB) entropy scan of .data ===")
for off in range(0, len(dsec), 0x1000):
    blk = dsec[off:off+0x1000]
    ent = entropy(blk)
    if ent < 7.8 or off < 0x4000 or off > len(dsec) - 0xD000:
        f_off = DATA_RAW + off
        va = DATA_VA + off
        print(f"  FileOff=0x{f_off:06X} VA=0x{va:06X} (.data+0x{off:06X}): ent={ent:.3f} head={blk[:16].hex()}")

# Look for transitions between high entropy and low entropy at 256-byte granularity
print("\n=== High-entropy region boundaries (256-byte blocks, ent > 7.2) ===")
in_hi = False
hi_start = 0
for off in range(0, len(dsec), 0x100):
    ent = entropy(dsec[off:off+0x100])
    if ent > 7.2 and not in_hi:
        in_hi = True
        hi_start = off
    elif ent <= 7.2 and in_hi:
        if off - hi_start >= 0x400:
            print(f"  HIGH ENTROPY: FileOff=0x{DATA_RAW+hi_start:06X}..0x{DATA_RAW+off:06X} (VA 0x{DATA_VA+hi_start:06X}..0x{DATA_VA+off:06X}), Size=0x{off-hi_start:X} ({off-hi_start})")
        in_hi = False
if in_hi:
    off = len(dsec)
    print(f"  HIGH ENTROPY: FileOff=0x{DATA_RAW+hi_start:06X}..0x{DATA_RAW+off:06X} (VA 0x{DATA_VA+hi_start:06X}..0x{DATA_VA+off:06X}), Size=0x{off-hi_start:X} ({off-hi_start})")

# Dump ASCII strings from start of .data (first 0x3000 bytes) and end of .data (from FileOff 0x2C0000 to end)
print("\n=== Strings at start of .data (0x09FC00..0x0A3000) ===")
for m in re.finditer(rb'[\x20-\x7e]{4,}', data[0x09FC00:0x0A3000]):
    fo = 0x09FC00 + m.start()
    va = DATA_VA + (fo - DATA_RAW)
    print(f"  0x{fo:06X} (VA 0x{va:06X}): {m.group().decode('ascii')}")

print("\n=== Strings near end of .data (0x2C0000..0x2CB800) ===")
for m in re.finditer(rb'[\x20-\x7e]{4,}', data[0x2C0000:0x2CB800]):
    fo = 0x2C0000 + m.start()
    va = DATA_VA + (fo - DATA_RAW)
    s = m.group().decode('ascii')
    if any(k in s.upper() for k in ['7100', 'ICOM', 'MAIN', 'SUB', 'DSP', 'FPGA', 'CPU', 'FIRM', 'VER', 'ROM', 'HEX', 'BIN', 'COM', 'USB', 'CIV', 'CI-V', 'ERR', 'CHECK', 'SUM', 'CRC', 'FLASH', 'WRITE', 'READ', 'UPDAT', 'BOOT', 'DATA', 'PASS', 'FAIL', 'PROG', 'SH', 'H8', 'R8C', 'RX', 'TMS', 'ADSP', 'ARM', 'RENESAS', 'TI', 'BGA', 'COPY', 'SEND', 'RECV', 'WAIT', 'OPEN', 'PORT']):
        print(f"  0x{fo:06X} (VA 0x{va:06X}): {s}")
