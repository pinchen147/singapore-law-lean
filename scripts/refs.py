"""Checks every cross-reference. Prints counts and writes the ones whose target is missing.
Usage: SG_LAW=path/to/singapore-law python3 refs.py out.jsonl"""
import re,sys,json,collections
from law import acts,subs,paras
A=acts(); names={}
def norm(n): return re.sub(r'[^a-z0-9]+',' ',re.sub(r'\b(1[89]\d\d|20\d\d)\b','',n.lower())).strip()
for a in A.values(): names[norm(a.id.replace('-',' '))]=a.id
SUB={a:{k:(subs(t)) for k,t in x.prov.items()} for a,x in A.items()}
ORD='First Second Third Fourth Fifth Sixth Seventh Eighth Ninth Tenth Eleventh Twelfth Thirteenth Fourteenth Fifteenth Sixteenth'.split()
OLD=re.compile(r'repealed|in force (?:immediately )?before|as in force|deleted|previous|former|old|corresponding|as it was',re.I)
C=collections.Counter(); out=[]
def ctx(t,a,b): return re.sub(r'\s+',' ',t[max(0,a-260):b+200])
def add(kind,a,where,target,t,m): out.append(dict(kind=kind,act=a,where=where,target=target,old=bool(OLD.search(t[max(0,m.start()-120):m.end()+120])),context=ctx(t,m.start(),m.end())))
R=re.compile(r'\b(section|sections|Article|Articles) (\d+[A-Z]*)((?:\([0-9A-Za-z]+\))*)')
for a,x in A.items():
    for w,t in list(x.prov.items())+list(x.sched.items()):
        for m in R.finditer(t):
            tail=t[m.end():m.end()+200]
            o=re.match(r'(?:[\s,]|and\b|or\b|to\b|read with\b|sections?\b|\(\w{1,5}\)|\d+[A-Z]*\b){0,40}?of the ([A-Z][A-Za-z’,()\- ]{2,90}?(?:Act|Code|Constitution of the Republic of Singapore|Ordinance))\b',tail)
            if o:
                n=names.get(norm(o.group(1)))
                if not n: C['other act, not in the collection']+=1; continue
                tgt=n; k='other act'
            elif re.match(r'[^.;—]{0,160}?\bof (?:the|that|any|an?|its) ',tail) and not re.match(r'[^.;—]{0,60}?of this (?:Act|Code)',tail): C['unclear, skipped']+=1; continue
            elif w.startswith('schedule'): C['inside a schedule, skipped']+=1; continue
            else: tgt=a; k='same act'
            C[k]+=1; s=m.group(2); lab=re.findall(r'\(([0-9A-Za-z]+)\)',m.group(3)); P=SUB[tgt]
            if s not in P: add(k+': no such section',a,w,f'{tgt} {s}{m.group(3)}',t,m); continue
            body=A[tgt].prov[s]
            if re.search(r'^\W*\[?(?:Deleted|Repealed)',body.split('\n',1)[-1].strip()) and len(body)<400: add(k+': section deleted',a,w,f'{tgt} {s}',t,m)
            if lab and re.match(r'\d',lab[0]):
                C[k+' subsection']+=1
                if lab[0] not in P[s]: add(k+': no such subsection',a,w,f'{tgt} {s}{m.group(3)}',t,m)
                else:
                    st=P[s][lab[0]]
                    if re.match(r'\(\w+\)\s*\[(Deleted|Repealed)',st): add(k+': subsection deleted',a,w,f'{tgt} {s}{m.group(3)}',t,m)
                    if len(lab)>1 and re.match(r'[a-z]',lab[1]):
                        C[k+' paragraph']+=1
                        if f'({lab[1]})' not in st: add(k+': no such paragraph',a,w,f'{tgt} {s}{m.group(3)}',t,m)
                        elif re.search(r'(?:^|\n)\('+lab[1]+r'\)\s*\[(Deleted|Repealed)',st): add(k+': paragraph deleted',a,w,f'{tgt} {s}{m.group(3)}',t,m)
            elif lab:
                C[k+' paragraph']+=1; st=''.join(P[s].values())
                if f'({lab[0]})' not in st: add(k+': no such paragraph',a,w,f'{tgt} {s}{m.group(3)}',t,m)
        if not w.startswith('schedule'):
            S=SUB[a][w]
            for q,st in S.items():
                for m in re.finditer(r'\bsubsections? \((\d+[A-Z]*)\)((?:\([a-z]+\))?)',st):
                    if re.match(r'[^.;—]{0,80}?\bof (?:the|that|section)',st[m.end():]): continue
                    C['subsection of the same section']+=1
                    if m.group(1) not in S: add('subsection: none here',a,w,f'{a} {w}({m.group(1)})',st,m)
                    elif m.group(2) and m.group(2) not in S[m.group(1)]: add('subsection: no such paragraph',a,w,f'{a} {w}({m.group(1)}){m.group(2)}',st,m)
                    elif re.match(r'\(\w+\)\s*\[(Deleted|Repealed)',S[m.group(1)]): add('subsection: deleted',a,w,f'{a} {w}({m.group(1)})',st,m)
            for m in re.finditer(r'\b('+'|'.join(ORD)+r') Schedule\b',t):
                if re.match(r'[^.;—]{0,40}?(?:of|to) (?:the|that|any) (?!Act\b)',t[m.end():]): continue
                C['schedule']+=1; n=ORD.index(m.group(1))+1
                if not any(re.match(rf'schedule-0*{n}[a-z]?$',z) for z in x.sched): add('schedule: none',a,w,f'{a} {m.group(1)} Schedule',t,m)
open(sys.argv[1],'w').write('\n'.join(json.dumps(o,ensure_ascii=False) for o in out)+'\n')
print(len(A),'Acts',sum(len(x.prov) for x in A.values()),'sections'); print(dict(C))
print(collections.Counter((o['kind'],'old' if o['old'] else 'live') for o in out))
