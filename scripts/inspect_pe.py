import struct
import math
import re
import os
import sys

EXE_PATH = os.path.join(os.path.dirname(os.path.dirname(os.path.abspath(__file__))), "Firm", "7100_fu_release_e5.exe")

def entropy(data: bytes) -> float:
    if not data:
        return 0.0
    counts = [0] * 256
    for b in data:
        counts[b] += 1
    n = len(data)
    ent = 0.0
    for c in counts:
        if c:
            p = c / n
            ent -= p * math.log2(p)
    return ent

def parse_pe(data: bytes):
    print(f"File size: {len(data)} (0x{len(data):X}) bytes")
    print(f"Overall entropy: {entropy(data):.4f}")
    if data[:2] != b'MZ':
        print("Not an MZ executable!")
        return
    e_lfanew = struct.unpack_from('<I', data, 0x3C)[0]
    print(f"e_lfanew: 0x{e_lfanew:X}")
    if data[e_lfanew:e_lfanew+4] != b'PE\x00\x00':
        print("Not a valid PE signature!")
        return

    machine, num_sections, timestamp, sym_ptr, num_syms, opt_hdr_size, chars = struct.unpack_from('<HHIIIHH', data, e_lfanew + 4)
    print(f"Machine: 0x{machine:04X} ({'x86' if machine==0x14c else 'x64' if machine==0x8664 else 'other'})")
    print(f"NumberOfSections: {num_sections}, TimeDateStamp: 0x{timestamp:08X}, OptHdrSize: 0x{opt_hdr_size:X}, Characteristics: 0x{chars:04X}")

    opt_off = e_lfanew + 24
    opt_magic = struct.unpack_from('<H', data, opt_off)[0]
    is_pe64 = (opt_magic == 0x20B)
    print(f"Optional Header Magic: 0x{opt_magic:04X} ({'PE32+' if is_pe64 else 'PE32'})")

    ep_rva = struct.unpack_from('<I', data, opt_off + 16)[0]
    if is_pe64:
        image_base = struct.unpack_from('<Q', data, opt_off + 24)[0]
        dd_off = opt_off + 112
        num_dd = struct.unpack_from('<I', data, opt_off + 108)[0]
    else:
        image_base = struct.unpack_from('<I', data, opt_off + 28)[0]
        dd_off = opt_off + 96
        num_dd = struct.unpack_from('<I', data, opt_off + 92)[0]
    print(f"ImageBase: 0x{image_base:X}, EntryPoint RVA: 0x{ep_rva:X} (VA: 0x{image_base+ep_rva:X})")

    dd_names = [
        "Export", "Import", "Resource", "Exception", "Security", "BaseReloc",
        "Debug", "Arch", "GlobalPtr", "TLS", "LoadConfig", "BoundImport",
        "IAT", "DelayImport", "CLR", "Reserved"
    ]
    data_dirs = {}
    print("\nData Directories:")
    for i in range(min(num_dd, 16)):
        rva, size = struct.unpack_from('<II', data, dd_off + i * 8)
        if rva or size:
            print(f"  [{i:2d}] {dd_names[i]:12s}: RVA=0x{rva:08X} Size=0x{size:08X} ({size})")
            data_dirs[dd_names[i]] = (rva, size)

    sec_off = opt_off + opt_hdr_size
    sections = []
    max_raw_end = 0
    print("\nSections:")
    for i in range(num_sections):
        off = sec_off + i * 40
        name = data[off:off+8].rstrip(b'\x00').decode('latin1')
        vsize, va, rsize, roff, _, _, _, _, schars = struct.unpack_from('<IIIIIIHHI', data, off + 8)
        sec_data = data[roff:roff+rsize]
        ent = entropy(sec_data)
        print(f"  {name:8s} VA=0x{va:08X} VSize=0x{vsize:08X} RawOff=0x{roff:08X} RawSize=0x{rsize:08X} ({rsize:9d}) Chars=0x{schars:08X} Ent={ent:.4f}")
        sections.append((name, va, vsize, roff, rsize, schars))
        if roff + rsize > max_raw_end:
            max_raw_end = roff + rsize

    print(f"\nMax section raw end: 0x{max_raw_end:X} ({max_raw_end})")
    if max_raw_end < len(data):
        ov = data[max_raw_end:]
        print(f"Overlay found! Offset=0x{max_raw_end:X}, Size=0x{len(ov):X} ({len(ov)} bytes), Entropy={entropy(ov):.4f}")
        print(f"Overlay first 64 bytes: {ov[:64].hex()}")
        print(f"Overlay first 64 ascii: {''.join(chr(b) if 32<=b<127 else '.' for b in ov[:64])}")
    else:
        print("No overlay.")

    def rva_to_off(rva):
        for name, va, vsize, roff, rsize, _ in sections:
            if va <= rva < va + max(vsize, rsize):
                return roff + (rva - va)
        return None

    # Parse resources
    if "Resource" in data_dirs:
        res_rva, res_size = data_dirs["Resource"]
        res_base = rva_to_off(res_rva)
        print(f"\nParsing Resource Directory at RVA=0x{res_rva:X}, FileOff=0x{res_base:X}, Size=0x{res_size:X}:")
        
        RT_NAMES = {
            1: "RT_CURSOR", 2: "RT_BITMAP", 3: "RT_ICON", 4: "RT_MENU",
            5: "RT_DIALOG", 6: "RT_STRING", 7: "RT_FONTDIR", 8: "RT_FONT",
            9: "RT_ACCELERATOR", 10: "RT_RCDATA", 11: "RT_MESSAGETABLE",
            12: "RT_GROUP_CURSOR", 14: "RT_GROUP_ICON", 16: "RT_VERSION",
            24: "RT_MANIFEST"
        }

        def read_res_name(name_off):
            pos = res_base + (name_off & 0x7FFFFFFF)
            length = struct.unpack_from('<H', data, pos)[0]
            return data[pos+2:pos+2+length*2].decode('utf-16le', errors='replace')

        def walk_res(dir_off, level=0, path=None):
            if path is None:
                path = []
            pos = res_base + dir_off
            chars, ts, maj, minv, num_named, num_id = struct.unpack_from('<IIHHHH', data, pos)
            total = num_named + num_id
            for i in range(total):
                e_pos = pos + 16 + i * 8
                name_or_id, data_or_subdir = struct.unpack_from('<II', data, e_pos)
                if name_or_id & 0x80000000:
                    label = f'"{read_res_name(name_or_id)}"'
                else:
                    if level == 0 and name_or_id in RT_NAMES:
                        label = f"{RT_NAMES[name_or_id]}({name_or_id})"
                    else:
                        label = str(name_or_id)
                if data_or_subdir & 0x80000000:
                    walk_res(data_or_subdir & 0x7FFFFFFF, level + 1, path + [label])
                else:
                    de_pos = res_base + data_or_subdir
                    d_rva, d_size, cp, _ = struct.unpack_from('<IIII', data, de_pos)
                    d_off = rva_to_off(d_rva)
                    blob = data[d_off:d_off+d_size] if d_off is not None else b''
                    ent = entropy(blob)
                    head = blob[:24].hex()
                    ascii_head = ''.join(chr(b) if 32<=b<127 else '.' for b in blob[:24])
                    print(f"  {'/'.join(path + [label]):40s} RVA=0x{d_rva:08X} FileOff=0x{d_off:08X} Size={d_size:9d} (0x{d_size:X}) Ent={ent:.3f} Head={head} | {ascii_head}")

        walk_res(0)

    # Search for common archive / firmware signatures across whole file
    print("\nSearching for magic signatures:")
    sigs = [
        (b'PK\x03\x04', "ZIP local header"),
        (b'MSCF', "CAB archive"),
        (b'7z\xbc\xaf\x27\x1c', "7z archive"),
        (b'\x1f\x8b\x08', "GZIP"),
        (b'BZh', "BZIP2"),
        (b'Rar!', "RAR"),
        (b'IC-7100', "IC-7100 ASCII"),
        (b'I\x00C\x00-\x007\x001\x000\x000\x00', "IC-7100 UTF16"),
        (b'ICOM', "ICOM ASCII"),
        (b'MAIN', "MAIN"),
        (b'DSP', "DSP"),
        (b'SUB', "SUB"),
        (b'FPGA', "FPGA"),
        (b'S0', "S-Record S0"),
        (b':02000004', "Intel HEX ext addr"),
        (b'MZ\x90\x00', "Embedded MZ"),
    ]
    for sig, desc in sigs:
        matches = []
        start = 0
        while True:
            idx = data.find(sig, start)
            if idx == -1:
                break
            matches.append(idx)
            start = idx + 1
            if len(matches) >= 15:
                break
        if matches:
            print(f"  {desc:22s}: {len(matches)}{'+' if len(matches)==15 else ''} matches at {[hex(m) for m in matches[:10]]}")

    # Entropy map in 64KB chunks
    print("\nEntropy map (64KB chunks):")
    chunk = 65536
    for off in range(0, len(data), chunk):
        blk = data[off:off+chunk]
        ent = entropy(blk)
        bar = '#' * int(ent * 5)
        print(f"  0x{off:06X} - 0x{off+len(blk):06X}: {ent:.3f} {bar}")

with open(EXE_PATH, 'rb') as f:
    data = f.read()
parse_pe(data)
