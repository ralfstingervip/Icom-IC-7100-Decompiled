import struct
import os
import re

EXT_DIR = os.path.join(os.path.dirname(os.path.abspath(__file__)), "updater_analysis", "extracted")

def load(name):
    with open(os.path.join(EXT_DIR, name), "rb") as f:
        return f.read()

# ------------------------------------------------------------------
# 1. MAIN CPU (RX600 Big-Endian)
# ------------------------------------------------------------------
print("==================== 1. MAIN CPU (main_fw + main_loader) ====================")
main_fw = load("04_main_fw.bin")
main_ld = load("01_main_loader.bin")
print(f"main_fw size: 0x{len(main_fw):X} (mapped 0xFFF00000..0xFFFFFFFF)")
# RX600 fixed vector table at 0xFFFFFF80..0xFFFFFFFF (offset 0xFFF80..0xFFFFF)
print("RX600 Fixed Vector Table (0xFFFFFF80..0xFFFFFFFF, BE uint32):")
for off in range(0xFFF80, 0x100000, 4):
    val = struct.unpack_from(">I", main_fw, off)[0]
    addr = 0xFFF00000 + off
    if val != 0xFFFFFFFF or off >= 0xFFFFC:
        print(f"  0x{addr:08X}: 0x{val:08X}")
# Check first 64 bytes (relocatable vector table?)
print("First 16 uint32 BE at 0xFFF00000:")
vals = struct.unpack_from(">16I", main_fw, 0)
print(" ", [f"0x{v:08X}" for v in vals[:8]])
# Dump header region around 0xFFF00400..0xFFF00550 and 0xFFFFC000..0xFFFFC100
print("Region 0xFFF00470..0xFFF00510:")
print(" ", repr(main_fw[0x470:0x510]))
print("Region 0xFFFFC000..0xFFFFC080:")
print(" ", repr(main_fw[0xFC000:0xFC080]))
# Check non-FF ranges in main_fw (16KB blocks)
print("Non-0xFF occupancy (64KB blocks):")
for off in range(0, len(main_fw), 0x10000):
    blk = main_fw[off:off+0x10000]
    non_ff = sum(1 for b in blk if b != 0xFF)
    print(f"  0x{0xFFF00000+off:08X}..0x{0xFFF00000+off+0xFFFF:08X}: {non_ff:5d}/65536 non-0xFF")
# Search for RX6xx strings or version/OS/copyright strings
for m in re.finditer(rb'[A-Za-z0-9_\-\.\* ]{12,}', main_fw):
    s = m.group().decode('ascii')
    if any(k in s for k in ['RX', 'ICOM', 'IC-7100', '3393', 'Smalight', 'Ver', 'Copyright', 'CTCSS', 'SCAN', 'MSK', 'FLASH', 'BOOT']):
        print(f"  str @ 0x{0xFFF00000+m.start():08X}: {s!r}")

# ------------------------------------------------------------------
# 2. CONTROLLER CPU (ARM Cortex-M3 / STM32)
# ------------------------------------------------------------------
print("\n==================== 2. CONTROLLER CPU (controller_fw + controller_loader) ====================")
ctrl_fw = load("05_controller_fw.bin")
ctrl_ld = load("02_controller_loader.bin")
print(f"controller_fw size: 0x{len(ctrl_fw):X} (mapped 0x08000000..0x{0x08000000+len(ctrl_fw)-1:08X})")
print("Cortex-M Vector Table @ 0x08000000 (first 20 vectors, LE uint32):")
vec_names = ["SP_init", "Reset", "NMI", "HardFault", "MemManage", "BusFault", "UsageFault",
             "Res7", "Res8", "Res9", "Res10", "SVCall", "DebugMon", "Res13", "PendSV", "SysTick",
             "IRQ0", "IRQ1", "IRQ2", "IRQ3"]
for i in range(20):
    val = struct.unpack_from("<I", ctrl_fw, i*4)[0]
    print(f"  [{i:2d}] {vec_names[i]:10s}: 0x{val:08X}")
# Also check app vector table at 0x08004000! (Remember boot_range was 0x0000..0x3FFF!)
print("Cortex-M App Vector Table @ 0x08004000 (first 16 vectors, LE uint32):")
for i in range(16):
    val = struct.unpack_from("<I", ctrl_fw, 0x4000 + i*4)[0]
    print(f"  [{i:2d}] {vec_names[i]:10s}: 0x{val:08X}")
