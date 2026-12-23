"""RX code only: functions whose C is typed void although a caller goes on to read the result register R1.
Independent of Ghidra: follows IDA's assembly from every call until R1 is read or overwritten.
Usage: py -3.14 check_lost_results.py [target]      (measure_decompiled.py counts the functions found as flawed)"""
import collections, re, sys
from pathlib import Path
ROOT = Path(__file__).resolve().parents[1]
RX = ("main_cpu", "main_loader")
LINE = re.compile(r"^  ([0-9A-F]{8})  [0-9A-F]+\s+(\S+)\s*([^;]*)")
R1 = re.compile(r"(?<!\w)r1(?![\w-])")
THREE = {"add", "sub", "and", "or", "mul", "shll", "shlr", "shar"}      # with three operands the last one is only written
WRITES = {"mov", "movu", "stz", "revl", "revw"}; TWO = {"neg", "not", "abs"}      # two operands: source, destination


def reads_r1(ins, labels, i, seen):
    """Address of the first instruction that reads R1 from ins[i] on, or None if it is overwritten or control leaves."""
    while i < len(ins):
        if i in seen: return None
        seen.add(i); at, mn, ops = ins[i]; i += 1
        b = mn.split(".")[0]
        if mn == "label" or b in ("nop", "popm"): continue
        if b in ("bsr", "jsr", "rts", "rtsd", "rte", "jmp", "brk", "int"): return None
        o = [x.strip() for x in re.split(r",(?![^\[]*\])", ops)]; dst = o[-1]
        if b == "pushm":
            m = re.match(r"r(\d+)-r(\d+)", ops)
            if m and int(m[1]) <= 1 <= int(m[2]): return at
            continue
        if b == "pop" and dst == "r1": return None
        if b in WRITES or re.match(r"sc(?!mpu)[a-z]+$", b) or (b in THREE and len(o) == 3) or (b in TWO and len(o) == 2):
            if any(R1.search(x) for x in o[:-1]) or ("[" in dst and R1.search(dst)): return at
            if dst == "r1": return None
        elif R1.search(ops): return at
        if b == "bra":
            if ops not in labels: return None
            i = labels[ops]
        elif b[0] == "b" and ops in labels:
            hit = reads_r1(ins, labels, labels[ops], seen)
            if hit: return hit
    return None


def lost_results(t):
    """-> {callee: [(call address, address that reads R1), ...]}"""
    void, out = set(), collections.defaultdict(list)
    for p in (ROOT / "Rev Eng" / "pseudocode" / t).glob("*.c"):
        for rec in re.split(r"(?m)^/\* @@ ", p.read_text(encoding="utf-8"))[1:]:
            if re.sub(r"/\*.*?\*/", "", rec.partition("*/")[2], flags=re.S).lstrip().startswith("void "): void.add(int(rec.split()[0], 16))
    for p in (ROOT / "decompiled" / t / "functions").glob("*.asm"):
        ins = []
        for l in p.read_text(encoding="utf-8", errors="replace").splitlines():
            if m := LINE.match(l): ins.append((int(m[1], 16), m[2], m[3].strip()))
            elif re.match(r"^\w+:$", l): ins.append((None, "label", l[:-1]))
        labels = {x[2]: i for i, x in enumerate(ins) if x[1] == "label"}
        for i, (at, mn, ops) in enumerate(ins):
            m = mn.startswith(("bsr", "jsr")) and re.search(r"_([0-9A-F]{8})$", ops)
            if m and int(m[1], 16) in void and (r := reads_r1(ins, labels, i + 1, set())): out[int(m[1], 16)].append((at, r))
    return out


if __name__ == "__main__":
    I = [(1, "bsr.a", "sub_FFF00000"), (2, "movu.b", "[r2], r3"), (3, "cmp", "#0, r1"), (4, "mov.l", "#1, r1"), (5, "cmp", "#0, r1")]
    assert reads_r1(I, {}, 1, set()) == 3 and reads_r1(I, {}, 3, set()) is None
    for t in sys.argv[1:] or RX:
        d = lost_results(t); print(f"{t}: {len(d)} functions typed void, result used at {sum(map(len, d.values()))} calls")
        for f, v in sorted(d.items()): print(f"  {f:08X}", *(f"{a:08X}->{r:08X}" for a, r in v[:4]))
