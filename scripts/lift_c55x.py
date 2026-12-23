"""Translate IDA TMS320C55x listings into C-style pseudocode (no Ghidra/Hex-Rays backend exists for C55x).

Statement-level lifting: one instruction -> one C statement, gotos kept, registers are variables.
Anything not understood is emitted as asm("...") and counted, never guessed.
Conventions in the output:
  *(AR3 + 0x2E2)  data-memory word access; AR/XAR pointers count 16-bit words
  byte_/word_/unk_XXXX names are IDA byte addresses (word address * 2)
  HI(x)/LO(x)     bits 31..16 / 15..0 of an accumulator
  SP[n]           stack slot n (direct addressing; the compiler runs with CPL=1)
Corrections applied to IDA's operand text (found while documenting, checked against the opcodes):
  - xcc/xccpart with opcode 96 guards the NEXT instruction, 9E and 9F guard the PREVIOUS one (parallel pair);
  - a direct operand IDA prints as a register or low-memory symbol (IER0, @dword_B4+2) is a stack slot;
  - with ARMS=1 the single-operand modes *(ARn+T1), *(ARn-T1), *ARn(T1), *+ARn, *-ARn, *(ARn+T0B), *(ARn-T0B)
    are the short offsets ARn+1 .. ARn+7 (true post-modify only in dual-operand instructions);
  - IDA hides the second half of many double instructions (opcodes 82, 83, 87 and the interleaved pairs 88-8F).
    hidden_half() decodes it from the bytes (TI SPRU374G table 6-1); such a line is marked /* hidden in IDA */.
    A hidden pointer step (AADD/AMOV/ASUB) stands BEFORE its partner: it runs in the address phase, so a store
    of that register in the same pair already sees the new value (unless the partner addresses memory
    through that register: the address is still the old one, and the step is written second).
"""
import re, sys
from pathlib import Path

LINE = re.compile(r"^  ([0-9A-F]{8})  ([0-9A-F]+)\s+(\S.*)$")
MUL = {"mpy": "", "mpym": "", "mpyk": "", "mpymk": "", "mpyr": "r", "mpymr": "r", "mpymu": "u",
       "mac": "", "macm": "", "mack": "", "macr": "r", "macmr": "r", "mas": "", "masm": ""}


MMR = {n: 2 * i for i, n in enumerate(
    "IER0 IFR0 ST0_55 ST1_55 ST3_55 _5 _6 _7 AC0L AC0H AC0G AC1L AC1H AC1G _E TRN0 AR0 AR1 AR2 AR3 AR4 AR5 AR6 AR7 _18 BK03 BRC0 "
    "RSA0L REA0L _1D _1E _1F T0 T1 T2 T3 AC2L AC2H AC2G CDP AC3L AC3H AC3G _2B _2C _2D _2E _2F BK47 BKC BSA01 BSA23 BSA45 BSA67 BSAC "
    "_37 TRN1 BRC1 BRS1 CSR RSA0H RSA0L REA0H REA0L RSA1H RSA1L REA1H REA1L RPTC IER1 IFR1 DBIER0 DBIER1 IVPD IVPH ST2_55 SSP SP SPH CDPH".split())}
MMR["REA0L"], MMR["RSA0L"] = 0x7E, 0x7A
SHORT = [(r"\*\((X?AR\d)\+T1\)", 1), (r"\*\((X?AR\d)-T1\)", 2), (r"\*(X?AR\d)\(T1\)", 3), (r"\*\+(X?AR\d)(?!\()", 4),
         (r"\*-(X?AR\d)", 5), (r"\*\((X?AR\d)\+T0B\)", 6), (r"\*\((X?AR\d)-T0B\)", 7)]


