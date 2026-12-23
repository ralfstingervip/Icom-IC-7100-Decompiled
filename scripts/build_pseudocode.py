"""Collect C for every function of all 9 targets into 'Rev Eng/pseudocode/<target>/<first>-<last>.c'.
Sources: Hex-Rays (ARM), Ghidra decomp.txt (RX, H8S, C674x), lift_c55x.py (C55x).
Usage: py -3.14 build_pseudocode.py <ghidra workdir> [target...]"""
import json, re, sys
from pathlib import Path
from lift_c55x import lift_file
ROOT = Path(__file__).resolve().parents[1]
DEC, OUT = ROOT / "decompiled", ROOT / "Rev Eng" / "pseudocode"
# Hand-checked corrections where the decompiler is provably wrong: (target, address) -> (regex, replacement)
FIXUPS = {("if_dsp", 0x11815100): (r"(?s) */\* WARNING: Could not recover jumptable at 0x1181523c.*?return fVar9;",
                                   "    return fVar9;  /* branch to A10, which holds the saved return address (B3) */")}
CHUNK = 55_000  # chars per file, so one file fits one read
HEX, GHI, C55 = ("controller_cpu", "controller_loader"), ("main_cpu", "main_loader", "sub_cpu", "sub_loader", "if_dsp"), ("dv_dsp", "dv_dsp_boot")


EXTRA = json.loads((ROOT / "Rev Eng" / "extra_functions.json").read_text())  # routines IDA merged into a neighbour
# Functions where Ghidra's C is wrong because C6000 results arrive cycles later; the corrected loops are written by hand.
PIPELINED = json.loads((ROOT / "Rev Eng" / "pipelined.json").read_text())
FIXDIR = ROOT / "Rev Eng" / "pseudocode_fixes"
FLAW = re.compile(r"JUMPOUT\(|decompilation failure|call analysis failed")


def ghidra(work, t):
    out = {}
    if not (work / t / "decomp.txt").exists(): return out
    for rec in re.split(r"(?m)^@@ ", (work / t / "decomp.txt").read_text(encoding="utf-8", errors="replace"))[1:]:
        head, _, body = rec.partition("\n")
        ea, name, status, size = head.split()
        body = re.sub(r"(?m)^/\* WARNING: (Globals starting|Removing unreachable).*\n", "", body)
        out[int(ea, 16)] = (status, body.strip(), int(size))
    return out


def build(work, t):
    funcs = json.loads((DEC / t / "functions.json").read_text(encoding="utf-8"))
    g = ghidra(work, t)
    funcs += [dict(ea=a, name=f"sub_{int(a, 16):X}", size=g[int(a, 16)][2], callers=[], strings=[], asm_file="") for a in EXTRA.get(t, ())]
    recs, index = [], {}
    for f in sorted(funcs, key=lambda f: int(f["ea"], 16)):
        ea = int(f["ea"], 16); asm = DEC / t / f["asm_file"]
        if t in HEX and f["asm_file"]:
            p = DEC / t / "pseudocode" / (asm.stem + ".c")
            body, how = p.read_text(encoding="utf-8", errors="replace"), "hexrays"
            body = re.sub(r"\A(//[^\n]*\n)+", "", body)
            if FLAW.search(body) and g.get(ea, ("",))[0] == "ok": body, how = g[ea][1], "ghidra"
        elif t in C55:
            body, good, n = lift_file(asm); how = "lifted" if good == n else f"lifted-partial({good}/{n})"
        else:
            status, body, _ = g.get(ea, ("missing", "", 0)); how = "ghidra" if status == "ok" else status
        if (t, ea) in FIXUPS:
            body, k = re.subn(*FIXUPS[t, ea], body); assert k == 1, (t, hex(ea))
        if f"0x{ea:08X}" in PIPELINED.get(t, ()):
            p = FIXDIR / t / f"{ea:08X}.c"
            body += ("\n/* === Checked by hand against the assembly. Where it differs, this part is right and the C above is wrong === */\n" + p.read_text(encoding="utf-8")
                     if p.exists() else "\n/* PIPELINE-UNRESOLVED: delayed register writes make parts of this C wrong */")
        callers = sorted({c.get("func") or c.get("name") or c.get("from_func") or "?" for c in f["callers"]}) if f["callers"] and isinstance(f["callers"][0], dict) else sorted(set(map(str, f["callers"])))
        strs = [(s.get("text") or s.get("value") or s.get("string") or str(s)) if isinstance(s, dict) else str(s) for s in f["strings"]]
        head = f"/* @@ {f['ea']} {f['name']} | {f['size']}B | {how} | callers({len(callers)}): {', '.join(callers[:5])}"
        if strs: head += " | strings: " + "; ".join(x[:40] for x in strs[:8]).replace("*/", "* /")
        body = re.sub(r"\n\s*\n+", "\n", re.sub(r"(?m)^ +", lambda m: " " * (len(m[0]) // 2), body.strip())) if t not in C55 else body.strip()
        recs.append((ea, head + " */\n" + body + "\n\n"))
        index[f["ea"]] = how
    d = OUT / t; d.mkdir(parents=True, exist_ok=True)
    for old in d.glob("*.c"): old.unlink()
    cur, size = [], 0
    def flush():
        if cur: (d / f"{cur[0][0]:08X}-{cur[-1][0]:08X}.c").write_text("".join(x[1] for x in cur), encoding="utf-8", newline="\n")
    for r in recs:
        if cur and size + len(r[1]) > CHUNK: flush(); cur, size = [], 0
        cur.append(r); size += len(r[1])
    flush()
    (d / "index.json").write_text(json.dumps(index, indent=0), encoding="utf-8")
    assert all(len(r[1].split("*/\n", 1)[1].strip()) > 10 for r in recs if not re.search(r"\| (missing|nofunc|fail) \|", r[1][:300])), "empty function body"
    how = {}
    for h in index.values(): how[h.split("(")[0]] = how.get(h.split("(")[0], 0) + 1
    print(f"{t}: {len(recs)} functions, {sum(len(r[1]) for r in recs)//1000} KB, {len(list(d.glob('*.c')))} files, {how}")


if __name__ == "__main__":
    for t in sys.argv[2:] or HEX + GHI + C55: build(Path(sys.argv[1]), t)
