"""Two fixes for ghidra-h8s. 1) Make the Renesas ABI (args ER0/ER1, result ER0) the default in h8s_2000.cspec.
The module defaults to IAR's ER6 convention, which makes Ghidra delete live code in this firmware.
2) BTST must set Z to the INVERSE of the tested bit; the module sets it to the bit, inverting every btst/beq.
Usage: py -3.14 patch_h8s.py <H8S/data/languages>   then compile h8s_2000.slaspec with support/sleigh"""
import re, sys
from pathlib import Path
d = Path(sys.argv[1]); p = d / "h8s_2000.cspec"; s = p.read_text(encoding="utf-8")
proto = re.search(r'<prototype name="__regparam2".*?</prototype>', s, re.S)[0]
if "__renesas" not in s:
    s = re.sub(r"<default_proto>.*?</default_proto>",
               lambda m: "<default_proto>" + proto.replace("__regparam2", "__renesas") + "</default_proto>", s, count=1, flags=re.S)
    p.write_text(s, encoding="utf-8")
assert "__renesas" in s

fixed = 0
for f in d.glob("*.sinc"):
    t = f.read_text(encoding="utf-8")
    t = t.replace("$(Z) = (v >> (bit & 0b111)) & 1;", "$(Z) = ((v >> (bit & 0b111)) & 1) == 0;")
    t = re.sub(r"\$\(Z\) = (shifted:1|\(shifted:1 == 0\));", "$(Z) = ((shifted:1 & 1) == 0);", t)
    fixed += t.count("& 1) == 0;") + t.count("((shifted:1 & 1) == 0)")
    f.write_text(t, encoding="utf-8")
assert fixed == 5, f"expected the register form and 4 absolute-address forms of BTST, found {fixed}"

# 3) Checked against the H8S/2000 manual: rotates kept only the carry bit, MULXU/MULXS cut the product to half its width,
# ADDX/SUBX lost the first carry, INC/DEC changed C and H, and ROTxx #2 rotated by one.
def edit(name, *pairs):
    p = d / name; t = p.read_bytes().decode("utf-8"); crlf = "\r\n" in t; t = t.replace("\r\n", "\n")
    for old, new, n in pairs:
        if new in t and old not in t: continue  # already patched
        assert t.count(old) == n, (name, old, t.count(old)); t = t.replace(old, new)
    p.write_bytes((t.replace("\n", "\r\n") if crlf else t).encode("utf-8"))
edit("h8-insn-300-bit.sinc", ("local m = ~(1 << p);", "local m = (1 << p);", 1))
edit("h8-insn-300-arith.sinc",
     ("RD16 = zext(RD16:1 * RS8);\n\tupdate_ZNV(RD16);", "RD16 = zext(RD16:1) * zext(RS8);", 1),
     ("\tlocal v:1 = $(V);\n\tupdate_add(a, c);\n\t$(V) = $(V) | v;", "\tlocal v:1 = $(V);\n\tlocal cy:1 = $(C);\n\tupdate_add(a, c);\n\t$(V) = $(V) | v;\n\t$(C) = $(C) | cy;", 1),
     ("\tlocal v:1 = $(V);\n\tupdate_sub(a, c);\n\t$(V) = $(V) | v;", "\tlocal v:1 = $(V);\n\tlocal cy:1 = $(C);\n\tupdate_sub(a, c);\n\t$(V) = $(V) | v;\n\t$(C) = $(C) | cy;", 1),
     ("macro update_sub_dest", "macro update_inc(a, b) {\n\t$(V) = scarry(a, b);\n\ta = a + b;\n\tupdate_ZN(a);\n}\nmacro update_dec(a, b) {\n\t$(V) = sborrow(a, b);\n\ta = a - b;\n\tupdate_ZN(a);\n}\nmacro update_sub_dest", 1) if "update_inc(a" not in (d / "h8-insn-300-arith.sinc").read_text(encoding="utf-8") else ("\0", "", 0),
     ("{ update_sub(RD8, 1:1); }", "{ update_dec(RD8, 1:1); }", 1), ("{ update_add(RD8, 1:1); }", "{ update_inc(RD8, 1:1); }", 1))
edit("h8-insn-300h-arith.sinc",
     *[(f"{{ update_sub({r}, {n}:{w}); }}", f"{{ update_dec({r}, {n}:{w}); }}", 1) for r, w in (("RD16", 2), ("RD32", 4)) for n in (1, 2)],
     *[(f"{{ update_add({r}, {n}); }}", f"{{ update_inc({r}, {n}); }}", 1) for r in ("RD16", "RD32") for n in (1, 2)],
     ("RD16 = sext(RD16:1 * RS8);\n", "RD16 = sext(RD16:1) * sext(RS8);\n", 1), ("RD32 = sext(RD32:2 * RS16);\n", "RD32 = sext(RD32:2) * sext(RS16);\n", 1),
     ("RD32 = zext(RD32:2 * RS16);\n\tupdate_ZNV(RD32);", "RD32 = zext(RD32:2) * zext(RS16);", 1))
p = d / "h8s-insn-2000-bit.sinc"; t = p.read_bytes().decode("utf-8")
t, n = re.subn(r'(:rot(xl|xr|l|r)\.[bwl]\s+"#2, "[^{]*\{ instr_rot(?:xl|xr|l|r))\(', r"\1_2(", t); assert n in (0, 12), n
p.write_bytes(t.encode("utf-8"))
# 4) Bit instructions on @aa:32 worked on the address constant instead of the memory byte, so BCLR/BST writes were lost.
t = p.read_bytes().decode("utf-8")
t = re.sub(r"(?m)^(:b[^\n]*op16=0x6A3[08];[^{]*\{)([^}]*)\}", lambda m: m[1].replace("IMM32", "PTR32B") + m[2].replace("IMM32", "PTR32B") + "}", t)
assert not re.search(r"(?m)^:b.*\bIMM32\b", t); p.write_bytes(t.encode("utf-8"))
