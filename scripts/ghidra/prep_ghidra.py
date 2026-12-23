"""Export IDA function boundaries, symbols and memory maps as TSV + flat images for DecompileAll.java.
Usage: py -3.14 prep_ghidra.py <workdir>"""
import json, re, sys
from pathlib import Path
ROOT = Path(__file__).resolve().parents[2]
DEC, EXT = ROOT / "decompiled", ROOT / "extracted"
# target: (language, image base, [(file, load address)])
T = {
    "main_cpu": ("RX:BE:32:SW4", 0xFFF00000, [("04_main_fw.bin", 0xFFF00000)]),
    "main_loader": ("RX:BE:32:SW4", 0x27C, [("01_main_loader.bin", 0x27C)]),
    "sub_cpu": ("h8s_2000:BE:32:normal", 0, [("06_sub_fw.bin", 0)]),
    "sub_loader": ("h8s_2000:BE:32:normal", 0xFFE0FC, [("03_sub_loader.bin", 0xFFE0FC)]),
    "controller_cpu": ("ARM:LE:32:Cortex", 0x08000000, [("05_controller_fw.bin", 0x08000000)]),
    "if_dsp": ("C6000:LE:32:analysis", 0x11800000,
               [(f"if_dsp_sections/{p.name}", int(p.stem.split("0x")[1], 16)) for p in sorted((EXT / "if_dsp_sections").glob("*.bin"))]),
}
# RX big-endian flash stores code with each 32-bit word byte-reversed; undo that for the code ranges only.
SW4 = {"main_cpu": [(0xFFF004E4, 0xFFF7CC24), (0xFFFFC134, 0xFFFFE354)], "main_loader": [(0x27C, 0x5EC)]}
work = Path(sys.argv[1])
# Routines IDA merged into a neighbour; found while documenting. Same list is used by the other scripts.
EXTRA = json.loads((ROOT / "Rev Eng" / "extra_functions.json").read_text())
for t, (lang, base, parts) in T.items():
    if len(sys.argv) > 2 and t not in sys.argv[2:]: continue
    d = work / t; d.mkdir(parents=True, exist_ok=True)
    img = bytearray(max(a + (EXT / f).stat().st_size for f, a in parts) - base)
    for f, a in parts:
        b = (EXT / f).read_bytes(); img[a - base:a - base + len(b)] = b
    for a, b in SW4.get(t, ()):
        for i in range(a - base, b - base, 4): img[i:i + 4] = img[i:i + 4][::-1]
    (d / "image.bin").write_bytes(img)
    end = base + len(img)
    load = lambda n: json.loads((DEC / t / n).read_text(encoding="utf-8"))
    ok = lambda s: re.sub(r"[^\w.$]", "_", s)
    (d / "funcs.tsv").write_text("".join(f"{int(f['ea'],16):x}\t{int(f['end_ea'],16):x}\t{ok(f['name'])}\n" for f in load("functions.json")) +
                                   "".join(f"{int(a,16):x}\t{int(a,16)+2:x}\tsub_{int(a,16):X}\n" for a in EXTRA.get(t, ())), encoding="utf-8")
    (d / "names.tsv").write_text("".join(f"{int(n['ea'],16):x}\t{ok(n['name'])}\n" for n in load("names.json") if not n["is_func_start"]), encoding="utf-8")
    # Uninitialised blocks: every IDA segment part that the image does not already back.
    rows = []
    for s in load("segments.json"):
        a, b = int(s["start_ea"], 16), int(s["end_ea"], 16)
        for x, y in ((a, min(b, base)), (max(a, end), b)):
            if x < y: rows.append(f"{ok(s['name'])}\t{x:x}\t{y - x:x}\n")
    (d / "blocks.tsv").write_text("".join(rows))
    (d / "sw4.tsv").write_text("".join(f"{a:x}\t{b:x}\n" for a, b in SW4.get(t, ())))
    (d / "lang.txt").write_text(f"{lang}\n{base:x}\n")
    print(t, lang, hex(base), hex(len(img)), rows)
