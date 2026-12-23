"""Names the registers a call destroys. All three third-party modules leave this out, and Ghidra then lets an old
argument "survive" a call: `if (param_1 == 0)` where the code tests the result of the call.
For RX it also corrects the argument and result registers (Renesas: arguments in R1-R4, then the stack; R15 is only the
address for a structure result; result in R1). 8-byte results in R2:R1 are given
function by function in IdaImport.java, because a general rule makes Ghidra see false pairs. The module had R15 as fifth argument and R2-R4, R14 as results.
Usage: py -3.14 patch_cspec.py <Ghidra/Extensions>   (no compile step; run after patch_h8s.py)"""
import re, sys
from pathlib import Path
KILLED = {"rx-proc-ghidra/data/languages/rx62t.cspec": "R1 R2 R3 R4 R5 R14 R15".split(),
          "H8S/data/languages/h8s_2000.cspec": ["er0", "er1"],
          "C6000/data/languages/c6000.cspec": ["A4", "A5"]}   # only the result: cl6x knows which other registers a callee leaves alone, and uses that
for f, regs in KILLED.items():
    p = Path(sys.argv[1]) / f; s = p.read_bytes().decode("utf-8")
    a = s.index("<default_proto>"); b = s.index("</default_proto>", a); d = s[a:b]
    if "<killedbycall>" not in d:
        d = d.replace("</unaffected>", "</unaffected>\n      <killedbycall>" + "".join(f'<register name="{r}"/>' for r in regs) + "</killedbycall>", 1)
        if "rx62t" in f:
            d = d.replace('extrapop="unknown"', 'extrapop="4"')   # RTS and RTSD always leave the caller's stack as it was
            i, o = d.index("<output>"), d.index("</output>")
            d = d[:i] + '<output><pentry minsize="1" maxsize="4" extension="inttype"><register name="R1"/></pentry>' + d[o:]
            d, n = re.subn(r'<pentry[^>]*>\s*<register name="R15"/>\s*</pentry>', "", d); assert n == 1
        p.write_bytes((s[:a] + d + s[b:]).encode("utf-8"))
    assert "<killedbycall>" in p.read_text(encoding="utf-8"), f
