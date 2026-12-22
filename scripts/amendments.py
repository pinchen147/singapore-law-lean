"""Lists which sections of every Act were changed by Acts passed from 2022 to 2026, and by those parts of Acts passed in
2020 and 2021 that had not started by 31 December 2021 and so are missing from our main text.

    SG_LAW=/path/to/lex python3 scripts/amendments.py        writes data/amendments.json
    ... --log FILE                                           also writes everything the parser could not place

How it reads an amending Act. Quoted words are masked first, so that only the amending instructions are left. The
instructions form a tree, (1) > (a) > (i), and each leaf inherits the Act and the section named above it. New section
numbers are read from the quoted words, and must fall between the section they follow and the next one in the Act.

How it tells what is missing for 2020 and 2021. The Legislative History of each Act in the main text lists every amending
Act already worked in, with the sections that started and those left out ("except sections 14, 24"). An amendment that is
not listed there, or is left out, is recorded with "waiting": true.
"""
import os,re,glob,json,sys,collections
from law import ROOT,key
YEARS=range(2022,2027)
EARLIER=(2020,2021)  # only what the main text leaves out
OUT=os.path.join(os.path.dirname(os.path.dirname(os.path.abspath(__file__))),'data','amendments.json')
LOG=[]
def log(kind,where,text): LOG.append((kind,where,re.sub(r'\s+',' ',text)[:300]))

# ---------------------------------------------------------------- names of Acts
NAME=r'(?:ACT|CODE|CHARTER|ORDINANCE|SINGAPORE)'
def slug(s): return re.sub(r'[^a-z0-9]+','-',re.sub(r'[’\'‘]','',s.lower())).strip('-')
def order(k): m=re.match(r'(\d+)(.*)',k); return int(m.group(1)),m.group(2)
class Principal:
    """An Act that can be amended: its id, its year, and its provisions in order, with the Part and Division of each."""
    def __init__(s,path,rel):
        s.id=rel; s.path=path; s.gone=set(); s.secs={}; s.year=None
        t=read(path+'/title.md'); m=re.search(NAME+r'\s+((?:18|19|20)\d\d)\b',t)
        if not m: m=re.search(r'(?:Act|Code|Charter|Ordinance)\s+((?:18|19|20)\d\d)\b',read(path+'/section-001.md')[:600])
        if m: s.year=int(m.group(1))
        n=re.search(r'(?:This Act is|cited as) the\s+(.{4,160}?(?:Act|Code|Charter))\b',read(path+'/section-001.md').replace('\n',' ')); s.name=n.group(1) if n else ''
        for f in sorted(glob.glob(path+'/*.md')):
            b=os.path.basename(f)[:-3]
            if re.match(r'(section|article)-0*\d+[a-z]*$',b):
                h=read(f)[:600]; s.secs[key(b.split('-',1)[1])]=tuple((re.search(rf'^{x}: *(.*)$',h,re.M) or [0,''])[1] for x in ('Part','Division','Chapter')); s.gone=s.gone|({key(b.split('-',1)[1])} if '[Repealed]' in h.split('\n')[0] else set())
        s.keys=sorted(s.secs,key=order)
def read(p): return open(p).read() if os.path.exists(p) else ''
def load():
    idx=collections.defaultdict(list)
    for p in sorted(glob.glob(ROOT+'/acts/*')): idx[os.path.basename(p)].append(Principal(p,os.path.basename(p)))
    for p in sorted(glob.glob(ROOT+'/acts-as-passed/*/*')):
        y,b=p.split('/')[-2:]; pr=Principal(p,y+'/'+b); pr.year=int(y); idx[b[4:]].append(pr)
    return idx
def words(sl): return r'[^A-Za-z0-9]+'.join(re.sub(r's$','[’\']?s',re.escape(w)) for w in sl.split('-'))
class Names:
    def __init__(s,idx):
        s.idx=idx; s.known_as={}; b=idx.get('building-maintenance-and-strata-management-act')
        if b: s.known_as={('building-strata-management-act',y):b[0] for y in(2004,None)}  # renamed by section 48(b) of Act 5 of 2020, before our period
        if idx.get('wildlife-act'): s.known_as.update({('wild-animals-and-birds-act',y):idx['wildlife-act'][0] for y in(1965,None)})  # renamed by Act 18 of 2020
        full=sorted([*idx,'wild-animals-and-birds-act','building-strata-management-act'],key=len,reverse=True); pats=[]
        for sl in full: pats.append(words(sl)+(r'[^;“”]{0,60}?\bAct' if len(sl)>=66 and not sl.endswith('act') else ''))
        s.known=re.compile(r'\b(?:'+'|'.join(pats)+r')\b(?: \(No\. \d\))?(?: ((?:18|19|20)\d\d))?',re.I)
        s.known=re.compile(s.known.pattern.replace(r'\b(?:',r'\b(?:Finance Companies(?= 1967)|',1),re.I)  # printed so in Act 18 of 2022, section 199(2)
        s.guess=re.compile(r'\b((?:[A-Z(][\w’\-‑–]*[),]*|of|and|the|to|for|in|from|on)(?: (?:[A-Z(][\w’\-‑–]*[),]*|of|and|the|to|for|in|from|on|—|&))* (?:Act|Code|Charter|Ordinance)) ((?:18|19|20)\d\d)')
        s.short=re.compile(r'\bConstitution\b(?! of)')
    def learn(s,sl): s.known=re.compile(s.known.pattern.replace(r'\b(?:',r'\b(?:'+words(sl)+'|',1),re.I)
    def find(s,t,before):
        """All Acts named in t: (start, end, principal or a made-up id)."""
        out=[]; pos=0
        while (m:=s.known.search(t,pos)):
            pos=m.end(); base=re.sub(r' ?((18|19|20)\d\d)$','',m.group(0)); sl=slug(base); y=int(m.group(1)) if m.group(1) else None
            out.append((m.start(),m.end(),s.pick(sl,y,before)))
        for m in s.guess.finditer(t):
            if not any(a<m.end() and m.start()<b for a,b,_ in out):
                sl=slug(re.sub(r'^(In|The|the|and|of|in|Repeal the) ','',re.sub(r'^(In|Repeal|Section \w+ of) the ','',m.group(1))))
                out.append((m.start(),m.end(),s.pick(sl,int(m.group(2)),before)))
        for m in s.short.finditer(t):
            if not any(a<m.end() and m.start()<b for a,b,_ in out): out.append((m.start(),m.end(),s.pick('constitution-of-the-republic-of-singapore',None,before)))
        return sorted(out,key=lambda x:x[0])
    def pick(s,sl,y,before):
        if sl=='finance-companies': sl+='-act'
        if (sl,y) in s.known_as: return s.known_as[(sl,y)]
        c=s.idx.get(sl) or [p for k,v in s.idx.items() if len(k)>=66 and sl.startswith(k) for p in v]
        c=[p for p in c if '/' not in p.id or p.id[:8]<before or p.id[:8]==before and y]
        if y:
            e=[p for p in c if p.year==y] or [p for p in c if p.year is None]
            if e: return e[0]
            if c and '/' not in c[0].id and abs(c[0].year-y)<2: return c[0]
            return f'{sl}-{y}'
        if c: return [p for p in c if '/' not in p.id][:1][0] if any('/' not in p.id for p in c) else c[-1]
        return sl