def fix_operands(body, hexs):
    """Undo IDA's misprints of compiler-mode (CPL=1, ARMS=1) operands."""
    if "mmap(" in body or "port(" in body: return body
    def slot(name, off=0):
        n = name.removeprefix("MMR_")
        a = MMR.get(n) if n in MMR else {"g_dv_dsp_ver_1": 0xC0, "g_dv_dsp_ver_2": 0xD4}.get(name)
        if a is None:
            m = re.fullmatch(r"[a-z]+_([0-9A-F]+)", name); a = int(m[1], 16) if m else None
        return None if a is None else f"SP[{hex((a + off) // 2)}]"
    body = re.sub(r"@([A-Za-z]\w*)(?:\+([0-9A-Fa-fx]+)h?)?", lambda m: slot(m[1], int(m[2].removeprefix("0x"), 16) if m[2] else 0) or m[0], body)
    body = re.sub(r"@(\d\w*)", lambda m: f"SP[{num(m[1])}]", body)
    for n in set(re.findall(r"(?<![\w@#*])([A-Z][A-Z0-9_]+)(?![\w(])", body)) & set(MMR):
        if n not in REGS and int(hexs[2:4], 16) == MMR[n]: body = re.sub(rf"(?<![\w@#*]){n}(?!\w)", f"SP[{hex(MMR[n] // 2)}]", body)
    body = body.replace("(#IER0)", "(#0)")
    if len(re.findall(r"\*[-+]?\(?(?:X?AR\d|CDP)", body)) == 1:
        for pat, k in SHORT: body = re.sub(pat, lambda m: f"*{m[1]}(#{k})", body)
    return body


TAX = [f"AC{i}" for i in range(4)] + [f"T{i}" for i in range(4)] + [f"AR{i}" for i in range(8)]
XYMOD = ["*{0}", "*{0}+", "*{0}-", "*({0}+T0)", "*({0}+T1)", "*({0}-T0)", "*({0}-T1)", "*{0}(T0)"]


def xy(b):
    """Xmem and Ymem operands: XXXMMMYY YMMM...."""
    return (XYMOD[b[1] >> 2 & 7].format(f"AR{b[1] >> 5}"),
            XYMOD[b[2] >> 4 & 7].format(f"AR{(b[1] & 3) << 1 | b[2] >> 7}"))


def hidden_half(b):
    """Bytes of one IDA line -> (runs first?, instruction IDA left out) or None. SPRU374G table 6-1."""
    if b[0] in (0x82, 0x83) and len(b) == 4:
        tt, r, u = b[2] >> 2 & 3, "r" if b[3] & 1 else "", b[3] >> 6 & 1
        if tt > 1 or (b[0] == 0x83 and tt): return False, "unknown_dual_mac"
        y = f"uns({xy(b)[1]})" if u else xy(b)[1]
        return True, f"{'mac' if b[0] == 0x83 else 'mpy'}{r} {y}, *CDP, AC{b[3] >> 2 & 3}"   # CDP is shared and steps once, in the other half
    if b[0] == 0x87 and len(b) == 4:                    # every form stores HI(ACx << T2); ADD/SUB store their result
        k = b[3] >> 5; src = b[2] & 3 if k in (4, 5) else b[2] >> 2 & 3
        return True, f"mov hi(AC{src} << T2), {xy(b)[1]}"
    if 0x88 <= b[0] <= 0x8F and len(b) >= 4:
        n = {0xD: 3, 0xE: 3, 0xF: 4}.get(b[0] & 15, 2)   # length of the first instruction
        if b[3] >> 4 == 1 and len(b) == n + 3:           # partner 14 kk FDDDoooo
            k, d, o = b[-1], TAX[b[2] >> 4], b[3] & 15
            mn = {0: "aadd", 1: "amov", 2: "asub"}.get(o & 3)
            if mn is None: return True, "unknown_mar"
            return True, f"{mn} #0{k:X}h, {d}" if o & 4 else f"{mn} {TAX[k >> 4]}, {d}"
        if len(b) == n + 2 and b[3] >> 4 == 0xA:         # partner 1010FDDD Ymem
            return False, f"mov {xy(b)[1]}, {TAX[b[3] & 15]}"
        if len(b) == 6 and b[3] == 0xEB and b[5] & 0xCE == 8: return False, f"mov AC{b[5] >> 4 & 3}, dbl({xy(b)[1]})"
        return False, "unknown_pair"
    return None


