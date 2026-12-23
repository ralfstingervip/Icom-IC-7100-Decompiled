"""Measure how much of the IC-7100 firmware is disassembled, decompiled to C, and documented.

  py -3.14 measure_decompiled.py             print the report
  py -3.14 measure_decompiled.py --write     also save 'Rev Eng/PROGRESS.md'
  py -3.14 measure_decompiled.py --missing main_cpu   list that target's undocumented functions

Decompiled = C exists in 'Rev Eng/pseudocode' and has no decoder failure in it. For the RX code the function must also not be typed void
while callers use its result (check_lost_results.py).
Documented = a '- **`0xADDR`** `name` - text [high|med|low]' line in 'Rev Eng/<target>/*.md' that is on a real
function start, says something (>= 25 chars) and is not text pasted onto more than 5 functions.
Percentages by bytes count code bytes, so big functions weigh more than one-line stubs."""
import collections, json, re, sys
from pathlib import Path
from check_lost_results import RX, lost_results

ROOT = Path(__file__).resolve().parents[1]
DEC, REV = ROOT / "decompiled", ROOT / "Rev Eng"
TARGETS = ["main_cpu", "main_loader", "controller_cpu", "controller_loader", "sub_cpu", "sub_loader", "dv_dsp", "dv_dsp_boot", "if_dsp"]
ENTRY = re.compile(r"^- \*\*`(0x[0-9A-Fa-f]{1,8})`\*\* `([^`]+)` (?:\(`[^`]+`\) )?[-\u2013\u2014]+ (.+?) \[(high|med|low)\]\s*$")
DEFECT = re.compile(r"halt_baddata|Bad instruction|Truncating control flow|Could not recover jumptable|JUMPOUT\(|decompilation failure|asm\(\"|PIPELINE-UNRESOLVED")
MAX_REPEAT = 5
# How the C was made. The C55x text is a line-by-line translation of the assembly, not a real decompilation.
METHOD = dict.fromkeys(TARGETS, "Ghidra") | dict.fromkeys(["controller_cpu", "controller_loader"], "Hex-Rays, some Ghidra") | \
    dict.fromkeys(["dv_dsp", "dv_dsp_boot"], "translated line by line")
# IDA lists these as functions, but they are data or padding. They stay in the counts and their entries say so.
NOT_CODE = {"controller_cpu": "08039EAC 0803A128 080401B8 08057F5C 08057F60 08057F64 08059958 0805CB88 0805CB8C 0805CB90", "main_cpu": "FFF6FFF6"}


def parse_docs(texts, funcs):
    """-> ({ea: (name, text, confidence)}, [problems]) for one target's markdown texts."""
    found, bad = {}, []
    for fname, text in texts:
        for n, line in enumerate(text.splitlines(), 1):
            if not line.startswith("- **`0x"): continue
            m = ENTRY.match(line)
            if not m: bad.append(f"{fname}:{n} malformed entry: {line[:70]}"); continue
            ea = int(m[1], 16)
            if ea not in funcs: bad.append(f"{fname}:{n} {m[1]} is not a function start")
            elif len(m[3]) < 25: bad.append(f"{fname}:{n} {m[1]} description too short")
            elif ea in found: bad.append(f"{fname}:{n} {m[1]} documented twice")
            else: found[ea] = (m[2], m[3], m[4])
    # Compare descriptions with addresses/numbers removed, so templated filler is caught too.
    norm = lambda t: re.sub(r"0x[0-9A-Fa-f]+|\d+|`[^`]*`", "#", t)
    rep = collections.Counter(norm(v[1]) for v in found.values())
    for ea in [e for e, v in found.items() if rep[norm(v[1])] > MAX_REPEAT]:
        del found[ea]
    for t, c in rep.items():
        if c > MAX_REPEAT: bad.append(f"same text on {c} functions, not counted: {t[:70]}")
    return found, bad


