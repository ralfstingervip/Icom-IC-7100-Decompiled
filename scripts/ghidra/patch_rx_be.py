"""Add language RX:BE:32:SW4 to rx-proc-ghidra: true big-endian registers and data, little-endian instruction tokens.

The module's own RX:BE languages reuse the little-endian .sla, so the decompiler resolves "low byte of R1" to the
HIGH byte (movu.b r1,r5 became r1 >> 0x18). This variant is compiled big-endian; code must be loaded already
word-swapped (prep_ghidra.py does that). Also fixes SSTR.B/.W storing 4 bytes. Compile with support/sleigh afterwards.
Usage: py -3.14 patch_rx_be.py <rx-proc-ghidra/data/languages>"""
import re, sys
from pathlib import Path
d = Path(sys.argv[1])
def sub(s, a, b, n):
    s, k = re.subn(a, b, s); assert k == n, (a, k, n); return s
spec = (d / "rx62t.slaspec").read_text(encoding="utf-8")
spec = sub(spec, r"define endian=little;", "define endian=big;", 1)
spec = sub(spec, r"\[ A0LO A0HI A1LO A1HI \]", "[ A0HI A0LO A1HI A1LO ]", 1)
spec = sub(spec, r'@include "rx62t.sinc"', '@include "rx62t_sw4.sinc"', 1)
(d / "rx62t_sw4.slaspec").write_text(spec, encoding="utf-8")
sinc = (d / "rx62t.sinc").read_text(encoding="utf-8")
sinc = sub(sinc, r"define token (data\d+) \((16|24|32)\)", r"define token \1 (\2) endian=little", 3)
sinc = sub(sinc, r"\*:([12]) R1 = R2;", r"*:\1 R1 = R2:\1;", 2)
(d / "rx62t_sw4.sinc").write_text(sinc, encoding="utf-8")
ld = (d / "rx62t.ldefs").read_text(encoding="utf-8")
if "RX:BE:32:SW4" not in ld:
    ld = ld.replace("</language_definitions>", """  <language processor="RX" endian="big" size="32" variant="SW4" version="1.0" slafile="rx62t_sw4.sla"
            processorspec="rx62t.pspec" id="RX:BE:32:SW4">
    <description>Renesas RXv1/RXv2, big-endian data, code pre-swapped per 32-bit word</description>
    <compiler name="default" spec="rx62t.cspec" id="default"/>
  </language>
</language_definitions>""")
    (d / "rx62t.ldefs").write_text(ld, encoding="utf-8")