# ---------------------------------------------------------------- reading an amending Act
HEAD=r'(?:Amendments?|New|Repeal|Replacement|Deletion|Renumbering|Saving|Consequential|Related|Miscellaneous|Insertion|Substitution)\b[^\n“”.;]{0,150}?'
def units(d):
    """(label, text) for each section and Schedule. Pieces of a quoted section that the source split off are joined back."""
    fs=[os.path.basename(f)[:-3] for f in glob.glob(d+'/*.md') if not f.endswith('title.md')]
    def k(f):
        m=re.match(r'(section|article)-(\d+)([a-z]*)$',f); return (0,int(m.group(2)),m.group(3)) if m else (1,0,f)
    out=[]; fs=sorted(fs,key=k); surplus=lambda t:t.count('”')-t.count('“')
    def closes(i):
        """The open quotation is closed in this file or a later one, before the next amending section."""
        for f in fs[i:i+12]:
            t=read(f'{d}/{f}.md')
            if surplus(t)>0: return True
            if re.match(r'# \w+\. '+HEAD.rstrip('?'),t): return False
    for i,f in enumerate(fs):
        t=read(f'{d}/{f}.md'); m=re.match(r'(?:section|article)-\d+([a-z]+)$',f); h=re.match(r'# (\d+[A-Z]+)\. (.*)\n',t)
        t=re.sub(r'^(Part|Chapter|Division|Subdivision): .*\n','',t,flags=re.M)
        t=re.sub(r'^(?:THE|FIRST|SECOND|THIRD|FOURTH|FIFTH|SIXTH|SEVENTH|EIGHTH|NINTH|TENTH) SCHEDULE — continued *\n+','',t,flags=re.M)
        h=h or re.match(r'# (\d+)\.[ ]?(.*)\n',t)
        if out and h:
            a=out[-1][1]; bal=a.count('“')-a.count('”'); end=re.search(r'(?:—|sections?:|heading:)\s*$',a)
            if m or end and h.group(2).startswith('“') or bal>0 and closes(i):
                # this file is the inside of a quotation, not a section of the amending Act
                out[-1][1]=a.rstrip()+'\n\n'+('“' if end and bal<=0 and '“' not in h.group(2) and not a.rstrip().endswith('”') else '')+f"{h.group(2).replace('“','“')} {h.group(1)}. "+t[h.end():]; out[-1][2].append(f); continue
        out.append([f,t,[f],False])
    res=[]
    for f,t,files,opened in out:
        num=key(f.split('-',1)[1]) if not f.startswith('schedule') else f
        raw,mk,q=mask(t)
        # a later section that the source ran on into this one: "... .”. Amendment of section 41 3. Section 41(1) ..."
        cuts=[(m.start(),m.group(1)) for m in re.finditer(r'(?:^|\n)'+HEAD+r' (\d{1,3})\. ?(?=[A-Z(“⟦—])',mk)] if not f.startswith('schedule') else []
        p=0; cur=num
        for at,n in cuts+[(len(mk),None)]:
            res.append((cur,files,mk[p:at] if not p else re.sub(r'^\s*'+HEAD+r' \d{1,3}\. ?—?','',mk[p:at]),q)); p=at; cur=n
    return res
def mask(t):
    """Replaces each outermost quotation by ⟦n⟧ and returns the quotations."""
    d=0; q=[]; out=[]; b=''; low=0; bal=0
    for i,c in enumerate(t):
        if c=='“': bal+=1
        elif c=='”':
            bal-=1
            if bal<0: low=i+1; bal=0
    if low: q.append(t[:low]); out.append((t.split('\n',1)[0]+'\n' if t.startswith('#') else '')+'⟦0⟧'); t=t[low:]
    for c in t:
        if c=='“':
            if d: b+=c
            d+=1
        elif c=='”' and d:
            d-=1
            if d: b+=c
            else: q.append(b); out.append(f'⟦{len(q)-1}⟧'); b=''
        elif d: b+=c
        else: out.append(c)
    if d: q.append(b); out.append(f'⟦{len(q)-1}⟧')
    return t,''.join(out),q
def unmask(t,q): return re.sub(r'⟦(\d+)⟧',lambda m:'“'+q[int(m.group(1))]+'”',t)
def arabic(n):
    m=re.match(r'([IVXL]+)([A-Z]?)$',n)
    if not m: return n
    v=[dict(I=1,V=5,X=10,L=50)[c] for c in m.group(1)]; return str(sum(-a if a<b else a for a,b in zip(v,v[1:]+[0])))+m.group(2)
class Node:
    def __init__(s,label,text,parent): s.label=label; s.text=text; s.parent=parent; s.kids=[]
    def path(s): return (s.parent.path() if s.parent else [])+([s] if s.text or s.label else [])
    def leaves(s): return [x for k in s.kids for x in k.leaves()] if s.kids else [s]
def succ(a,b):
    """b can follow a in a list of labels."""
    if a.isdigit() and b.isdigit(): return int(b)==int(a)+1
    if a.isdigit() or b.isdigit(): return bool(re.match(a+r'[A-Z]+$',b) or re.match(r'\d+[A-Z]',a) and re.match(r'\d+$',b))
    r=['i','ii','iii','iv','v','vi','vii','viii','ix','x','xi','xii','xiii','xiv','xv','xvi','xvii','xviii','xix','xx']
    if a in r and b in r and r.index(b)==r.index(a)+1: return True
    if len(a)==len(b)==1: return ord(b)==ord(a)+1
    if a=='z' and b in('za','aa'): return True
    if len(a)==len(b)==2: return a[0]==b[0] and ord(b[1])==ord(a[1])+1 or (a[1]=='z' and ord(b[0])==ord(a[0])+1) or (a[0]==a[1] and b[0]==b[1] and ord(b[0])==ord(a[0])+1)
    return False