def measure(t):
    funcs = {int(f["ea"], 16): f for f in json.loads((DEC / t / "functions.json").read_text(encoding="utf-8"))}
    summ = json.loads((DEC / t / "summary.json").read_text(encoding="utf-8"))
    clean, flawed = set(), set()
    # Routines IDA missed count too, with or without C. Size 0: their bytes are already counted in the host function.
    funcs |= {int(a, 16): dict(name=f"sub_{int(a, 16):X}", size=0) for a in json.loads((REV / "extra_functions.json").read_text()).get(t, ())}
    for p in (REV / "pseudocode" / t).glob("*.c"):
        for rec in re.split(r"(?m)^/\* @@ ", p.read_text(encoding="utf-8"))[1:]:
            ea = int(rec.split()[0], 16)
            if "| missing |" in rec[:300] or "| nofunc |" in rec[:300] or "| fail |" in rec[:300]: continue
            (flawed if DEFECT.search(rec) else clean).add(ea)
    if t in RX: bad_c = clean & set(lost_results(t)); clean -= bad_c; flawed |= bad_c
    texts = [(p.name, p.read_text(encoding="utf-8", errors="replace")) for p in sorted((REV / t).glob("*.md"))]
    docs, bad = parse_docs(texts, funcs)
    bad = [f"{n}: not UTF-8" for n, x in texts if "\ufffd" in x] + bad
    size = lambda s: sum(funcs[e]["size"] for e in s if e in funcs)
    return dict(t=t, funcs=funcs, n=len(funcs), bytes=size(funcs), code=summ["code_bytes"], clean=clean, flawed=flawed, docs=docs, bad=bad,
                cb=size(clean), fb=size(flawed), db=size(docs), conf=collections.Counter(v[2] for v in docs.values()),
                named=sum(not re.match(r"(sub|nullsub|loc|unk)_", v[0]) for v in docs.values()))


def report(rows):
    pct = lambda a, b: f"{100 * a / b:.1f}%" if b else "-"
    out = ["| Target | C made by | Functions | Code bytes | Clean C | Flawed C | Clean C (bytes) | Documented | Documented (bytes) | Named | high / med / low |",
           "|---|---|---:|---:|---:|---:|---:|---:|---:|---:|---|"]
    tot = collections.Counter(); conf = collections.Counter()
    for r in rows:
        out.append(f"| {r['t']} | {METHOD[r['t']]} | {r['n']:,} | {r['bytes']:,} | {pct(len(r['clean']), r['n'])} | {len(r['flawed'])} | {pct(r['cb'], r['bytes'])} | "
                   f"{pct(len(r['docs']), r['n'])} | {pct(r['db'], r['bytes'])} | {pct(r['named'], r['n'])} | {r['conf']['high']} / {r['conf']['med']} / {r['conf']['low']} |")
        tot.update(n=r["n"], b=r["bytes"], c=len(r["clean"]), f=len(r["flawed"]), cb=r["cb"], d=len(r["docs"]), db=r["db"], nm=r["named"]); conf += r["conf"]
    out.append(f"| **TOTAL** | | **{tot['n']:,}** | **{tot['b']:,}** | **{pct(tot['c'], tot['n'])}** | **{tot['f']}** | **{pct(tot['cb'], tot['b'])}** | "
               f"**{pct(tot['d'], tot['n'])}** | **{pct(tot['db'], tot['b'])}** | **{pct(tot['nm'], tot['n'])}** | {conf['high']} / {conf['med']} / {conf['low']} |")
    return "\n".join(out)


def selftest():
    funcs = {i: {} for i in range(1, 20)}
    good = "- **`0x1`** `uart_send` (`sub_1`) \u2014 Sends one byte and waits for the TX flag. [high]"
    d, b = parse_docs([("a.md", good + "\n- **`0x99`** `x` \u2014 Not a real function address here. [low]\n- **`0x2`** `y` \u2014 Short. [low]\n- **`0x3`** broken")], funcs)
    assert list(d) == [1] and d[1][0] == "uart_send" and len(b) == 3, (d, b)
    pasted = "\n".join(f"- **`0x{i:x}`** `f{i}` \u2014 Helper number {i} of this subsystem module. [low]" for i in range(1, 9))
    assert parse_docs([("a.md", pasted)], funcs)[0] == {}, "pasted filler must not count"


if __name__ == "__main__":
    sys.stdout.reconfigure(encoding="utf-8", errors="replace")
    selftest()
    a = sys.argv[1:]
    if a[:1] == ["--missing"]:
        r = measure(a[1])
        for e in sorted(set(r["funcs"]) - set(r["docs"])): print(f"0x{e:08X} {r['funcs'][e]['name']} {r['funcs'][e]['size']}B")
        sys.exit()
    rows = [measure(t) for t in TARGETS]
    text = report(rows); print(text)
    probs = [f"{r['t']}/{b}" for r in rows for b in r["bad"]]
    print(f"\n{len(probs)} documentation problems" + "".join("\n  " + p for p in probs[:40]))
    if "--write" in a:
        (REV / "PROGRESS.md").write_text("# Decompilation progress\n\nGenerated by `scripts/measure_decompiled.py --write`.\n\n" + text +
            "\n\n" + re.search(r"Decompiled = .*", __doc__, re.S)[0] + "\n\nCounted as functions by IDA although they are data or padding:\n" +
            "".join(f"- {t}: {a}\n" for t, a in NOT_CODE.items()), encoding="utf-8", newline="\n")
