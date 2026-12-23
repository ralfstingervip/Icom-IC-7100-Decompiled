import struct
import os

EXT_DIR = os.path.join(os.path.dirname(os.path.abspath(__file__)), "updater_analysis", "extracted")
def load(n):
    with open(os.path.join(EXT_DIR, n), "rb") as f:
        return f.read()

# 1. Parse ALL sections of dv_dsp_fw (both 0x00000 and 0x10000) carefully!
dv = load("07_dv_dsp_fw.bin")

def parse_c55x_smart(buf, start_off, limit):
    print(f"\n=== Smart C55x Boot Table parse @ 0x{start_off:X} ===")
    sig = struct.unpack_from(">H", buf, start_off)[0]
    ep = struct.unpack_from(">I", buf, start_off + 2)[0]
    rcnt = struct.unpack_from(">H", buf, start_off + 6)[0]
    print(f"  sig=0x{sig:04X}, entry=0x{ep:06X}, reg_cnt={rcnt}")
    pos = start_off + 8 + rcnt * 4
    sec = 0
    while pos + 2 <= limit:
        # Check for 0x20 padding bytes
        pad_start = pos
        while pos < limit and buf[pos] == 0x20:
            pos += 1
        if pos != pad_start:
            print(f"    [pad @ 0x{pad_start:06X}: {pos - pad_start} bytes of 0x20]")
        if pos + 2 > limit:
            break
        cnt = struct.unpack_from(">H", buf, pos)[0]
        if cnt == 0:
            print(f"  END marker 0x0000 @ 0x{pos:06X} (total table bytes = 0x{pos+2-start_off:X})")
            break
        dest = struct.unpack_from(">I", buf, pos + 2)[0]
        print(f"  Sec[{sec:2d}] @ 0x{pos:06X}: count=0x{cnt:04X} ({cnt:5d} words = {cnt*2:5d} bytes), dest=0x{dest:06X}, data_end=0x{pos+6+cnt*2:06X}")
        pos += 6 + cnt * 2
        sec += 1
        if sec > 60:
            print("  (stopped at 60)")
            break

parse_c55x_smart(dv, 0x00000, 0x10000)
parse_c55x_smart(dv, 0x10000, len(dv))

# 2. Check RX600 main_fw peripheral addresses (3-byte or 4-byte) and check RX62N vs RX63N
print("\n=== MAIN CPU (RX600) peripheral check ===")
main_fw = load("04_main_fw.bin")
main_ld = load("01_main_loader.bin")
# Check 24-bit LE patterns in main_loader: 0x08xxxx (RX peripheral registers)
# In RX600: FCU RAM is 0x007F8000, FCU regs 0x007FC400..0x007FFFB0, FCU firmware ROM 0xFEFFE000
# SCI0..6: RX62N has SCI0=0x00088240, SCI1=0x00088248, SCI2=0x00088250, SCI3=0x00088258, SCI5=0x00088268, SCI6=0x00088270
#          RX63N has SCI0=0x0008A000, SCI1=0x0008A020, ...
# SYSTEM:  RX62N has SYSTEM=0x00080000 (SCKCR=0x00080020, MSTPCRA=0x00080010)
#          RX63N has SYSTEM=0x00080000 (PRCR=0x000803FE, SCKCR=0x00080020)
for label, pat in [
    ("RX62x SCI0 (0x088240 LE 24b)", b'\x40\x82\x08'),
    ("RX62x SCI1 (0x088248 LE 24b)", b'\x48\x82\x08'),
    ("RX62x SCI2 (0x088250 LE 24b)", b'\x50\x82\x08'),
    ("RX62x SCI5 (0x088268 LE 24b)", b'\x68\x82\x08'),
    ("RX62x SCI6 (0x088270 LE 24b)", b'\x70\x82\x08'),
    ("RX63x SCI0 (0x08A000 LE 24b)", b'\x00\xa0\x08'),
    ("RX63x SCI1 (0x08A020 LE 24b)", b'\x20\xa0\x08'),
    ("RX63x PRCR (0x0803FE LE 24b)", b'\xfe\x03\x08'),
    ("RX FCU FSTATR0 (0x7FC400 LE 24b)", b'\x00\xc4\x7f'),
    ("RX FCU FENTRYR (0x7FFFB2 LE 24b)", b'\xb2\xff\x7f'),
    ("RX FCU RAM (0x7F8000 LE 24b)", b'\x00\x80\x7f'),
    ("RX FCU ROM (0xFEFFE000 LE 32b)", b'\x00\xe0\xff\xfe'),
    ("RX62N/63N FCU FMODR (0x7FC402)", b'\x02\xc4\x7f'),
]:
    c_ld = main_ld.count(pat)
    c_fw = main_fw.count(pat)
    if c_ld or c_fw:
        print(f"  {label:36s}: main_loader={c_ld:2d}, main_fw={c_fw:4d}")