def tree(t):
    root=Node('','',None); cur=root; t=re.sub(r'^#.*\n','',t)
    for p in re.split(r'\n+',t):
        p=p.strip()
        if not p: continue
        labels=[]
        if re.match(r'(?:'+HEAD.rstrip('?')+r'|(?:PART|Part|Division) \w+(?: —.*)?)$',p) and not OLD.search(p): continue
        prev=cur.text.strip()
        if prev and p[0]=='(' and not re.search(r'(?:[;:.—]|⟧|[;,]\s*(?:and|or)|⟧ (?:and|or))$',prev): cur.text+=' '+p; continue
        m=re.match(r'(\d+[A-Z]*)\.(?:—|\s)\s*',p)
        if m: labels.append(('P',m.group(1))); p=p[m.end():]
        while (m:=re.match(r'\((\d+[A-Z]*|[a-z]{1,3}|[A-Z]{1,2})\)\s*(?:—\s*)?',p)): labels.append(('',m.group(1))); p=p[m.end():]
        if not labels:
            if cur is root: cur=Node('','',root); root.kids.append(cur)
            cur.text+=('\n' if cur.text else '')+p; continue
        for i,(ty,l) in enumerate(labels):
            if ty=='P': par=root; l='P'+l
            elif i or re.search(r'[—:]$',cur.text.strip()) and cur is not root or (cur.label[:1]=='P' and not cur.text): par=cur
            else:
                n=cur; par=None
                while n is not root and n:
                    if n.label and n.label[0]!='P' and succ(n.label,l): par=n.parent; break
                    n=n.parent
                if par is None:
                    n=cur
                    while n is not root and n:
                        if n.label and n.label.isdigit()==l[0].isdigit() and n.label.isupper()==l.isupper(): par=n.parent; break
                        n=n.parent
                if par is None: par=root if l[0].isdigit() else cur
            nn=Node(l,'',par); par.kids.append(nn); cur=nn
        cur.text=p
    return root

# ---------------------------------------------------------------- what an instruction points at
NUM=r'\d{1,3}[A-Z]*'; PAR=r'(?:\((?:\d+[A-Z]*|[a-z]{1,4}|[A-Z]{1,3})\))'
REF=re.compile(r'\b([Ss]ections?|SECTIONS?|Articles?)\s+(?='+NUM+r'\b)')
def reflist(t,i):
    """Reads '14(1)(a), 15 to 18 and 20' at t[i:]: [(first, last or None, has a subsection)], end."""
    out=[]; sep=''
    while True:
        m=re.match(rf'({NUM})(?![\w%])((?:\s?{PAR})*)',t[i:]); p=re.match(rf'(?:{PAR})+',t[i:])
        if m:
            if sep.strip()=='to' and out: out[-1]=(out[-1][0],m.group(1),False)
            else: out.append((m.group(1),None,bool(m.group(2))))
            i+=m.end()
        elif p and out: i+=p.end()
        else: break
        d=re.match(r'\s*\((?:definition|as |inserted|or section|paragraph|the |in |relating|except|other)[^()]*(?:\([^()]*\)[^()]*)*\)',t[i:])
        j=i+(d.end() if d else 0)
        s=re.match(rf'\s*(?:,\s*and|,|and|or|to)\s*(?={NUM}\b(?!\s*(?:years|months|days|January))|\((?:\d|[a-z]{{1,4}}\)|[A-Z]\)))',t[j:])
        if not s: i=j; break
        sep=s.group(0); i=j+s.end()
    return out,i
SCHED=re.compile(r'\b((?:(?:First|Second|Third|Fourth|Fifth|Sixth|Seventh|Eighth|Ninth|Tenth|Eleventh|Twelfth|Thirteenth|Fourteenth|Fifteenth|Sixteenth|Seventeenth|Eighteenth|Nineteenth)(?:,| and| to)? ?)*)(?:the )?Schedules?\b')
PNUM=r'\(?(?:\d+[A-Z]*|[IVXL]+[A-Z]?)\)?'
PARTS=re.compile(rf'\b((?:Sub)?[Dd]ivisions?|Parts?|PARTS?|Chapters?)\s+({PNUM}(?:(?:, | and | to ){PNUM}(?![a-z\w]))*)(?![a-z])')
ORD=['First','Second','Third','Fourth','Fifth','Sixth','Seventh','Eighth','Ninth','Tenth','Eleventh','Twelfth','Thirteenth','Fourteenth','Fifteenth','Sixteenth','Seventeenth','Eighteenth','Nineteenth']
DESC=re.compile(r'(?:relating to|reference to|references to|under|mentioned in|pursuant to|specified in|with|by|for|to|as|see|than|of) $')
ANCHOR=re.compile(r'(?:[Aa]fter|[Bb]efore|above|below|follows|following|precedes|preceding) (?:the (?:heading|cross-heading) (?:of|to) )?$')
CALLED=re.compile(r'\((?:as |inserted|added|deleted|replaced|substituted|amended|called|referred|which|being|or section)[^()]*(?:\([^()]*\)[^()]*)*\)')
def targets(t,insched):
    """What one piece of an instruction names, as (kind, value, is an anchor, is the whole thing)."""
    t=CALLED.sub(lambda m:' '*len(m.group(0)),t); t=re.sub(r'\bsub(sections? \d+[A-Z]*\()',r'   \1',t); out=[]
    sch=[]
    for m in SCHED.finditer(t):
        pre=t[max(0,m.start()-30):m.start()]
        if re.search(r'in the $',pre) and re.match(r' reference',t[m.end():]): continue
        if re.match(r' (?:reference|heading)|’s heading',t[m.end():]): sch.append(m.start()); continue
        names=re.findall(r'\w+(?= |,|$)',m.group(1)); names=[n for n in names if n in ORD]
        if ' to ' in m.group(1)+' ' and len(names)==2: names=ORD[ORD.index(names[0]):ORD.index(names[1])+1]
        anc=bool(re.search(r'(?:after|before) (?:the )?$',pre)); sch.append(m.start())
        whole=bool(re.search(r'(?:delete|replace|repeal|deleting|repealing)(?: the)? $',pre) or re.match(r'[^,;]{0,80}(?:is|are) (?:repealed|deleted)',t[m.end():]))
        for n in names or ['']: out.append(('schedule',(n+' Schedule').strip() if n else 'Schedule',anc,whole))
    for m in REF.finditer(t):
        pre=t[max(0,m.start()-60):m.start()]
        if insched or any(s<m.start() for s in sch): continue
        if t[m.start()].islower() and re.search(r'(?:relating to|references? to|under|mentioned in|pursuant to|specified in|by virtue of|for the purposes of|arising from|commencement of|(?:amended|inserted|renumbered) by|by|with) $',pre): continue
        rs,e=reflist(t,m.end()); anc=bool(ANCHOR.search(pre)); post=t[e:]
        if re.match(r'\s+of (?:this Act|the \w+ ?\(?\w*\)? ?\(?Amendment)',post): continue
        if anc and rs and rs[-1][2]: anc=False
        whole=bool(re.search(r'(?:delete|replace|repeal|deleting|repealing|substitute)(?: the following)? $',pre) or t[m.start()].isupper() and re.match(r'[^;]{0,220}?(?:is|are)(?: hereby)? (?:repealed|deleted)',post))
        for a,b,p in rs: out.append(('section',(a,b),anc,whole and not p))
    for m in PARTS.finditer(t):
        pre=t[max(0,m.start()-40):m.start()]; post=t[m.end():]
        v=(m.group(1).capitalize().rstrip('s'),m.group(2),None,(re.match(r' of (?:Part|PART) (\w+)',post) or [0,None])[1])
        whole=bool(re.search(r'(?:delete|replace|repeal|deleting|repealing)(?: the existing| the)? $',pre) or re.match(r'[^;,]{0,120}(?:is|are) (?:repealed|deleted)',post))
        anc=bool(re.search(r'(?:after|before) $',pre)); head=bool(re.search(r'heading (?:of|to) (?:the )?$',pre) or re.match(r'(?: of Part \w+)?,? (?:in the )?(?:\w+ )?heading',post))
        out.append(('heading' if head else 'part',v,anc,whole))
    for m in re.finditer(r'\b(long title|preamble|[Ee]nacting (?:formula|words)|short title|last provision of the Act)\b',t): out.append(('other',m.group(1),'last' in m.group(1),False))
    return out
