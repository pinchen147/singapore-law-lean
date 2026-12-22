"""Reads every Act into a tree of numbered provisions.

An Act is a list of Units (one per section, Article or Schedule). Each Unit has its text and a list of
Segments: which numbered provision each stretch of the text belongs to. A provision is named the way a
lawyer would cite it: `10(2)(a)`, `Sch1:7(2)`, `Sch2:Art5(1)`, `Part3Div2`.
Usage: SG_LAW=path/to/singapore-law; imported by resolve.py."""
import os,re,glob,hashlib,collections
ROOT=os.environ.get('SG_LAW','lex')
ORD=('first second third fourth fifth sixth seventh eighth ninth tenth eleventh twelfth thirteenth fourteenth '
     'fifteenth sixteenth seventeenth eighteenth nineteenth twentieth').split()
ROMAN={r:i for i,r in enumerate('i ii iii iv v vi vii viii ix x xi xii xiii xiv xv xvi xvii xviii xix xx xxi xxii xxiii xxiv xxv xxvi xxvii xxviii xxix xxx'.split(),1)}
GONE=re.compile(r'^\W*\[?\s*(Deleted|Repealed|Omitted|Spent)\b',re.I)

def nextalpha(a,b):
    """True if letter label b can directly follow letter label a: a→b, c→ca, ca→cb, cb→d, z→za."""
    if not a: return b=='a'
    if len(b)==1: return b==chr(ord(a[0])+1)
    return b[0]==a[0] or (b[0]==chr(ord(a[0])+1))

class Seen(dict):
    """A set that remembers the order things were added."""
    def add(s,x): s[x]=1
