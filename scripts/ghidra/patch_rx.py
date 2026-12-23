"""Corrects instruction definitions of rx-proc-ghidra against the RX instruction manual:
ADC used the new carry, SBB added the borrow, ROLC/RORC rotated the register's own bit instead of the carry,
SCMPU never reported "equal", SUNTIL set no flags, SHAR #imm,Rs,Rd set the flags from the source.
Usage: py -3.14 patch_rx.py <rx-proc-ghidra/data/languages>   then compile rx62t.slaspec and rx62t_sw4.slaspec with support/sleigh"""
import re, sys
from pathlib import Path
O = "$(O_flag) = (((a ^ r) & (b ^ r)) s< 0);"
def adc(s, d): return f"\n    local a:4 = {d};\n    local b:4 = {s};\n    local c:4 = zext($(C_flag));\n    local r:4 = a + b + c;\n    {O}\n    $(C_flag) = carry(a, b) || carry(a + b, c);\n    {d} = r;\n    setResultFlags(r);\n"
def sbb(s, d): return f"\n    local a:4 = {d};\n    local b:4 = {s};\n    local n:1 = ($(C_flag) == 0);\n    local r:4 = a - b - zext(n);\n    $(O_flag) = (((a ^ b) & (a ^ r)) s< 0);\n    $(C_flag) = (b < a) || ((n == 0) && (a == b));\n    {d} = r;\n    setResultFlags(r);\n"
STR = "\n    <loop>\n    if (R3 == 0) goto <end>;\n%s    goto <loop>;\n    <end>\n"
BODY = {
 ":ADC liop, reg0_4 ": adc("liop", "reg0_4"), ":ADC reg4_4, reg0_4 ": adc("reg4_4", "reg0_4"), ":ADC ld_src, reg0_4 ": adc("ld_src", "reg0_4"),
 ":SBB reg4_4, reg0_4 ": sbb("reg4_4", "reg0_4"), ":SBB ld_src, reg0_4 ": sbb("ld_src", "reg0_4"),
 ":ROLC reg0_4 ": "\n    local c:4 = zext($(C_flag));\n    $(C_flag) = reg0_4[31,1];\n    reg0_4 = (reg0_4 << 1) | c;\n    setResultFlags(reg0_4);\n",
 ":RORC reg0_4 ": "\n    local c:4 = zext($(C_flag));\n    $(C_flag) = reg0_4[0,1];\n    reg0_4 = (reg0_4 >> 1) | (c << 31);\n    setResultFlags(reg0_4);\n",
 ":SCMPU ": STR % "    local x:1 = *:1 R1;\n    local y:1 = *:1 R2;\n    R1 = R1 + 1;\n    R2 = R2 + 1;\n    R3 = R3 - 1;\n    $(C_flag) = (x >= y);\n    $(Z_flag) = (x == y);\n    if (x != y) goto <end>;\n    if (x == 0) goto <end>;\n",
}
def suntil(n, ext): return STR % f"    local tmp:4 = {ext};\n    R1 = R1 + {n};\n    R3 = R3 - 1;\n    $(C_flag) = (tmp >= R2);\n    $(Z_flag) = (tmp == R2);\n    if (tmp == R2) goto <end>;\n"
for i, (n, e) in enumerate(((1, "zext(*:1 R1)"), (2, "zext(*:2 R1)"), (4, "*:4 R1"))): BODY[f":SUNTIL^szdsc    is szdsc & op0_8 = 0x7F; op2_6 = 0b100000 & sz0_2 = {i} "] = suntil(n, e)
for f in ("rx62t.sinc", "rx62t_sw4.sinc"):
    p = Path(sys.argv[1]) / f; raw = p.read_bytes(); nl = b"\r\n" if b"\r\n" in raw else b"\n"; s = raw.decode("utf-8").replace("\r\n", "\n")
    for head, body in BODY.items():
        assert s.count("\n" + head) == 1, (f, head, s.count("\n" + head))
        i = s.index("\n" + head) + 1; j = s.index("{", i); k = s.index("\n}", j)
        s = s[:j + 1] + body.rstrip("\n") + s[k:]
    s, n = re.subn(r'(:SHAR "#"\^uimm0_5, reg4_4, reg0_4 .*?setResultFlags\()reg4_4', r"\1reg0_4", s, flags=re.S); assert n == 1
    p.write_bytes(s.encode("utf-8").replace(b"\n", nl))