OLD=re.compile(r'\b(?:is|are|be) (?:further |hereby |consequentially )*(?:amended|repealed|deleted|renamed|renumbered|re-?lettered|substituted)\b|\bby (?:\w+, )?(?:deleting|inserting|substituting|repealing|renumbering|re-?lettering|adding|replacing)\b')
NEW=re.compile(r'(?:^|[,—:;]\s*|\band |\bthen )(?:to )?(delete|insert|replace|substitute|renumber|re-?letter|repeal|rename|add|omit|move|relocate|transfer|re‑letter|reorder|rearrange|convert|make the following amendments)\b',re.I)
COND=re.compile(r'^(?:So far|In this|In any|If|Where|When|Until|Despite|Every|Any|A |An |For the|Subject|On and|Upon|To avoid|Without|No |Nothing|It is|The Minister|There)\b')
def floor(q,keys,first):
    """Lowest number a replacement for `first` onwards may print: just after the section before it, or lower if the text prints one."""
    below=[k for k in keys if order(k)<order(first)]
    sure=re.findall(r'(?<![\w(“])(\d{1,3}[A-Z]*)\.—\(1\)',re.split(r'(?:^|\n)\s*(?:THE |[A-Z]+ )?SCHEDULES?\b',q)[0])
    low=[order(k) for k in sure]
    if below: low.append((order(below[-1])[0],order(below[-1])[1]+'A'))
    return min(low+[order(first)])
def newsecs(q,lo,hi,hint=()):
    """Section numbers printed in the quoted words, in order, after lo and up to hi."""
    q=re.split(r'(?:^|\n)\s*(?:THE |[A-Z]+ )?SCHEDULES?\b',q)[0]
    items=set(re.findall(r'(?:^|\s)(\d+)\.(?=\s)',q))  # a numbered list or table inside a section
    sure=re.findall(r'(?<![\w(“])(\d{1,3}[A-Z]*)\.—\(1\)',q)  # only a section is printed so
    if sure:
        lo=min([lo]+sure,key=order) if lo else lo; hi=max([hi]+sure,key=order) if hi else hi; hint=set(hint)|set(sure)
    cand=[]; seen=[]
    for m in re.finditer(rf'(?<![\w(“.$])({NUM})\.(?=\s*—|\s+[A-Z(“⟦]|\s*\n|\s*$)',q):
        k=m.group(1)
        if order(k)[0]==0 or re.search(r'(?:\b(?:[Ss]ections?|[Aa]rticles?|paragraphs?|items?|or|and|to|under|by|in|of)|,)\s+$',q[max(0,m.start()-20):m.start()]) and k not in hint: continue
        if k not in hint and k.isdigit() and int(k)>1 and all(str(i) in items for i in range(1,int(k))): continue
        seen.append(k)
        if k not in hint:
            if lo and order(k)<=order(lo) or hi and order(k)>order(hi) and not(lo and order(k)[0]==order(lo)[0]): continue
        cand.append(k)
    # a sentence may end with a section number; the true headings are the longest rising run
    best=[]
    for i,k in enumerate(cand):
        prior=max((best[j] for j in range(i) if order(cand[j])<order(k)),key=len,default=[])
        best.append(prior+[k])
    out=max(best,key=len,default=[])
    # a run that goes on past the next existing number: those sections were repealed or are renumbered by the same Act
    if out and hi:
        for k in seen[len(seen)-1-seen[::-1].index(out[-1]):]:
            (a,b),(c,e)=order(out[-1]),order(k)
            if not b and not e and c==a+1 or b and a==c and len(b)==len(e) and b[:-1]==e[:-1] and ord(e[-1])==ord(b[-1])+1: out=out+[k]
    if lo and hi is None:
        while len(out)>1 and out[-1].isdigit() and order(out[-1])[0]-order(out[-2])[0]>1: out=out[:-1]
    return out

# ---------------------------------------------------------------- one amending Act
# Act 1 of 2022 cites this section by its number before the 2020 Revised Edition: the words it deletes are in section 15.
OLD_NUMBERS={'2022/001-gambling-duties-act':{('singapore-totalisator-board-act','12'):'15'},
    '2022/004-exchanges-demutualisation-and-merger-amendment-act':{('exchanges-demutualisation-and-merger-act','17'):'13'}}
