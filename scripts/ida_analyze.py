import ida_auto
import ida_bytes
import ida_funcs
import ida_name
import ida_xref
import ida_segment
import idautils
import idc
import os

try:
    import ida_hexrays
    HAS_HEXRAYS = ida_hexrays.init_hexrays_plugin()
except Exception:
    HAS_HEXRAYS = False

OUT_PATH = os.path.join(os.path.dirname(os.path.abspath(__file__)), "updater_analysis", "ida_report.txt")

ida_auto.auto_wait()

lines = []
def log(s=""):
    lines.append(str(s))

log(f"HAS_HEXRAYS = {HAS_HEXRAYS}")

# 1. Check xrefs to strings ICOM3393* and thrProg
targets = [
    0x4A10C4, 0x4A10CE, 0x4A10D8, 0x4A10E2, 0x4A10EC,
    0x4A264C, 0x4A2656, 0x4A2660, 0x4A266A, 0x4A2674,
    0x4A3715, 0x4A371C, 0x4A3726, 0x4A3730, 0x4A373A, 0x4A3744,
]

ref_funcs = set()

log("\n=== XREFS to known ICOM3393 strings ===")
for ea in targets:
    xrefs = list(idautils.XrefsTo(ea))
    if xrefs:
        log(f"Target 0x{ea:08X}:")
        for x in xrefs:
            fn = ida_funcs.get_func(x.frm)
            fname = ida_name.get_name(fn.start_ea) if fn else "NO_FUNC"
            faddr = fn.start_ea if fn else 0
            log(f"  from 0x{x.frm:08X} ({fname} @ 0x{faddr:08X}) type={x.type}")
            if fn:
                ref_funcs.add(fn.start_ea)

# 2. Scan ALL code xrefs / immediate operands referencing .data in range 0x4A3700..0x6C2600
log("\n=== References into firmware blob region (0x4A3700..0x6C2600) ===")
blob_refs = []
seg_text = ida_segment.get_segm_by_name(".text")
if seg_text:
    ea = seg_text.start_ea
    while ea < seg_text.end_ea:
        for xref in idautils.XrefsFrom(ea):
            if 0x4A3700 <= xref.to <= 0x6C2600:
                fn = ida_funcs.get_func(ea)
                fname = ida_name.get_name(fn.start_ea) if fn else "NO_FUNC"
                blob_refs.append((ea, xref.to, fn.start_ea if fn else 0, fname))
                if fn:
                    ref_funcs.add(fn.start_ea)
        ea = ida_bytes.next_head(ea, seg_text.end_ea)

for frm, to, fstart, fname in blob_refs:
    log(f"  code 0x{frm:08X} ({fname} @ 0x{fstart:08X}) -> 0x{to:08X} (FileOff=0x{to-0x4A1000+0x9FC00:06X}) | {idc.generate_disasm_line(frm, 0)}")

# 3. Also scan .data pointers (relocated dwords or dwords in 0x4A3700..0x6C2600) inside .data outside the blob
log("\n=== Data pointers in .data (0x4A1000..0x4A3750 and 0x6C1000..0x6CCBFF) pointing to 0x4A3700..0x6C2600 ===")
for start, end in [(0x4A1000, 0x4A3750), (0x6C1000, 0x6CCBFF)]:
    for ea in range(start, end - 3, 4):
        val = ida_bytes.get_dword(ea)
        if 0x4A3740 <= val <= 0x6C2600:
            log(f"  [0x{ea:08X}] = 0x{val:08X} (FileOff=0x{val-0x4A1000+0x9FC00:06X})")

# 4. Also check xrefs to "Firmware of MAIN CPU" etc. around 0x6C3800..0x6C4000
log("\n=== XREFS to update status strings (0x6C3200..0x6C4000) ===")
for ea in range(0x6C3200, 0x6C4000):
    xrefs = list(idautils.XrefsTo(ea))
    if xrefs:
        s = ida_bytes.get_strlit_contents(ea, -1, 0)
        s_str = s.decode('latin1', errors='replace') if s else ""
        if s_str:
            for x in xrefs:
                fn = ida_funcs.get_func(x.frm)
                fname = ida_name.get_name(fn.start_ea) if fn else "NO_FUNC"
                log(f"  0x{ea:08X} '{s_str[:50]}' <- 0x{x.frm:08X} ({fname} @ 0x{fn.start_ea if fn else 0:08X})")
                if fn:
                    ref_funcs.add(fn.start_ea)

# 5. List all user functions (in .text, say 0x401000..0x430000 or wherever Borland user code lives)
# Borland C++ puts user code at the beginning of .text before VCL/RTL!
log(f"\n=== Found {len(ref_funcs)} referencing functions ===")
for fstart in sorted(ref_funcs):
    fn = ida_funcs.get_func(fstart)
    log(f"  0x{fstart:08X} - 0x{fn.end_ea:08X} (size 0x{fn.end_ea-fstart:X}): {ida_name.get_name(fstart)}")

# Decompile or disassemble all referencing functions
for fstart in sorted(ref_funcs):
    fn = ida_funcs.get_func(fstart)
    log(f"\n================ FUNCTION 0x{fstart:08X} ({ida_name.get_name(fstart)}) ================")
    if HAS_HEXRAYS:
        try:
            cfunc = ida_hexrays.decompile(fstart)
            if cfunc:
                log(str(cfunc))
                continue
        except Exception as e:
            log(f"[Decompile error: {e}]")
    # Fallback disassembly
    ea = fn.start_ea
    while ea < fn.end_ea:
        log(f"  0x{ea:08X}: {idc.generate_disasm_line(ea, 0)}")
        ea = ida_bytes.next_head(ea, fn.end_ea)

with open(OUT_PATH, "w", encoding="utf-8") as f:
    f.write("\n".join(lines))

idc.qexit(0)