# Check tail of controller_fw around 0xBF7E0..0xBF820
print("Tail 0x080BF7E0..0x080BF820:")
for off in range(0xBF7E0, len(ctrl_fw), 4):
    val = struct.unpack_from("<I", ctrl_fw, off)[0]
    print(f"  0x{0x08000000+off:08X}: 0x{val:08X}  ({ctrl_fw[off:off+4]!r})")
# Check strings at ptrs in 0xBF7F8..0xBF808
for off in [0xBF7F8, 0xBF7FC]:
    ptr = struct.unpack_from("<I", ctrl_fw, off)[0]
    if 0x08000000 <= ptr < 0x08000000 + len(ctrl_fw):
        poff = ptr - 0x08000000
        print(f"  *0x{0x08000000+off:08X} -> 0x{ptr:08X}: {ctrl_fw[poff:poff+32]!r}")
# Check peripheral addresses in controller_loader (STM32F1 vs F2 vs F4 flash reg base: 0x40022000=F1, 0x40023C00=F2/F4)
print("32-bit constants in controller_loader in 0x40000000..0x400FFFFF (STM32 peripherals):")
periphs = set()
for off in range(0, len(ctrl_ld)-3, 4):
    v = struct.unpack_from("<I", ctrl_ld, off)[0]
    if 0x40000000 <= v <= 0x400FFFFF:
        periphs.add(v)
for v in sorted(periphs):
    print(f"  0x{v:08X}")
# Also check peripheral constants in controller_fw bootloader (0..0x4000)
periphs_fw = set()
for off in range(0, 0x4000-3, 4):
    v = struct.unpack_from("<I", ctrl_fw, off)[0]
    if 0x40000000 <= v <= 0x400FFFFF:
        periphs_fw.add(v)
print("STM32 peripheral constants in controller_fw bootloader (0x08000000..0x08003FFF):")
for v in sorted(periphs_fw):
    print(f"  0x{v:08X}")
# Check STM32/OS/copyright strings in controller_fw
for m in re.finditer(rb'[A-Za-z0-9_\-\.\* /]{12,}', ctrl_fw):
    s = m.group().decode('ascii')
    if any(k in s for k in ['STM', 'ARM', 'Cortex', 'ICOM', '3393', '7100', 'Smalight', 'Ver', 'Copyright', 'SX3393']):
        print(f"  str @ 0x{0x08000000+m.start():08X}: {s!r}")

# ------------------------------------------------------------------
# 3. SUB CPU (Renesas H8S / H8/300H Big-Endian)
# ------------------------------------------------------------------
print("\n==================== 3. SUB CPU (sub_fw + sub_loader) ====================")
sub_fw = load("06_sub_fw.bin")
sub_ld = load("03_sub_loader.bin")
print(f"sub_fw size: 0x{len(sub_fw):X} (mapped 0x000000..0x017FFF)")
print("Vector Table @ 0x000000 (first 16 BE uint32):")
for i in range(16):
    val = struct.unpack_from(">I", sub_fw, i*4)[0]
    print(f"  [{i:2d}] 0x{val:08X}")
print("App region @ 0x004000 (first 64 bytes):", sub_fw[0x4000:0x4040].hex())
print("Magic/header region @ 0x000500..0x000560:", repr(sub_fw[0x500:0x560]))
print("Version region @ 0x0041B0..0x0041E0:", repr(sub_fw[0x41B0:0x41E0]))
print("Tail @ 0x017FE0..0x018000:", sub_fw[0x17FE0:].hex(), repr(sub_fw[0x17FE0:]))
# Check 0xFFFFxx / 0xFFxxxx register references in sub_loader
print("I/O register addresses (0xFFxxxx) in sub_loader:")
regs = set()
for off in range(len(sub_ld)-3):
    v = struct.unpack_from(">I", sub_ld, off)[0]
    if 0x00FF0000 <= v <= 0x00FFFFFF and (v & 0xFFFF) >= 0xF000 or (0x00FF0600 <= v <= 0x00FF0700):
        regs.add(v)
# Better: find 0x00FFxxxx after 6A 20 / 6A A0 / 6A A8 / 6A 28 / 7A 0x
h8_regs = set()
for m in re.finditer(rb'(?:\x6a[\x20\x28\xa0\xa8]|\x7a[\x00-\x07])\x00(\xff..)', sub_ld, re.S):
    val = 0x00000000 | (m.group(1)[0] << 16) | (m.group(1)[1] << 8) | m.group(1)[2]
    h8_regs.add(val)