class Amender:
    def __init__(s,path,names):
        y,b=path.split('/')[-2:]; s.id=y+'/'+b; s.dir=path; s.names=names; s.title=read(path+'/title.md'); s.alias={}; s.oldnum={}; s.renamed={}
        s.src=flat(''.join(read(f) for f in sorted(glob.glob(path+'/*.md'))))
        s.out=collections.OrderedDict(); s.new=collections.defaultdict(set)
        s.units=units(path); s.name=s.shortname(); s.starts=s.commencement()
    def shortname(s):
        t=' '.join(m for n,f,m,q in s.units[:1]); m=re.search(r'This Act is the (.*?(?:Act|Code) \d{4})',t.replace('\n',' '))
        if m: return m.group(1)
        return re.sub(r'\bNo (\d)\b',r'(No. \1)',s.id[9:].replace('-',' ').title())+' '+s.id[:4]
    # -- when it starts
    def commencement(s):
        rules=[]; default=None; t=re.sub(r'^#.*\n','',s.units[0][2]) if s.units else ''
        DATE=r'(\d{1,2} (?:January|February|March|April|May|June|July|August|September|October|November|December) \d{4})'
        pub=re.search(r'First published in the Government Gazette, [^,]+, on '+DATE,s.title); pub=pub.group(1) if pub else None
        note='by notification, date not in the collection'
        for lf in tree(t).leaves():
            x=' '.join(n.text for n in lf.path()).replace('\n',' '); m=re.search(r'(?:come|comes|came) into operation (?:on |at )?(.*)$',x)
            if not m: continue
            d=re.search(r'^(?:the )?'+DATE,m.group(1)) or re.search(r'(?:operation|midnight|a\.m\.|p\.m\.)[^.]*?on '+DATE,x); w=d.group(1) if d else note
            sm=re.match(r'(?:Subject to [^,]*, )?(?:Sections?|Articles?) ',x)
            if sm: rules.append((provs(x[sm.end():m.start()]),w))
            elif re.match(r'(?:The )?(?:Part|First|Second|Third|Schedule|Fourth)',x): default=default or None; log('commencement',s.id,x)
            elif (pm:=re.match(r'The provisions of Part (\w+) ',x)):
                ns=[m.group(1) for f in glob.glob(s.dir+'/section-*.md') if re.search(rf'^Part: PART {pm.group(1)}\b',read(f)[:500],re.M) and (m:=re.search(r'section-0*(\d+)\.md',f))]
                rules.append(([((n,),None) for n in ns],'as the Act says: '+clip(re.sub(r'^.*?operation ','',x),200)+' (date not in the collection)'))
            elif x.startswith('This Act') or default is None: default=w
        s.default=default or ((f'{pub} (publication in the Gazette, as the Act names no other date)') if pub else 'on publication in the Gazette, date not in the collection')
        return rules
    def start(s,where):
        best=None
        for ps,w in s.starts:
            for a,b in ps:
                if covers(a,b,where) and (best is None or len(a)>best[0]): best=(len(a),w)
        return best[1] if best else s.default
    # -- which Act
    def acts_in(s,t):
        t2=t
        found=[(a,b,p) for a,b,p in s.names.find(t2,s.id[:8])]
        for al,p in s.alias.items():
            for m in re.finditer(r'\b[Tt]he '+re.sub(r'\\? ',r'\\s*',re.escape(al))+r'(?![\w])',t2):
                if not any(a<m.end() and m.start()<b for a,b,_ in found): found.append((m.start(),m.end(),p))
        found=[f for f in found if not re.search(r'(?:amended|inserted|renumbered|under|by|in|of|repealed|to)\b[^,;—]{0,25}\bsections? [^,;—]{0,40}of the $',t2[:f[0]]) or re.search(r'(?:^|\n)(?:[Ss]ections?|Articles?) [^;—]{0,120}of the $|(?:^|, )in section',t2[:f[0]])]
        found=[f for f in found if not re.search(r'\((?:as |inserted |amended )[^()]*(?:\([^()]*\)[^()]*)*$',t2[:f[0]])]
        found=[f for f in found if f[0]==0 or re.search(r'\b[Tt]he $',t2[:f[0]]) or t2[f[0]:f[0]+4].lower()=='the ']
        return sorted(found,key=lambda x:x[0])
    def define(s,t,q):
        """'the Income Tax Act 1947 (called in this Part the ITA)'."""
        for m in re.finditer(r'\((?:called|referred to)(?: as)?(?: in this [\w]+| hereafter)?,? (?:as )?(?:the |an? )?([^()]*?)\)',t):
            al=m.group(1).strip()
            if not re.search(r'[A-Z]{2}|Act|Code|Charter|Constitution',al) or re.search(r'repeal date',al): continue
            a=[x for x in s.names.find(t[:m.start()],s.id[:8]) if len(t[x[1]:m.start()].strip())<2 or 'as amended' in t[x[1]:m.start()]]
            if a: s.alias[re.sub(r'(?<=[A-Z])(?=Act$)',' ',al)]=a[-1][2]
        for m in re.finditer(r'⟦(\d+)⟧ means the ',t):
            al=q[int(m.group(1))].strip(); a=s.names.find(t[m.end():m.end()+200],s.id[:8])
            if a and a[0][0]==0 and re.search(r'^[A-Z][^;]{0,40}Act$|^[A-Z]{3,}$',al) and re.match(r'[;.]',t[m.end()+a[0][1]:]): s.alias.setdefault(al,a[0][2])
    # -- records
    def add(s,p,kind,val,how,where,quote):
        pid=p if isinstance(p,str) else p.id
        if flat(quote.rstrip(' …')) not in s.src: quote=re.split(r'\n',quote)[0]  # the rest was split over files or pages
        e=s.out.setdefault(pid,dict(sections=collections.OrderedDict(),schedules=collections.OrderedDict(),other=collections.OrderedDict(),repeals=None))
        rec=dict(how=how,by=where,quote=quote,commencement=s.start(where))
        if kind=='act': e['repeals']=e['repeals'] or rec; return
        e[kind].setdefault(val,[]).append(rec)
        if kind=='sections' and how in('new','replaced','renumbered'): s.new[pid].add(val)
    def keysof(s,p): return sorted(set([] if isinstance(p,str) else p.keys)|s.new[p if isinstance(p,str) else p.id]|NEWALL[p if isinstance(p,str) else p.id],key=order)
    def expand(s,p,a,b):
        if not b: return [a]
        ks=[k for k in s.keysof(p) if order(a)<=order(k)<=order(b)]
        return sorted(set(ks+[a,b])|({str(i) for i in range(order(a)[0],order(b)[0]+1)} if not ks else set()),key=order)
    def nexts(s,p,k):
        ks=[x for x in (p.keys if not isinstance(p,str) else []) if order(x)>order(k) and x not in p.gone]
        return ks[0] if ks else None
    def inpart(s,p,v):
        """Sections the Act prints under a Part or Division, by the number in the heading."""
        ty,a,b,of=v; norm=lambda x:x.strip('()'); toks=re.split(r'(, | and | to )',a); rng=[]
        for i in range(0,len(toks),2):
            if i and toks[i-1]==' to ' and norm(toks[i]).isdigit() and rng[-1].isdigit(): rng+=[str(n) for n in range(int(rng[-1])+1,int(norm(toks[i]))+1)]
            else: rng.append(norm(toks[i]))
        added=[k for n in rng for k in PARTNEW.get((p if isinstance(p,str) else p.id,ty,n),[])] if not of else []
        if isinstance(p,str): return added
        def num(h): m=re.match(r'(?:PART|Part|Division|DIVISION|Subdivision|CHAPTER|Chapter)\s+(\(?\w+\)?)',h); return norm(m.group(1)) if m else None
        i={'Part':0,'Division':1,'Chapter':2}.get(ty)
        if i is None: return added
        if not any(num(p.secs[k][i]) in rng for k in p.keys):  # the 2020 Revised Edition turned Part VA into Part 5A
            rng=[arabic(n) for n in rng]; of=arabic(of) if of else of
        return sorted(set(added)|{k for k in p.keys if num(p.secs[k][i]) in rng and (not of or num(p.secs[k][0])==of)},key=order)
    def rename(s,p,full,lf,q,where,quote):
        if isinstance(p,str) or not re.search(r'\b(?:section 1\b|short title|citation|Section 1\b)',full): return
        qs=[q[int(x)].strip() for x in re.findall(r'⟦(\d+)⟧',lf.text)]
        if len(qs)==2 and qs[0] and p.name:
            new=re.sub(r' \d{4}$','',(p.name+f' {p.year}').replace(qs[0],qs[0]+' '+qs[1] if re.search(r'after ⟦',lf.text) else qs[1])); new=re.sub(r' ,',',',new)
            if slug(new)!=slug(p.name) and re.search(r'(?:Act|Code)$',new):
                s.renamed[p.id]=f'{new} {p.year}'
                for y in(p.year,None): s.names.known_as[(slug(new),y)]=p
                s.names.learn(slug(new))
    # -- reading
    def run(s):
        # a Schedule that amends Acts is read like the sections
        for num,files,mk,q in s.units:
            s.define(re.sub(r'^#.*\n','',mk),q)
            h=re.match(r'# \w+\. (.*)',mk); s.hint=set(); s.head=h.group(1) if h else ''
            for m in REF.finditer(h.group(1)) if h and 'ew ' in h.group(1) else []:
                if re.search(r'[Nn]ew $',h.group(1)[:m.start()]):
                    for a,b,_ in reflist(h.group(1),m.end())[0]: s.hint|={a}|({b} if b else set())|({str(i) for i in range(int(a),int(b)+1)} if b and a.isdigit() and b.isdigit() else set())
            for root in [tree(mk)]:
                for lf in root.leaves(): s.leaf(num,lf,q)
        s.table()
        s.oldnum.update(OLD_NUMBERS.get(s.id,{}))
        for (pid,old),new in s.oldnum.items():
            e=s.out[pid]['sections']
            if old in e:
                for r in e[old]: r['cited_as']=old
                e.setdefault(new,[])[:0]=e.pop(old)
        return s.out
    def leaf(s,num,lf,q):
        path=lf.path(); full=' '.join(n.text for n in path)
        if not path: return
        if not (OLD.search(full) or NEW.search(full) or any(NEW.search(n.text) for n in path)): return
        if COND.match(path[0].text) and not re.match(r'(?:For the|Where|If)[^—]{0,40}purposes',path[0].text): 
            if not re.search(r'\bis amended|\bare amended|\bis repealed\.?$|, (?:in|delete|replace)\b section',path[0].text): return
        where=num+''.join(f'({n.label})' for n in path if n.label and n.label[0]!='P'); pl=[n.label[1:] for n in path if n.label[:1]=='P']
        if pl: where=num+' para '+pl[0]+where[len(num):]
        quote=clip(unmask(lf.text,q)); s.define(full,q)
        # the Act: named deepest first
        prin=None; repeal=re.search(r'(?:^|, |— )(?:Repeal|repeal) (?:the|—)|(?:Acts?|Code|Charter|Ordinances?)(?: \d{4})?(?: \([^)]*\))? (?:is|are) repealed|following (?:Acts|Ordinances|written laws) are repealed|^Repeal ',full)
        for n in reversed(path):
            a=s.acts_in(n.text)
            if a: prin=a; break
        if not prin:
            return log('no act',s.id+' '+where,full)
        if repeal and not re.search(r'\bIn the\b',path[-1].text[:8]):
            hit=False
            for a,b,p in prin:
                pre=lf.text[:a] if prin else ''
                if REF.search(pre) or SCHED.search(pre) or PARTS.search(pre): continue
                if re.search(r'called in this|under',pre[-30:]): continue
                s.add(p,'act','','repealed',where,quote); hit=True
            if hit: return
        p=prin[0][2]
        # the provisions: deepest piece that names any
        s.rename(p,full,lf,q,where,quote)
        for m in re.finditer(rf'section ({NUM})[^“”;]{{0,20}}? \(or section ({NUM})(?:\(\w+\))* as renumbered in the 2020 Revised Edition',lf.text): s.oldnum[(p.id,m.group(1))]=m.group(2)
        insched=False; got=[]; lead=[]
        for i,n in enumerate(path[:-1]): insched=insched or any(k=='schedule' and not anc for k,v,anc,w in targets(n.text,False))
        for i in range(len(path)-1,-1,-1):
            got=targets(path[i].text,insched and i==len(path)-1)
            if got: break
        if insched and not any(k=='schedule' for k,*_ in got):
            for i in range(len(path)-2,-1,-1):
                g=[x for x in targets(path[i].text,False) if x[0]=='schedule']
                if g: got=g; break
        if re.search(r'in the (?:Part|Division|Subdivision) heading|delete the (?:\w+ )?(?:Part|Division|Subdivision) heading',lf.text) and any(g[0] in('part','heading') for g in got):
            ps=[g for g in got if g[0] in('part','heading')]; g=ps[-1]; box=[x[1][1] for x in ps[:-1] if x[1][0]=='Part']
            got=[('heading',(g[1][0],g[1][1],g[1][2],g[1][3] or (box[0] if box else None)),False,'delete the' in lf.text)]
        # a Part named only to say where a section sits
        if any(k=='section' for k,*_ in got): got=[g for g in got if g[0] in('section','schedule','heading') or g[0]=='part' and g[3]]
        if insched or any(k=='schedule' and not g for k,v,g,w in got): got=[g for g in got if g[0]!='part']
        act=[g for g in got if g[0]=='part' and (g[2] or g[3])]
        if act:
            box=[g[1][1] for g in got if g[0]=='part' and not(g[2] or g[3])]
            got=[(k,(v[0],v[1],v[2],v[3] or box[0]) if k=='part' and box and v[0]!='Part' else v,a,w) for k,v,a,w in got if (k,v,a,w) in act or k!='part']
        if (tb:=re.search(r'renumber\w* each section.*?second column of the table:(.*)$',path[-1].text,re.S)):
            for a,b in re.findall(rf'\b({NUM}) ({NUM})\b',tb.group(1)): s.add(p,'sections',a,'renumbered',where,quote); s.add(p,'sections',b,'renumbered',where,f'{a} {b}')
            return
        if not got and re.search(r'Schedule (?:reference|heading)',lf.text): got=[('schedule','Schedule',False,False)]
        if not got: return log('no target',s.id+' '+where,full)
        qs=[q[int(x)] for x in re.findall(r'⟦(\d+)⟧',lf.text)]; body='\n'.join(qs[-1:]) if qs else ''
        ins=re.search(r'insert|substitut|replac|re-?enact|add',full,re.I) is not None
        dele=re.search(r'\b(?:delete|deleting|repeal|repealed|repealing|deleted)\b',lf.text if NEW.search(lf.text) or OLD.search(lf.text) else full,re.I) is not None
        renum=re.search(r'renumber',full) is not None
        if ins and body and 'SCHEDULE' in body and re.search(r'(?:^|\n)\s*(?:THE |[A-Z]+ )?SCHEDULE',body):
            for m in re.finditer(r'(?:^|\n)\s*(THE|[A-Z]+)? ?SCHEDULE\b(?! —)',body):
                n=(m.group(1) or 'THE').capitalize(); s.add(p,'schedules','Schedule' if n not in ORD else n+' Schedule','new',where,quote)
        last=None; wholeop=False; lo=None; anchored=False
        for k,v,anc,whole in got:
            if k=='schedule':
                if anc: 
                    if not re.search(r'SCHEDULE',body): s.add(p,'other','text after '+v,'new',where,quote)
                else: s.add(p,'schedules',v,('replaced' if ins and body else 'deleted') if whole and dele|ins else 'amended',where,quote)
            elif k=='section':
                if anc and not whole: anchored=True; lo=lo or v[0]; last=v[1] or v[0]; continue
                for x in s.expand(p,*v):
                    s.add(p,'sections',x,('replaced' if ins and body or re.search('replac',lf.text) else 'deleted' if dele else 'amended') if whole else 'renumbered' if renum and re.search(r'renumber\w* (?:the )?section',full) else 'amended',where,quote)
                if whole: wholeop=True; lo=lo or v[0]; last=v[1] or v[0]
            elif k=='heading': s.add(p,'other',f'{v[0]} {v[1]}'+(f' of Part {v[3]}' if v[3] else '')+' heading','deleted' if whole and dele and not ins else 'amended',where,quote)
            elif k=='part':
                nm=f'{v[0]} {v[1]}'+(f' to {v[2]}' if v[2] else '')+(f' of Part {v[3]}' if v[3] else ''); inside=s.inpart(p,v)
                if whole:
                    s.add(p,'other',nm,'replaced' if ins and body else 'deleted',where,quote)
                    if not inside: log('empty part',s.id+' '+where,nm+' | '+full)
                    for x in inside: s.add(p,'sections',x,'replaced' if ins and body else 'deleted',where,quote)
                    if ins and body and inside:
                        for x in newsecs(body,None,s.nexts(p,inside[-1])):
                            if x not in inside and order(x)>=floor(body,s.keysof(p),inside[0]): s.add(p,'sections',x,'new',where,quote)
                elif anc:
                    ks=newsecs(body,inside[-1] if inside and 'after' in lf.text else None,s.nexts(p,inside[-1]) if inside else None)
                    if not inside and not ks: log('new part unplaced',s.id+' '+where,full+' || '+body[:150])
                    s.add(p,'other',(re.match(r'\s*((?:PART|Division|DIVISION|Subdivision) \(?\w+\)?)',body) or [0,'text after '+nm])[1],'new',where,quote)
                    for x in ks: s.add(p,'sections',x,'new',where,quote)
                else:
                    s.add(p,'other',nm,'amended',where,quote); 
                    if not re.search(r'heading',full): log('part only',s.id+' '+where,full)
            else:
                if anc: anchored=True; lo=(s.keysof(p) or ['0'])[-1]; last=lo
                else: s.add(p,'other',v,'amended',where,quote)
        if anchored and re.search(r'heading',lf.text if body else lf.text+s.head) and not re.search(r'^\s*(?:PART|Part|Div|DIV|Sub)',body): s.add(p,'other',f'heading before section {lo}','new' if ins else 'deleted',where,quote)
        if ins and body and (bm:=re.match(r'\s*PART (\w+)\b',body)):
            for x in re.finditer(r'(?:^|\n)\s*PART (\w+)\b(.*?)(?=\n\s*PART \w|\Z)',body,re.S):
                ks=newsecs(x.group(2),None,None)
                if ks: PARTNEW[(p if isinstance(p,str) else p.id,'Part',x.group(1))]=ks
        if (anchored or wholeop) and ins and body:
            before=anchored and re.search(r'before section',lf.text) is not None
            prev=[k for k in s.keysof(p) if order(k)<order(lo)]
            ks=newsecs(body,prev[-1] if prev else None,lo,s.hint) if before and not wholeop else newsecs(body,None if wholeop else last,s.nexts(p,last),s.hint)
            if wholeop: ks=[x for x in ks if order(x)>=floor(body,s.keysof(p),lo)]
            if before: ks=[x for x in ks if x in s.hint or order(x)<order(lo) or order(x)[0]==order(lo)[0] and x!=lo]
            repl={x for k,v,a,w in got if k=='section' and w for x in s.expand(p,*v)}
            for x in ks:
                if x not in repl: s.add(p,'sections',x,'new',where,quote)
            if anchored and not ks:
                hd=re.match(r'\s*((?:PART|Part|Division|DIVISION|Subdivision) \(?\w+\)?)',body)
                if hd: s.add(p,'other',hd.group(1)+' heading','new',where,quote)
                elif not re.search('SCHEDULE',body) and 'heading' not in lf.text: log('no new number',s.id+' '+where,full+' || '+body[:200])
    def table(s):
        """'The provisions specified in the first column of the Schedule are amended ...': the Schedule lists Acts and sections."""
        for num,files,mk,q in s.units:
            if not re.search(r'first column of the Schedule[^.]{0,80}(?:is|are) amended|first column of the Schedule[^.]*(?:delete|replace)',mk): continue
            for n2,f2,m2,q2 in s.units:
                if n2!='schedule': continue
                p=s.alias.get('principal Act'); acts=s.names.find(m2,s.id[:8]); rs=list(REF.finditer(m2)); rows=[r for r in rs if m2[r.start()].isupper()]
                sch=[m for m in SCHED.finditer(m2) if m.start()>m2.find('column') and re.search(r'(?:\d{4}|\(\w\)) $',m2[:m.start()])]
                for m in sorted(rows+sch,key=lambda m:m.start()):
                    if m.start()<m2.find('column'): continue
                    own=[x for x in acts if x[1]<=m.start() and re.search(r'\d\.\s$',m2[:x[0]])]
                    a=own[-1][2] if own else p
                    if not a: log('no act',s.id+' schedule',m2[m.start():m.start()+80]); continue
                    line=clip(unmask(re.split(r'\n',m2[m.start():])[0],q2),120)
                    if m in sch: s.add(a,'schedules',m.group(0).strip(),'amended',num,line); continue
                    for x,y,_ in reflist(m2,m.end())[0]:
                        for k in s.expand(a,x,y): s.add(a,'sections',k,'amended',num,line)
