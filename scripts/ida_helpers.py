import ida_auto
import ida_bytes
import ida_funcs
import ida_name
import idautils
import idc
import ida_hexrays

ida_auto.auto_wait()
ida_hexrays.init_hexrays_plugin()

lines = []
def log(s=""):
    lines.append(str(s))

key = ida_bytes.get_bytes(0x6C2140, 0x1B)
log(f"Key @ 0x6C2140 (27 bytes): {key.hex()}")
log(f"Key bytes (signed int8): {[b - 256 if b >= 128 else b for b in key]}")
log(f"Key bytes (unsigned): {list(key)}")
log(f"Key ASCII: {''.join(chr(b) if 32<=b<127 else '.' for b in key)}")

# Also dump unk_6C215C (20 bytes = 5 dwords)
t5 = ida_bytes.get_bytes(0x6C215C, 20)
import os
import struct
log(f"unk_6C215C (5 dwords): {struct.unpack('<5I', t5)}")

# Dump all functions from 0x408470 to 0x409600
for ea in idautils.Functions(0x408470, 0x409600):
    fn = ida_funcs.get_func(ea)
    log(f"\n=== 0x{ea:08X} ({ida_name.get_name(ea)}) size=0x{fn.end_ea-ea:X} ===")
    try:
        cfunc = ida_hexrays.decompile(ea)
        if cfunc:
            log(str(cfunc))
    except Exception as e:
        log(f"[Decompile err: {e}]")

out_path = os.path.join(os.path.dirname(os.path.abspath(__file__)), "updater_analysis", "ida_helpers.txt")
os.makedirs(os.path.dirname(out_path), exist_ok=True)
with open(out_path, "w", encoding="utf-8") as f:
    f.write("\n".join(lines))

idc.qexit(0)