print("  Matched H8S 32-bit addr operands:", [f"0x{r:06X}" for r in sorted(h8_regs)[:30]])
# Also check 16-bit/8-bit short I/O addresses in sub_loader (e.g., 0xFFFFxx / 0xFFFE80..)
# Check non-FF occupancy of sub_fw in 4KB blocks
print("Non-0xFF occupancy of sub_fw (4KB blocks):")
for off in range(0, len(sub_fw), 0x1000):
    non_ff = sum(1 for b in sub_fw[off:off+0x1000] if b != 0xFF)
    if non_ff:
        print(f"  0x{off:06X}..0x{off+0xFFF:06X}: {non_ff:4d}/4096 non-0xFF")

# ------------------------------------------------------------------
# 4. DV DSP (TI TMS320C55x Boot Table)
# ------------------------------------------------------------------
print("\n==================== 4. DV DSP (dv_dsp_fw) ====================")
dv_fw = load("07_dv_dsp_fw.bin")
print(f"dv_dsp_fw size: 0x{len(dv_fw):X} ({len(dv_fw)} bytes)")

def parse_c55x_boottable(buf, start_off, label):
    print(f"--- Parsing C55x Boot Table '{label}' at offset 0x{start_off:X} ---")
    pos = start_off
    sig = struct.unpack_from(">H", buf, pos)[0]
    print(f"  Signature: 0x{sig:04X} (expected 0x09AA)")
    if sig != 0x09AA:
        print(f"  Raw 32 bytes: {buf[pos:pos+32].hex()}")
        return
    ep_hi, ep_lo = struct.unpack_from(">HH", buf, pos + 2)
    ep = (ep_hi << 16) | ep_lo
    reg_cnt = struct.unpack_from(">H", buf, pos + 6)[0]
    print(f"  Entry Point: 0x{ep:06X}, Register Config Count: {reg_cnt}")
    pos += 8
    for i in range(reg_cnt):
        raddr, rval = struct.unpack_from(">HH", buf, pos)
        print(f"    Reg[{i}]: [0x{raddr:04X}] = 0x{rval:04X}")
        pos += 4
    # Now sections: 16-bit word_count, 32-bit dest_addr (in 16-bit words or bytes? C55x: 32-bit word/byte addr depending on chip, let's check!)
    sec_idx = 0
    while pos + 2 <= len(buf):
        cnt = struct.unpack_from(">H", buf, pos)[0]
        if cnt == 0:
            print(f"  Terminator (0x0000) at offset 0x{pos:X} (end=0x{pos+2:X})")
            break
        if pos + 6 > len(buf):
            print(f"  Truncated section header at 0x{pos:X}")
            break
        d_hi, d_lo = struct.unpack_from(">HH", buf, pos + 2)
        dest = (d_hi << 16) | d_lo
        byte_len = cnt * 2
        print(f"  Section[{sec_idx:2d}]: file_off=0x{pos+6:06X} dest=0x{dest:06X} words=0x{cnt:04X} ({byte_len:6d} bytes)")
        pos += 6 + byte_len
        sec_idx += 1
        if sec_idx > 100:
            print("  (stopping after 100 sections)")
            break

parse_c55x_boottable(dv_fw, 0x000000, "offset 0x00000")
print(f"Bytes around 0x010000 (0x00FFF0..0x010040):")
print(f"  0x00FFF0: {dv_fw[0xFFF0:0x10000].hex()}")
print(f"  0x010000: {dv_fw[0x10000:0x10040].hex()}")
parse_c55x_boottable(dv_fw, 0x010000, "offset 0x10000")
# Also scan dv_fw for all occurrences of 09 AA
for m in re.finditer(b'\x09\xaa', dv_fw):
    if m.start() % 0x100 == 0 or m.start() in (0, 0x10000, 0x10020):
        print(f"  0x09AA found at 0x{m.start():06X}: {dv_fw[m.start():m.start()+16].hex()}")
# Check UTF-16BE / 16-bit ASCII strings in dv_fw
print("16-bit wide ASCII strings in dv_fw:")
for m in re.finditer(rb'(?:\x00[\x20-\x7e]){6,}', dv_fw):
    s = bytes(m.group()[1::2]).decode('ascii')
    print(f"  +0x{m.start():06X}: {s!r}")