def provs(t):
    """'2(b), (c) and (d), 5, 13(d) to (f)' as paths: [(('2','b'),None), ...]; a range gives (first, last)."""
    out=[]; cur=[]; i=0; to=False
    for m in re.finditer(rf'(to)\b|({NUM}(?!\w))((?:{PAR})*)|((?:{PAR})+)|(Part|Schedule|except)',t):
        if m.group(1): to=True; continue
        if m.group(5): break
        lab=re.findall(r'\((\w+)\)',m.group(3) or m.group(4) or '')
        if m.group(2): new=[m.group(2)]+lab
        else:
            ty=lambda x:0 if x[0].isdigit() else 2 if x.isupper() else 1
            j=next((n for n in range(1,len(cur)) if ty(cur[n])==ty(lab[0])),len(cur) if len(cur)==1 else len(cur)); new=cur[:j]+lab
        if to and out: out[-1]=(out[-1][0],tuple(new))
        else: out.append((tuple(new),None))
        cur=new; to=False
    return out
def covers(a,b,where):
    w=re.findall(r'\w+',re.sub(r' para \w+','',where))
    if not b: return tuple(w[:len(a)])==a
    n=len(a)
    if len(w)<n or tuple(w[:n-1])!=a[:-1]: return False
    k=(lambda x:order(x) if x[0].isdigit() else (0,x)); return k(a[-1])<=k(w[n-1])<=k(b[-1])