def xy_pair(b):
    """Interleaved pair whose two halves both address memory (Xmem/Ymem modes, no short offsets)?"""
    return 0x88 <= b[0] <= 0x8F and len(b) >= 4 and b[3] >> 4 != 1


REGS = {f"{r}{i}" for r in ("AR", "T") for i in range(8)} | {"SP", "SSP", "CDP"}


def num(s):
    s = re.sub(r"\b([0-9][0-9A-Fa-f]*)h\b", lambda m: hex(int(m[1], 16)), s)
    return re.sub(r"#(-?)", r"\1", s)


def split(s):
    out, depth, cur = [], 0, ""
    for ch in s:
        depth += (ch in "([") - (ch in ")]")
        if ch == "," and depth == 0:
            out.append(cur.strip()); cur = ""
        else:
            cur += ch
    return out + [cur.strip()] if cur.strip() else out


def op(s):
    """Operand -> C expression."""
    s = s.strip()
    m = re.fullmatch(r"\*\((#?-?\w+)\)", s)            # *(#word_944E): absolute
    if m: return num(m[1]) if m[1].startswith("#") and "_" in m[1] else f"*({num(m[1])})"
    m = re.fullmatch(r"\*(\+?)(\w+)\((?:short\()?(#?-?\w+)\)?\)", s)   # *AR3(#2E2h), *AR7(short(#3))
    if m: return f"*({m[2]} + {num(m[3])})" if not m[1] else f"*({m[2]} += {num(m[3])})"
    m = re.fullmatch(r"\*\((\w+)([+-])(\w+)\)", s)      # *(AR1-T1): post-modify
    if m: return f"*POSTADD({m[1]}, {'-' if m[2] == '-' else ''}{m[3]})"
    m = re.fullmatch(r"\*([+-])(\w+)", s)
    if m: return f"*{m[1]*2}{m[2]}"
    m = re.fullmatch(r"\*(\w+)([+-])", s)
    if m: return f"*{m[1]}{m[2]*2}"
    m = re.fullmatch(r"@([\w+-]+)", s)
    if m: return num(m[1]) if "_" in m[1] else f"DP[{num(m[1])}]"
    m = re.fullmatch(r"(mmap|port)\(@?(.+)\)", s)
    if m: return m[2] if m[1] == "mmap" else f"IOPORT[{num(m[2])}]"
    m = re.fullmatch(r"(hi|lo|HI|LO)\((.+)\)", s)
    if m: return f"{m[1].upper()}({op(m[2])})"
    m = re.fullmatch(r"(low_byte|high_byte|uns|rnd|saturate|dbl|dual|pair)\((.+)\)", s)
    if m: return f"{m[1]}({op(m[2])})"
    m = re.fullmatch(r"(.+?)\s*(<<|>>)\s*(#?-?\w+)", s)
    if m: return f"({op(m[1])} {m[2]} {num(m[3])})"
    return num(s)


def cond(s):
    s = num(s)
    m = re.fullmatch(r"(!?)overflow\((\w+)\)", s)
    if m: return f"{m[1]}OVF({m[2]})"
    return s.replace("&", "&&").replace("|", "||")