# Check RX600 bootloader area (0xFFFFC000..0xFFFFFFFF) for FCU / SCI references
boot_rx = main_fw[0xFC000:]
print("  In main_fw bootloader (0xFFFFC000..0xFFFFFFFF):")
for label, pat in [
    ("RX62x SCI0 (0x088240)", b'\x40\x82\x08'),
    ("RX62x SCI1 (0x088248)", b'\x48\x82\x08'),
    ("RX62x SCI2 (0x088250)", b'\x50\x82\x08'),
    ("RX62x SCI6 (0x088270)", b'\x70\x82\x08'),
    ("RX63x SCI0 (0x08A000)", b'\x00\xa0\x08'),
    ("RX63x SCI1 (0x08A020)", b'\x20\xa0\x08'),
    ("RX63x PRCR (0x0803FE)", b'\xfe\x03\x08'),
    ("RX FCU FENTRYR (0x7FFFB2)", b'\xb2\xff\x7f'),
    ("RX FCU FSTATR0 (0x7FC400)", b'\x00\xc4\x7f'),
    ("RX FCU RAM (0x7F8000)", b'\x00\x80\x7f'),
    ("RX FCU ROM (0xFEFFE000)", b'\x00\xe0\xff\xfe'),
]:
    c = boot_rx.count(pat)
    if c:
        print(f"    {label:30s}: {c}")

# 3. Check IF DSP AIS function_execute details (C6745/C6747 vs C6748)
# On TMS320C6745/C6747/OMAP-L137 (spraat2f):
#   func 0: PLL0 config (2 args)
#   func 1: EMIFA/SDRAM (5 args)
#   func 2: EMIFB/SDRAM (4 args)
#   func 3: EMIFA async (5 args)
#   func 4: PLL & Clock (1 arg)
#   func 5: PSC config? Wait: let's check args=['0x1D000204', '0x01060192', '0x00000005']
#   WAIT A SECOND!
#   Look at arg0 = 0x1D000204, arg1 = 0x01060192, arg2 = 0x00000005!
#   On TMS320C6745/C6747 (spraat2f):
#     Function 5 = PLL and Clock Configuration? NO!
#     Wait: 0x1D = 29 (PLLM=29 -> x30!), 0x00, 0x02 (POSTDIV), 0x04 (PLLDIV)...
#     In TMS320C6745/C6747 AIS: func_idx=5 has 3 args: pllcfg0, pllcfg1, periph_clk!
#     Actually let's check L2 RAM code in if_dsp_fw for peripheral base addresses (0x01C00000..0x01F00000)
print("\n=== IF DSP (C674x) peripheral check ===")
if_fw = load("08_if_dsp_fw.bin")
# Check 16-bit upper halves loaded via MVKH (in C674x, MVKH encodes 16-bit constant; let's check data tables for 0x01Cxxxxx / 0x01Dxxxxx / 0x01Exxxxx)
ti_addrs = set()
for off in range(0, len(if_fw)-3, 4):
    v = struct.unpack_from("<I", if_fw, off)[0]
    if 0x01C00000 <= v <= 0x01F00000 and (v & 0x3) == 0:
        ti_addrs.add(v)
print(f"  Aligned 0x01C00000..0x01F00000 words in if_dsp_fw ({len(ti_addrs)}): {[f'0x{a:08X}' for a in sorted(ti_addrs)[:25]]}")