class Unit:
    """key: '10A' or 'Sch1'. text: cleaned text. segs: [(start, path)], path = tuple of labels below the unit."""
    def __init__(s,key,text,heading,ctx,file,longquotes=False):
        s.longquotes=longquotes; s.partial=False
        s.key=key; s.heading=heading; s.ctx=ctx; s.file=file; s.nodes=Seen(); s.gone=set(); s.gonewhy={}; s.live=set(); s.segs=[]; s.quotes=[]
        s.sch=key.startswith('Sch'); s.text=''; s.parts=[]; s.treaty=False
        s.build(text)
    def full(s,path): 
        k=s.key
        if s.sch and path: k+=':'
        return k+''.join(path)
    def at(s,pos):
        import bisect
        i=bisect.bisect_right([p for p,_ in s.segs],pos)-1
        return s.segs[i][1] if i>=0 else ()
    def quoted(s,pos):
        for a,b in s.quotes:
            if a<=pos<b: return (a,b)
    def blocks(s,t):
        t=re.sub(r'(?m)^(?:THE |(?:[A-Z-]+ ){1,2})SCHEDULE\s*[—–-]\s*continued\b[ .]*','',t)
        if s.sch: t=re.sub(r'(?<=[A-Z]{3}) (?=PART (?:\d|[IVX]+\b))','\n\n',t)
        out=[]
        for b in re.split(r'\n\s*\n|\n(?=\(\w{1,5}\)\s)',t):
            b=re.sub(r'\s+',' ',b).strip()
            if not b: continue
            # a line break inside a sentence: "subsections (1) and" / "(2) of that section"
            if out and re.match(r'\(\w{1,5}\)',b) and re.search(
                r'(?:\b(?:sub-?)?(?:section|paragraph|clause|article)s?|\d[A-Z]*(?:\(\w+\))*,|\(\w{1,5}\),|\(\w{1,5}\) (?:and|or|to)|\d[A-Z]* (?:and|or|to)|\bunder|\bof)$',out[-1],re.I) \
               and not re.search(r'[;.] (?:and|or)$',out[-1]):
                out[-1]+=' '+b; continue
            out.append(b)
        # labels printed inside a line: "The Authority may — (a) do; or (b) not do"
        fin=[]
        for b in out:
            b=re.sub(r'(—|:) (?=\((?:a|i|A|1)\) )','\\1\n',b)
            if '\n' in b or re.match(r'\(\w{1,5}\)',b): b=re.sub(r'(;|; and|; or|;” and|;” or) (?=\([a-z]{1,4}\) )','\\1\n',b)
            if s.sch: b=re.sub(r'(?<=[A-Za-z)”]) (?=1\.(?:—\(1\)| )[A-Z“(])','\n',b); b=re.sub(r'(?<=[.”;)]) (?=\d+[A-Z]*\.(?:—\(1\)| )[A-Z“])','\n',b)
            fin+= [x for x in b.split('\n') if x]
        return fin
    def build(s,t):
        if s.sch: # a PART heading that the PDF reader left in the middle of a line
            for m in re.finditer(r'(?<!TO )(?<!OF )(?<!IN )(?<!UNDER )(?<!AND )(?<!FOR )(?<!BY )\bPART (\d+[A-Z]?)\b(?! (?:of|OF|AND|PROVISION))',t): s.nodes.add(('Part'+m.group(1),))
        art=''; item=''; lev={}; depth=0; qstart=0; pos=0; prev=''; buf=[]; alt=False
        def path():
            return tuple(x for x in ([art] if art else [])+([item] if item else [])+[f'({lev[k]})' for k in sorted(lev)])
        for b in s.blocks(t):
            inq=depth>0
            body=b
            if not inq:
                if s.sch:
                    m=re.match(r'(?:ARTICLE|Article)\s+(\d+[A-Za-z]{0,2}|[IVXL]+)\b(?!\s*(?:of|and|,|\())',b)
                    if m and len(b)<160: art='Art'+m.group(1).upper(); item=''; lev={}; s.treaty=True; s.nodes.add(path())
                    m=re.match(r'(PART|Part|DIVISION|Division|CHAPTER|Chapter)\s+(\d+[A-Z]*|[IVXL]+)\b(?!\s*(?:of|and|,|\())',b)
                    if m and (len(b)<200 or re.match(r' [A-Z]{2}',b[m.end():])):
                        k=m.group(1).title()[:4]+m.group(2)
                        if k.startswith('Part'): s.parts=[k]; s.nodes.add((k,))
                        else: s.nodes.add((k,)); s.nodes.add(tuple(s.parts[-1:]+[k]))
                        if not s.treaty: art=''; item=''; lev={}
                    m=re.match(r'(\d+[A-Z]{0,2})(?:\.(?:—|\s|$)|\s(?=[A-Z]))(?!\d)',b)
                    if m and (b[m.end(1):m.end(1)+1]=='.' or art and m.group(1)==str(int(re.match(r'\d*',lev.get(1,'0')).group(0) or 0)+1)):
                        if art: lev={1:m.group(1)}; item=''
                        else: item=m.group(1); lev={}
                        s.nodes.add(path()); body=b[m.end():].strip()
                        if GONE.match(body): s.gone.add(path()); s.gonewhy[path()]=GONE.match(body).group(1).title()
                        elif body and not body.startswith('('): s.live.add(path())
                while True:
                    m=re.match(r'\((\d+[A-Z]{0,3}|[a-z]{1,5}|[A-Z]{1,4})\)(?:\s|$|(?=\())',body)
                    if not m: break
                    x=m.group(1); inner=body is not b or prev.endswith(('—',':'))
                    if x[0].isdigit(): l=1
                    elif x.isupper():
                        l=5 if x in('I','II','III','IV','V','VI') and lev.get(4) and not (x=='I' and lev[4]=='H') and not(x=='V' and lev[4]=='U') and (x=='I' or lev.get(5)) else 5 if len(x)==2 and lev.get(4)==x[0] and x[1]>='A' and (prev.endswith('—') and x[1]=='A' or lev.get(5) and lev[5][0]==x[0] and len(lev[5])==2) else 4
                    else:
                        base=re.match(r'(x{0,3}(?:ix|iv|v?i{0,3}))([a-z]?)$',x); r=ROMAN.get(x) or (base and base.group(2) and ROMAN.get(base.group(1)))
                        l=2; a=lev.get(2); c=lev.get(3)
                        if r:
                            if c:
                                cr=ROMAN.get(c) or ROMAN.get(c[:-1],0)
                                l=3 if cr<=r<=cr+2 or not nextalpha(a or '',x) else 2
                            elif x in ROMAN: l=2 if (a and nextalpha(a,x) and not prev.endswith('—')) else (3 if r<=2 or not nextalpha(a or '',x) else 2)
                            if len(x)==2 and a and x[0]==a[0] and not c: l=2
                        elif len(x)==2 and x[0]==x[1] and prev.endswith('—') and lev.get(3): l=5
                        elif len(x)==2 and x[0]==x[1] and lev.get(5) and nextalpha(lev[5][0],x[0]): l=5
                    for k in [k for k in lev if k>=l]: del lev[k]
                    if l<=2: alt=False
                    lev[l]=x; s.nodes.add(path())
                    # "(c) ...; / the employee may — / (i) ...": (i) can hang from (c) or from the subsection
                    if alt and 2 in lev: s.nodes.add(tuple(y for y in path() if y!=f'({lev[2]})'));
                    body=body[m.end():].strip()
                    if GONE.match(body): s.gone.add(path()); s.gonewhy[path()]=GONE.match(body).group(1).title()
                    elif body and not body.startswith('('): s.live.add(path())
                    prev='—' if body.startswith('(') else prev
            if not inq and (body is b and b[0]!='[' and lev and re.search('[—:]$',b) or 2 in lev and 3 not in lev and re.search(r', (?:is|are|must|may|shall|the|that|then|any|he|she|it|such)\b[^,;]*—$',body)): alt=True
            s.segs.append((pos,path()))
            for i,ch in enumerate(b):
                if ch=='“':
                    if depth==0: qstart=pos+i
                    depth+=1
                elif ch=='”' and depth: 
                    depth-=1
                    if depth==0: s.quotes.append((qstart,pos+i))
            # a quotation left open by the PDF reader must not swallow the rest of the provision
            if depth and re.search(r'”[;.,]*(?: and| or)?$',b): 
                depth=0; s.quotes.append((qstart,pos+len(b)))
            if depth and pos+len(b)-qstart>(400000 if s.longquotes else 12000): depth=0
            buf.append(b); pos+=len(b)+1; prev=b
        s.gone-=s.live # definitions share labels: "(b)" may be deleted in one and printed in the next
        s.text='\n'.join(buf)
        if depth: s.quotes.append((qstart,pos))