def lift(mn, a):
    """(mnemonic, operands) -> C statement, or None if unknown."""
    r, n = [op(x) for x in a], len(a)
    if mn == "mov" and n == 2:
        # an accumulator pair of stores etc. still has exactly two operands
        return f"{r[1]} = {r[0]};"
    if mn == "mov" and n == 3: return f"{r[2]} = PAIR({r[0]}, {r[1]});"
    if mn == "amar":
        if n == 1: return re.sub(r"^\*", "", r[0]).strip("()") + ";"
        src = a[0].strip()
        ptr = re.fullmatch(r"\*\((#\w+)\)", src)
        expr = "&" + num(ptr[1]) if ptr else re.sub(r"^\*", "", op(src))
        return f"{r[1]} = {expr};" if n == 2 else None
    if mn in ("add", "aadd", "sub", "asub", "and", "or", "xor", "addv"):
        o = {"add": "+", "aadd": "+", "addv": "+", "sub": "-", "asub": "-", "and": "&", "or": "|", "xor": "^"}[mn]
        if n == 1: return f"{r[0]} = 0;" if mn == "sub" else None   # IDA prints "sub X, X" with one operand
        if n == 2: return f"{r[1]} {o}= {r[0]};" if mn != "addv" else f"{r[1]} += abs({r[0]});"
        if n == 3 and o == "-" and a[0][0] == a[1][0] == "*": return f"{r[2]} = ({r[0]} - {r[1]}) << 16;"  # SUB Xmem, Ymem, ACx
        if n == 3: return f"{r[2]} = {r[1]} {o} {r[0]};"      # C55x: sub src, x, dst => dst = x - src
        return None
    if mn in ("sfts", "sftl"):
        k = num(a[1]); d = r[2] if n == 3 else r[0]
        t = f"(ulong){r[0]}" if mn == "sftl" else r[0]
        if re.fullmatch(r"-(0x)?[0-9a-f]+", k): return f"{d} = {t} >> {k[1:]};"
        return f"{d} = {t} << {k};"
    if mn in MUL:
        f = {"": "%s", "r": "rnd(%s)", "u": "%s /* unsigned */"}[MUL[mn]]
        if mn.startswith("mpy"):
            if n == 2: return f"{r[1]} = " + f % (f"{r[0]} * {r[1]}") + ";"
            if n == 3: return f"{r[2]} = " + f % (f"{r[0]} * {r[1]}") + ";"
        else:
            o = "-" if mn.startswith("mas") else "+"
            if n == 2: return f"{r[1]} = " + f % (f"{r[1]} {o} {r[0]} * {r[1]}") + ";"
            if n == 3: return f"{r[2]} = " + f % (f"{r[2]} {o} {r[0]} * {r[1]}") + ";"
            if n == 4: return f"{r[3]} = " + f % (f"{r[2]} {o} {r[0]} * {r[1]}") + ";"
        return None
    if mn in ("sqrm", "sqr", "sqam"):
        return f"{r[-1]} = {r[-1] + ' + ' if mn == 'sqam' else ''}SQ({r[0]});"
    if mn == "sqdst": return f"SQDST({', '.join(r)});  /* {r[3]} += HI({r[2]})^2; {r[2]} = ({r[0]} - {r[1]}) << 16 */" if n == 4 else None
    if mn in ("cmp", "cmpu"):
        return f"{r[-1]} = ({'(uint)' if mn == 'cmpu' else ''}{num(cmp_ops(a[0]))});" if n == 2 else None
    if mn in ("neg", "not", "abs", "sat", "round", "exp"):
        f = {"neg": "-%s", "not": "~%s", "abs": "abs(%s)", "sat": "SAT(%s)", "round": "rnd(%s)", "exp": "EXP(%s)"}[mn]
        return f"{r[-1]} = {f % r[0]};"
    if mn == "mant": return f"{r[-1]} = MANT({r[0]});"
    if mn in ("max", "min"): return f"{r[-1]} = {mn}({r[0]}, {r[-1]});"
    if mn == "bfxtr" and n == 3: return f"{r[2]} = BFXTR({r[0]}, {r[1]});"
    if mn == "subc" and n == 2: return f"{r[1]} = SUBC({r[1]}, {r[0]});  /* divide step */"
    if mn == "bcnt": return f"{r[3]} = POPCOUNT({r[0]} & {r[1]}); {r[2]} = {r[3]} & 1;" if n == 4 else None
    if mn in ("btst", "band"):
        if n != 3: return None
        return f"{r[2]} = ({r[1]} >> {r[0]}) & 1;" if mn == "btst" else f"{r[2]} = ({r[0]} & {r[1]}) != 0;"
    if mn in ("bset", "bclr", "bnot"):
        if n == 1: return f"{r[0]} = {int(mn == 'bset')};" if mn != "bnot" else None
        return {"bset": f"{r[1]} |= 1 << {r[0]};", "bclr": f"{r[1]} &= ~(1 << {r[0]});", "bnot": f"{r[1]} ^= 1 << {r[0]};"}[mn]
    if mn in ("psh", "pshboth"): return " ".join(f"PUSH({x});" for x in r)
    if mn in ("pop", "popboth"): return " ".join(f"{x} = POP();" for x in r)
    if mn in ("call", "b"):
        t = f"(*{r[0]})" if re.fullmatch(r"X?A[CR]\d", r[0]) else r[0]
        return f"{t}();" if mn == "call" else f"goto {t};"
    if mn == "bcc": return f"if ({cond(a[1])}) goto {r[0]};"
    if mn == "bccu": return f"if ((uint){cond(a[1])}) goto {r[0]};"
    if mn == "ret": return "return;"
    if mn == "reti": return "return;  /* from interrupt */"
    if mn == "retcc": return f"if ({cond(a[0])}) return;"
    if mn in ("xcc", "xccpart"): return f"if ({cond(a[0])})  /* next instruction{'; address phase always runs' if mn == 'xccpart' else ''} */"
    if mn == "rpt": return f"REPEAT({r[0]} + 1)  /* next instruction */"
    if mn == "rptcc": return f"REPEAT_WHILE({r[0]} + 1, {cond(a[1])})  /* next instruction */"
    if mn in ("rptb", "rptblocal"): return f"BLOCK_REPEAT(BRC + 1, {r[0]})  /* loop through {r[0]} */"
    if mn in ("nop", "nop_16"): return ""
    if mn == "idle": return "IDLE();"
    return None