def flat(t): return re.sub(r'\W+','',t).lower()
def clip(t,n=260):
    t=t.strip()
    if len(t)<=n: return t
    return t[:n].rsplit(' ',1)[0]+' …'
# ---------------------------------------------------------------- what the main text already holds
SKIP={'copyright-act',  # Acts of 2021 that name it change the repealed Copyright Act 1987, not our Copyright Act 2021
      'constitution-of-the-republic-of-singapore'}  # our copy is a later print, with the changes of 2020 and 2021 in it
HISTORY={}
def history(pid):
    """{(year, number of the amending Act): what its Commencement line says} from the Act's Legislative History."""
    if pid not in HISTORY:
        t=re.split(r'\bAbbreviations C\.P\.',re.sub(r'\s+',' ',read(f'{ROOT}/acts/{pid}/legislative-history.md')))[0]; h=HISTORY[pid]={}
        for e in re.split(r'(?=\b\d{1,3}\. Act \d+ of \d{4}\b)',t):
            m=re.match(r'\d+\. Act (\d+) of (\d{4})\b',e)
            if m: h[(int(m.group(2)),int(m.group(1)))]=e.split('Commencement :',1)[1].strip() if 'Commencement :' in e else ''
    return HISTORY[pid]
def printed(act,pid,where):
    """True if the main text of Act pid already has the change made by provision `where` of an Act of 2020 or 2021."""
    if '/' in pid: return False
    line=history(pid).get((int(act[:4]),int(act[5:8])))
    if line is None: return False
    w=tuple(re.findall(r'\w+',re.sub(r' para \w+','',where)))
    hit=lambda ps: any(covers(a,b,where) or not b and a[:len(w)]==w for a,b in ps)
    for c in re.split(r'\d{1,2} [A-Z][a-z]+ \d{4}',line)[1:]:
        c=c.strip(); body,_,out=c.partition('except')
        if 'section' not in c.lower() and 'paragraph' not in c: return True
        if out and not hit(provs(out)): return True
        if not out and (hit(provs(body)) or where.startswith('schedule') and 'Schedule' in body): return True
    return False
