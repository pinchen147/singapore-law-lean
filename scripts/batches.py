"""Splits every provision that contains something to compute into reading batches. Usage: SG_LAW=... python3 batches.py OUTDIR"""
import re,sys,os,glob
from law import acts,Act,ROOT
L=re.compile(r'\$\s?\d|\d+(?:\.\d+)?%|\bper cent|\b(?:not (?:less|more) than|exceed(?:s|ing)?|at least|below|under the age|attained the age|within) \S{0,3}\d|\bformula\b|\bA × |\b(?:whichever is|the lower of|the higher of|the greater of|the lesser of)\b|\bpresumed\b|\bdeemed\b.*\bunless\b|\bdespite\b.*\bsubsection',re.I)
A=list(acts().values())
for y in range(2022,2027):
    for p in sorted(glob.glob(f'{ROOT}/acts-as-passed/{y}/*')):
        if 'amendment' in p or 'supply-act' in p or 'supplementary' in p: continue
        a=Act(p)
        if a.prov: a.id=f'{y}/{a.id}'; A.append(a)
THEMES=[('tax',r'tax|stamp|duties|customs|duty|levy|economic-expansion|betting|estate'),('money',r'bank|securit|insur|payment|financ|monetary|fund|trust|credit|moneylend|pawn|bond|currency|deposit|fintech|commodit'),
('business',r'compan|partnership|insolv|bankrupt|business|co-operative|competition|consumer|trade|patent|copyright|design|sale|hire|account|audit|variable|contract|goods'),
('people',r'employ|provident|child|women|maternity|matern|retire|medishield|careshield|health|medic|mental|work|pension|marri|adoption|guardian|famil|age|skills|baby|human|infect|pharm|nurs|dent|hosp|allied|sport|educat|school|universit|enlist|armed|citizen|immigr|passport|parent|legacy|intest|will|inherit|probate'),
('crime',r'penal|crim|drug|police|prison|corrupt|offen|terror|evidence|court|arms|weapon|gambl|casino|protect|punish|homes|vandal|moneyl|coroner|legal|law|judic|arbit|state|elect|parliament|constitution|president'),
('place',r'')]
sel=[]
for a in A:
    th=next(i for i,(n,r) in enumerate(THEMES) if re.search(r,a.id)); 
    for w,t in list(a.prov.items())+list(a.sched.items()):
        if L.search(t):
            if len(t)>90000: t=t[:90000]+'\n[cut here: read the rest in the source file]'
            sel.append((th,a.id,w,t))
tot=sum(len(x[3]) for x in sel); N=int(os.environ.get('N','30')); cap=tot/N; out=sys.argv[1]; b=[];size=0;n=0;idx=[]
def flush():
    global b,size,n
    n+=1; open(f'{out}/{n:02}.txt','w').write('\n'.join(f'\n######## {a} | {w}\n{t}' for _,a,w,t in b)); idx.append((n,size,len(b),sorted({THEMES[x[0]][0] for x in b}),sorted({x[1] for x in b}))); b=[];size=0
for x in sorted(sel,key=lambda x:x[0]):
    if size+len(x[3])>cap*1.03 and size: flush()
    b.append(x); size+=len(x[3])
flush()
print(tot,len(sel),n)
for i in idx: print(i[0],i[1],i[2],i[3],len(i[4]),' '.join(i[4])[:150])