def cmp_ops(s):
    m = re.fullmatch(r"(.+?)\s*(==|!=|>=|<=|<|>)\s*(.+)", s)
    return f"{op(m[1])} {m[2]} {op(m[3])}" if m else s


def lift_file(path):
    """-> (C text, lifted instruction count, total instruction count)"""
    out, good, total, name = [], 0, 0, path.stem[9:]
    lines = path.read_text(encoding="utf-8", errors="replace").splitlines()
    for i, l in enumerate(lines):
        lab = re.match(r"^([A-Za-z_]\w*):$", l)
        if lab:
            if lab[1] != name: out.append(f"{lab[1]}:")
            continue
        m = LINE.match(l)
        if not m: continue
        text = re.split(r"\s*;", m[3])[0].strip()
        total += 1
        par = text.startswith("||")
        body = text.lstrip("| ").strip()
        b = bytes.fromhex(m[2])
        shown = 0x88 <= b[0] <= 0x8F and i + 1 < len(lines) and (x := LINE.match(lines[i + 1])) and x[3].startswith("||")
        hid = None if par or shown else hidden_half(b)
        if not par and not xy_pair(b): body = fix_operands(body, m[2])
        elif par and i and (x := LINE.match(lines[i - 1])) and xy_pair(bytes.fromhex(x[2] + m[2])): pass
        elif par: body = fix_operands(body, m[2])
        mn, _, rest = body.partition(" ")
        if mn in ("xcc", "xccpart") and m[2][:2] in ("9E", "9F") and out and not out[-1].endswith(":"):
            prev = re.sub(r"^\s*(\|\| )?", "", out[-1]); good += 1
            if prev.count(";") > 1: prev = "{ " + prev + " }"
            out[-1] = f"    if ({cond(rest.strip())}) {prev}"
            continue
        if mn == "mant" and m[2][:2] in ("10", "11") and m[2][3] == "9":   # MANT ACx, ACy :: NEXP ACx, Tx
            a = split(rest); out.append(f"    T{(int(m[2][4:6], 16) >> 4) & 3} = -EXP({a[0]});")
        try: c = lift(mn, split(rest))
        except (IndexError, KeyError): c = None
        if c == "" and out: out.append("")  # keep nop visible to the pairing rule above
        if c is None: c = f'asm("{re.sub(chr(32) + "+", " ", body)}");'
        else: good += 1
        if hid:
            total += 1
            hmn, _, hrest = hid[1].partition(" ")
            h = lift(hmn, split(hrest))
            first = hid[0] and not re.search(rf"\*[-+(]*{re.escape(hrest.split()[-1])}\b", body)   # memory address uses the old pointer
            good += h is not None
            h = (h or f'asm("{hid[1]}");') + "  /* hidden in IDA */"
            out += [f"    {h}", f"    || {c}"] if first else [f"    {c}", f"    || {h}"]
        elif c: out.append(("    || " if par else "    ") + c)
    out = [x for x in out if x]
    return f"void {name}(void)\n{{\n" + "\n".join(out) + "\n}\n", good, total