NEWALL=collections.defaultdict(set)
PARTNEW={}  # (Act, 'Part', number) -> sections, for Parts put in after our copy of the Act was made
def build():
    idx=load(); names=Names(idx); res=collections.defaultdict(list)
    for y in(2019,2020,2021):  # only to learn which sections a not yet printed Part holds
        for d in sorted(glob.glob(f'{ROOT}/acts-as-passed/{y}/*')):
            if 'mend' in d: Amender(d,names).run()
    LOG.clear(); NEWALL.clear()
    for y in(*EARLIER,*YEARS):
        for d in sorted(glob.glob(f'{ROOT}/acts-as-passed/{y}/*')):
            a=Amender(d,names)
            for pid,e in a.run().items():
                if y in EARLIER:
                    if pid in SKIP: continue
                    left=lambda rs:[dict(r,waiting=True) for r in rs if not printed(a.id,pid,r['by'])]
                    for g in('sections','schedules','other'): e[g]=collections.OrderedDict((k,l) for k,v in e[g].items() if (l:=left(v)))
                    e['repeals']=(left([e['repeals']]) or [None])[0] if e['repeals'] else None
                    if not(e['sections'] or e['schedules'] or e['other'] or e['repeals']): continue
                rec=dict(act=a.id,name=a.name,sections=sorted(e['sections'],key=order),repeals=bool(e['repeals']))
                if e['repeals']: rec['repeal']=e['repeals']
                if pid in a.renamed: rec['renamed_to']=a.renamed[pid]
                rec['schedules']=list(e['schedules']); rec['other']=list(e['other'])
                rec['commencement']=sorted({r['commencement'] for g in('sections','schedules','other') for v in e[g].values() for r in v}|({e['repeals']['commencement']} if e['repeals'] else set()))
                rec['changes']=[dict(section=k,**r) for k in rec['sections'] for r in e['sections'][k]]+[dict(schedule=k,**r) for k,v in e['schedules'].items() for r in v]+[dict(other=k,**r) for k,v in e['other'].items() for r in v]
                res[pid].append(rec)
            for pid,v in a.new.items(): NEWALL[pid]|=v if y in YEARS else {c['section'] for r in res.get(pid,[]) if r['act']==a.id for c in r['changes'] if 'section' in c}
    return idx,dict(sorted(res.items()))
if __name__=='__main__':
    idx,res=build(); byid={p.id:p for v in idx.values() for p in v}
    for pid,es in res.items():
        p=byid.get(pid)
        if not p: log('unknown act',es[0]['act'],pid); continue
        known=set(p.keys)
        for e in es:
            for c in e['changes']:
                if 'section' in c and c['how'] not in('new',) and c['section'] not in known|NEWALL[pid]: log('not in act',e['act']+' '+c['by'],pid+' s '+c['section']+' '+c['how']+' '+c['quote'])
    os.makedirs(os.path.dirname(OUT),exist_ok=True); json.dump(res,open(OUT,'w'),ensure_ascii=False,indent=1)
    if '--log' in sys.argv:
        with open(sys.argv[sys.argv.index('--log')+1],'w') as f:
            for l in LOG: f.write(' | '.join(l)+'\n')
    print(len(res),'Acts;',sum(len({s for e in v for s in e['sections']}) for v in res.values()),'sections;',sum(any(e['repeals'] for e in v) for v in res.values()),'repealed;',dict(collections.Counter(l[0] for l in LOG)))
