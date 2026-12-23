"""List IF DSP functions whose C cannot be trusted: a register is read (or its old value kept in use) while a
delayed write to it is still in flight, or the loop is an SPLOOP. Ghidra models every write as immediate."""
import re,sys,json
from pathlib import Path
R=Path(sys.argv[1])
LAT=[(r'LD(DW|NDW|W|NW|H|HU|B|BU)$',4),(r'(MPYSP|ADDSP|SUBSP|INTSP|INTSPU|SPINT|SPTRUNC|DPSP|DPINT|DPTRUNC)$',3),(r'(ADDDP|SUBDP)$',6),(r'MPYDP$',9),(r'(MPYSPDP|MPYSP2DP)$',6),(r'(INTDP|INTDPU)$',4),
     (r'MPY(32\w*|I|ID|HI|LI|HIR|LIR|HIX|\w*4|IHR|ILR)$',3),(r'(MPY\w*|SMPY\w*|DOTP\w+|AVG\w*|SSHVL|SSHVR|SHFL|DEAL|BITC4|ROTL|XPND\w)$',1),(r'(SPDP|RCPDP|RSQRDP|ABSDP|CMP\w+DP)$',1)]
lat=lambda m: next((n for p,n in LAT if re.match(p,m)),0)
TX=next((R/'extracted/if_dsp_sections').glob('*sec00*')).read_bytes()
# header word (top bits 1110) at the end of a fetch packet, bit 20: the chip waits 4 cycles after every load of the packet
prot={(0x11800000+i)>>5 for i in range(0,len(TX)-31,32) if (h:=int.from_bytes(TX[i+28:i+32],'little'))>>28==14 and h>>20&1}
def regs(t):
    o=set()
    for a,b in re.findall(r'\b([AB]\d+)(?::([AB]\d+))?\b',t): o|={a}|({b} if b else set())
    return o
def load(p):
    P=[]; T=p.read_text(encoding='utf8',errors='replace')
    for l in p.read_text(encoding='utf8',errors='replace').splitlines():
        x=re.match(r"\s*([0-9A-F]{8})\s+[0-9A-F]{4,8}\s+(.*?)\s*(;.*)?$",l)
        if not x: continue
        t=' '.join(x[2].split())
        if not t or t.startswith('.fp'): continue
        par=t.startswith('||'); t=t.lstrip('| ').strip(); c=''
        m=re.match(r'\[(!?[AB]\d+)\]\s*(.*)',t)
        if m: c,t=m[1].lstrip('!'),m[2]
        w=t.split(' ',1); op=re.sub(r'^\.\w+','',w[0]); arg=re.sub(r'^\.\w+\s*','',w[1]) if len(w)>1 else ''
        if op.startswith('LD') and int(x[1],16)>>5 in prot: op='P'+op
        I=(int(x[1],16),op,arg,c)
        if par and P: P[-1].append(I)
        else: P.append([I])
    return P
def cyc(pk):
    n=1
    for _,op,a,_ in pk:
        if op.startswith('PLD'): n=max(n,5)
        if op=='NOP': n=max(n,int(a) if a.isdigit() else 1)
        if op in('BNOP','ADDKPC'):
            q=a.rsplit(',',1)[-1].strip(); n=max(n,1+(int(q) if q.isdigit() and ',' in a else 0))
    return n
def scan(p):
    P=load(p); at={pk[0][0]:i for i,pk in enumerate(P)}; suc=[[i+1] if i+1<len(P) else [] for i in range(len(P))]; H=[]
    for i,pk in enumerate(P):
        for _,op,a,_ in pk:
            if op in('B','BNOP','BDEC','BPOS') and (m:=re.search(r'loc_([0-9A-F]{8})',a)):
                j,left=i,5-(cyc(pk)-1)
                while left>0 and j+1<len(P): j+=1; left-=cyc(P[j])
                k=at.get(int(m[1],16))
                if k is not None: suc[j].append(k)
    if any(op.startswith('SPLOOP') for pk in P for _,op,_,_ in pk): H.append('SPLOOP')
    for i,pk in enumerate(P):
        for ea,op,a,c in pk:
            n=lat(op)
            if not n or ',' not in a: continue
            d=regs(a.rsplit(',',1)[1]); st=[(s,n) for s in suc[i]] if cyc(pk)<=n else []; seen=set()
            st=[(s,n-(cyc(pk)-1)) for s,_ in st]
            while st:
                j,l=st.pop()
                if l<=0 or (j,l) in seen: continue
                seen.add((j,l))
                for e2,o2,a2,c2 in P[j]:
                    if o2=='NOP': continue
                    src=a2 if o2.startswith('ST') or ',' not in a2 else a2.rsplit(',',1)[0]
                    if (regs(src)|{c2})&d: H.append((f'{ea:X} {op} {a}',f'{e2:X} {o2} {a2}'))
                st+=[(s,l-cyc(P[j])) for s in suc[j]]
    return H
if __name__=='__main__':
    size={int(f['ea'],16):f['size'] for f in json.loads((R/'decompiled/if_dsp/functions.json').read_text(encoding='utf8'))}
    T=0;n=0;res={}
    for p in sorted((R/'decompiled/if_dsp/functions').glob('*.asm')):
        h=scan(p); ea=int(re.search(r'([0-9A-F]{8})',p.stem)[1],16) if re.search(r'([0-9A-F]{8})',p.stem) else None
        n+=1
        if h: res[p.stem]=(len(h),'SPLOOP' in h,h[1:2] if h[0]=='SPLOOP' else h[:1],size.get(ea,0))
    print(n,'files;',len(res),'affected; bytes',sum(v[3] for v in res.values()),'of',sum(size.values()),'; with SPLOOP',sum(v[1] for v in res.values()))
    for k,v in sorted(res.items(),key=lambda x:-x[1][0]): print(k,*v)