# ------------------------------------------------------------------
# 5. IF DSP (TI TMS320C674x AIS Boot Image)
# ------------------------------------------------------------------
print("\n==================== 5. IF DSP (if_dsp_fw) ====================")
if_fw = load("08_if_dsp_fw.bin")
print(f"if_dsp_fw size: 0x{len(if_fw):X} ({len(if_fw)} bytes)")
pos = 0
magic = struct.unpack_from("<I", if_fw, pos)[0]
print(f"AIS Magic: 0x{magic:08X} ({if_fw[:4]!r})")
pos += 4
AIS_CMDS = {
    0x58535901: "SECTION_LOAD",
    0x58535902: "REQUEST_CRC",
    0x58535903: "ENABLE_CRC",
    0x58535904: "DISABLE_CRC",
    0x58535905: "JUMP",
    0x58535906: "JUMP_AND_CLOSE",
    0x58535907: "SET",
    0x58535908: "START_OVER",
    0x58535909: "COMP_SECTION_LOAD",
    0x5853590A: "SECTION_FILL",
    0x5853590B: "PING",
    0x5853590C: "GET",
    0x5853590D: "FUNCTION_EXECUTE",
    0x5853590E: "BOOT_TABLE",
    0x58535963: "SEQ_READ_ENABLE",
}
while pos + 4 <= len(if_fw):
    cmd = struct.unpack_from("<I", if_fw, pos)[0]
    cname = AIS_CMDS.get(cmd, f"UNKNOWN_0x{cmd:08X}")
    if cmd == 0x58535963: # SEQ_READ_ENABLE (no args)
        print(f"  @0x{pos:06X}: {cname}")
        pos += 4
    elif cmd == 0x5853590D: # FUNCTION_EXECUTE: uint16 func_idx, uint16 arg_cnt, arg_cnt*uint32
        fidx, acnt = struct.unpack_from("<HH", if_fw, pos + 4)
        args = struct.unpack_from(f"<{acnt}I", if_fw, pos + 8)
        print(f"  @0x{pos:06X}: {cname} func_idx={fidx} arg_cnt={acnt} args={[f'0x{a:08X}' for a in args]}")
        pos += 8 + acnt * 4
    elif cmd == 0x58535901: # SECTION_LOAD: uint32 addr, uint32 size, data[size]
        addr, sz = struct.unpack_from("<II", if_fw, pos + 4)
        print(f"  @0x{pos:06X}: {cname} dest=0x{addr:08X} size=0x{sz:06X} ({sz} bytes)")
        pos += 12 + sz
    elif cmd == 0x5853590A: # SECTION_FILL: uint32 addr, uint32 size, uint32 type, uint32 pattern
        addr, sz, typ, pat = struct.unpack_from("<IIII", if_fw, pos + 4)
        print(f"  @0x{pos:06X}: {cname} dest=0x{addr:08X} size=0x{sz:06X} type={typ} pat=0x{pat:08X}")
        pos += 20
    elif cmd == 0x58535907: # SET: uint32 type, uint32 addr, uint32 data, uint32 sleep
        typ, addr, dat, slp = struct.unpack_from("<IIII", if_fw, pos + 4)
        print(f"  @0x{pos:06X}: {cname} type={typ} addr=0x{addr:08X} data=0x{dat:08X} sleep={slp}")
        pos += 20
    elif cmd == 0x58535903 or cmd == 0x58535904: # ENABLE/DISABLE CRC
        print(f"  @0x{pos:06X}: {cname}")
        pos += 4
    elif cmd == 0x58535902: # REQUEST_CRC: uint32 expected_crc, uint32 seek_val
        crc, seek = struct.unpack_from("<II", if_fw, pos + 4)
        print(f"  @0x{pos:06X}: {cname} crc=0x{crc:08X} seek=0x{seek:08X}")
        pos += 12
    elif cmd == 0x58535906: # JUMP_AND_CLOSE: uint32 entrypoint
        ep = struct.unpack_from("<I", if_fw, pos + 4)[0]
        print(f"  @0x{pos:06X}: {cname} entry=0x{ep:08X}")
        pos += 8
        print(f"  AIS stream ended at 0x{pos:06X}; remaining {len(if_fw)-pos} bytes:")
        rem = if_fw[pos:]
        non_ff = [(pos+i, b) for i, b in enumerate(rem) if b != 0xFF]
        print(f"    Non-0xFF bytes after AIS end ({len(non_ff)}): {[(hex(a), hex(b), chr(b) if 32<=b<127 else '.') for a,b in non_ff[:32]]}")
        break
    else:
        print(f"  @0x{pos:06X}: {cname} — stopping parse. Next 16B: {if_fw[pos:pos+16].hex()}")
        break