def key(n):
    m=re.match(r'0*(\d+)([a-z]*)$',n); return m.group(1)+m.group(2).upper()
def norm(n): return re.sub(r'[^a-z0-9]+',' ',re.sub(r'[’\']','',re.sub(r'\b(1[89]\d\d|20\d\d)\b','',n.lower()))).strip()

class Act:
    def __init__(s,path,passed=''):
        s.path=path; b=os.path.basename(path); s.passed=passed
        s.units=collections.OrderedDict(); s.nodes={}; s.gone={}; s.parts=Seen(); s.ranges=[]; h=hashlib.sha256(); s.lost=set()
        title=open(path+'/title.md').read()
        s.read_title(title,b)
        files=[f for f in sorted(glob.glob(path+'/*.md')) if not f.endswith(('legislative-history.md','/title.md','README.md'))]
        for f in files:
            t=open(f).read(); h.update(os.path.basename(f).encode()+b'\0'+t.encode()); n=os.path.basename(f)[:-3]
            head,_,body=t.partition('\n'); head=head.lstrip('# ').strip(); ctx=[]
            while True:
                m=re.match(r'\s*(Part|Chapter|Division|Subdivision|Heading):(.*)\n?',body)
                if not m: break
                ctx.append(m.group(2).strip()); body=body[m.end():]
            if re.match(r'(section|article)-',n): k=key(n.split('-',1)[1])
            elif n.startswith('schedule'):
                m=re.match(r'schedule(?:-x?0*(\d+))?(-b)?$',n); k='Sch'+(m.group(1) or '')
                if m.group(2) and k in s.units: s.units.pop(k); body=open(f.replace('-b.md','.md')).read().partition('\n')[2]+'\n\n'+body
            else: k='Text'
            s.scan_parts(ctx,body)
            # A Schedule the PDF reader left inside the last section
            m=re.search(r'(?m)^(THE|'+'|'.join(o.upper() for o in ORD)+r') SCHEDULE\b',body) if k[0].isdigit() else None
            if m:
                o=m.group(1).lower(); sk='Sch'+(str(ORD.index(o)+1) if o!='the' else '')
                s.add(sk,body[m.start():],m.group(0),ctx,n); s.units[sk].partial='continued' in body[m.start():m.start()+60]; body=body[:m.start()]
            # A Schedule with no file of its own, left inside the file of the one before it
            for m in re.finditer(r'(?m)^('+'|'.join(o.upper() for o in ORD)+r') SCHEDULE$',body) if k.startswith('Sch') and k!='Sch' else ():
                no=ORD.index(m.group(1).lower())+1
                if no==int(k[3:])+1 and not glob.glob(f'{path}/schedule-*{no:02d}*.md'):
                    s.add(k,body[:m.start()],head,ctx,n); k,head,body=f'Sch{no}',m.group(0),body[m.end():]; break
            s.add(k,body,head,ctx,n)
        s.sha=h.hexdigest(); s.nfiles=len(files)
        s.sections=sum(1 for k in s.units if k[0].isdigit())
        for p in s.parts: s.nodes[p]=None
    def read_title(s,t,b):
        folder=re.sub(r'^\d+-','',b)
        m=re.search(r'(?ms)^((?:[A-Z][^a-z\n]*\n){0,4}?[^a-z\n]*\b(?:ACT|CODE|CHARTER|CONSTITUTION|AGREEMENT|ORDINANCE|SINGAPORE)\b[^a-z\n]*)$',re.sub(r'^.*?(?:REPUBLIC OF SINGAPORE|assented\s*\n?to by[^\n]*)\n','',t,count=1,flags=re.S))
        name=re.sub(r'\s+',' ',m.group(1)).strip() if m else folder
        words=folder.split('-')
        full=re.search(r'\W+'.join(re.escape(w[:-1])+r'[’\']?s?' if w.endswith('s') else re.escape(w) for w in words)+r'\W{1,3}(\d{4})\b',re.sub(r'\s+',' ',t),re.I)
        y=re.findall(r'\b(1[89]\d\d|20\d\d)\b',name); s.year=full.group(1) if full else y[-1] if y else (s.passed[:4] if s.passed else '')
        if full: name=re.sub(r'\s+',' ',full.group(0)); m=full
        small={'of','and','the','for','to','in','from','by','on','against','at','with'}
        s.id=folder+(f'-{s.passed[:4]}' if s.passed else ''); s.title=name
        nice=' '.join(w if i and w in small else w.capitalize() for i,w in enumerate(words))
        s.name=smart(name) if m and norm(name).replace(' ','')[:40]==norm(folder.replace('-',' ')).replace(' ','')[:40] else nice+(f' {s.year}' if s.year else '')
        ed=re.search(r'(\d{4}) REVISED EDITION',t); s.edition=f'{ed.group(1)} Revised Edition' if ed else (f'Act {int(b[:3])} of {s.passed}' if s.passed else '')
        if folder.startswith('constitution-of'): s.year=''; s.name='Constitution of the Republic of Singapore'
        lt=re.search(r'(?m)^(?:An Act|A Bill|An Ordinance)\b.*',t); s.long=lt.group(0) if lt else ''
        s.lean=''.join(w[:1].upper()+w[1:] for w in re.sub(r'[^a-z0-9-]','',s.id).split('-'))
    def scan_parts(s,ctx,body):
        part=''
        for c in ctx+[l for l in body.split('\n') if len(l)<200 and re.match(r'(?:PART|Part|Chapter|CHAPTER|Division|DIVISION|Subdivision|SUBDIVISION)\b',l)]:
            inctx=c in ctx or c.startswith('PART')
            for m in re.finditer(r'\b(PART|Part|Chapter|CHAPTER|Division|DIVISION|Subdivision|SUBDIVISION)\s+(\(?(?:\d+[A-Z]{0,2}|[IVXL]+[A-Z]?)\)?)(?=\s|$|\.)',c):
                if not (m.start()==0 or inctx and re.match(r' ?(?:—|–|-|[A-Z]{3})',c[m.end():]) ): continue
                w=m.group(1).lower(); n=m.group(2).strip('()')
                if w=='part': part='Part'+n; s.parts.add(part); s.curdiv=''; s.lastpart=part
                elif w=='division': s.curdiv='Div'+n; s.parts.add(getattr(s,'lastpart','')+s.curdiv)
                elif w=='chapter': s.parts.add('Chap'+n); s.parts.add(getattr(s,'lastpart','')+'Chap'+n)
                else: s.parts.add(getattr(s,'lastpart','')+getattr(s,'curdiv','')+'Sub'+n)
        s._ctxnow=(getattr(s,'lastpart',''),getattr(s,'curdiv',''))
    def add(s,k,body,head,ctx,n):
        u=Unit(k,body,head,ctx,n,bool(s.passed)); u.part=s._ctxnow; s.units[k]=u; s.nodes[k]=k
        if len(u.text)<400 and GONE.match(u.text): s.gone[k]=GONE.match(u.text).group(1).title()
        m=re.match(r'\W*to (\d+)[A-Z]*\. \[(Deleted|Repealed|Omitted|Spent)',head)
        if m and k[0].isdigit(): s.ranges.append((int(re.match(r'\d+',k).group()),int(m.group(1)),m.group(2)))
        if GONE.match(head): s.gone[k]=GONE.match(head).group(1).title()
        for p in u.nodes: s.nodes[u.full(p)]=k
        for p in u.gone: s.gone[u.full(p)]=u.gonewhy.get(p,'Deleted')