def demo():
    for asm, want in [("mov *(#word_944E), T0", "T0 = word_944E;"), ("sub #1, T2, AR1", "AR1 = T2 - 1;"),
                      ("sfts AC1, #-8", "AC1 = AC1 >> 8;"), ("mov AC1, *AR3(#2E2h)", "*(AR3 + 0x2e2) = AC1;"),
                      ("macm *AR1+, *AR4+, AC0", "AC0 = AC0 + *AR1++ * *AR4++;"), ("bcc loc_1, T2 <= #0", "if (T2 <= 0) goto loc_1;"),
                      ("cmpu T2 < AR1, TC1", "TC1 = ((uint)T2 < AR1);"), ("amar *(#word_A448), XAR3", "XAR3 = &word_A448;"),
                      ("mov T0, @dword_B4+2", "dword_B4+2 = T0;"), ("frob AC0", None)]:
        mn, _, rest = asm.partition(" ")
        got = lift(mn, split(rest))
        assert got == want, (asm, got, want)
    for h, asm, want in [("C600", "mov T2, IER0", "mov T2, SP[0x0]"), ("524E", "mov T0, BRC0", "mov T0, BRC0"),
                         ("A953", "mov *(AR2+T1), AR1", "mov *AR2(#1), AR1"), ("A977", "mov *AR3(T1), AR1", "mov *AR3(#3), AR1"),
                         ("8339E105", "macr *(AR1-T1), *CDP+, AC0", "macr *(AR1-T1), *CDP+, AC0"),
                         ("EB00D5", "mov XAR5, dbl(IER0)", "mov XAR5, dbl(SP[0x0])"), ("A5B6", "mov T0, @dword_B4+2", "mov T0, SP[0x5b]")]:
        assert fix_operands(asm, h) == want, (asm, fix_operands(asm, h), want)


    for h, want in [("8E00BB14B549", (True, "aadd #049h, AR3")), ("8A6105AC", (False, "mov *AR2, AR4")), ("8AE289A6", (False, "mov *AR5, T2")),
                    ("82259104", (True, "mpy *AR3+, *CDP, AC1")), ("8339E105", (True, "macr *(AR3-T1), *CDP, AC1")),
                    ("8744ED0C", (True, "mov hi(AC3 << T2), *(AR1-T1)")), ("8E009EEB1018", (False, "mov AC1, dbl(*AR1+)")),
                    ("8E41AD1828F0", (True, "aadd AR7, AR2")), ("A5B6", None)]:
        assert hidden_half(bytes.fromhex(h)) == want, (h, hidden_half(bytes.fromhex(h)), want)


if __name__ == "__main__":
    demo()
    d = Path(sys.argv[1]); g = t = 0; bad = {}
    for p in sorted((d / "functions").glob("*.asm")):
        c, a, b = lift_file(p); g += a; t += b
        for m in re.findall(r'asm\("(\S+)[^"]*"\)', c): bad[m] = bad.get(m, 0) + 1
    print(f"{d.name}: {g}/{t} instructions lifted; asm() fallback: {bad}")