def smart(n):
    small={'of','and','the','for','to','in','from','by','on','against','at','with'}
    ws=n.lower().split()
    return ' '.join(w if i and w in small else re.sub(r'(^|[(\-—])([a-z])',lambda m:m.group(1)+m.group(2).upper(),w) for i,w in enumerate(ws)).replace('Iseas','ISEAS').replace('Fy ','FY ')

def principal(a):
    """New principal Acts: everything passed from 2022 whose long title does not start by amending other Acts."""
    return not re.match(r'An Act to (?:further )?(?:amend|make (?:related )?amendments)\b',a.long) and 'amendment' not in a.id
def load():
    A=collections.OrderedDict()
    for p in sorted(glob.glob(ROOT+'/acts/*')):
        a=Act(p); A[a.id]=a
    am=[]
    for p in sorted(glob.glob(ROOT+'/acts-as-passed/202[2-6]/*')):
        a=Act(p,p.split('/')[-2]); (A.__setitem__(a.id,a) if principal(a) else am.append(a))
    return A,am
if __name__=='__main__':
    A,am=load(); print(len(A),'Acts;',sum(a.sections for a in A.values()),'sections;',sum(len(a.nodes) for a in A.values()),'provisions;',sum(len(a.gone) for a in A.values()),'deleted;',len(am),'amending')
    for a in A.values():
        if a.passed: print(a.id,'|',a.name,'|',a.edition,'|',a.long[:90])
    for a in A.values():
        if not a.passed and (not a.year or not a.edition): print('no year/edition',a.id,a.name,a.edition)
