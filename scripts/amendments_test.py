"""Tests data/amendments.json against the amending Acts.

    python3 scripts/amendments_test.py                  every automatic check, over everything
    python3 scripts/amendments_test.py forward 40 SEED  40 amending provisions at random, with what we recorded, to read
    python3 scripts/amendments_test.py hard 40 SEED     the same, only provisions that do more than change one section
    python3 scripts/amendments_test.py back 40 SEED     40 recorded changes at random, with the source, to read

The automatic checks do not use the parser's own reading of a provision:
  headings   'New sections 28A and 28B' in the source heading must appear in the output for that provision
  words      words the source deletes from a section must be printed in that section, in our copy of the Act or in an
             earlier insertion (this catches the wrong Act and the wrong section)
  quotes     every quotation we give must be in the source, word for word
  printed    every '63C.—(1)' printed in inserted words must be in the output
  gaps       new sections from one provision that skip a letter (63A, 63B, 63D)
  silent     provisions that hold amending words but gave us nothing
  waiting    for Acts of 2020 and 2021, which we list only where the main text lacks the change: a section they add must
             not be in the main text already
Provisions of 2020 and 2021 that the main text already holds are left out of all the checks.
"""
import sys,os,re,json,glob,random,collections
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
import amendments as A
from law import ROOT,key
D=json.load(open(A.OUT))
flat=A.flat
def top(by): return re.match(r'schedule[-\w]*|\d+[A-Z]*',by).group(0)
BY=collections.defaultdict(list)
for pid,es in D.items():
    for e in es:
        for c in e['changes']: BY[(e['act'],top(c['by']))].append((pid,c))
        if e['repeals']: BY[(e['act'],top(e['repeal']['by']))].append((pid,dict(e['repeal'],repealed='whole Act')))
def started():
    """Provisions of 2020 and 2021 that we did not list because the main text has them, or because they are in A.SKIP."""
    names=A.Names(A.load()); out=set()
    for y in A.EARLIER:
        for d in sorted(glob.glob(f'{ROOT}/acts-as-passed/{y}/*')):
            a=A.Amender(d,names)
            for pid,e in a.run().items():
                for r in [r for g in('sections','schedules','other') for v in e[g].values() for r in v]+([e['repeals']] if e['repeals'] else []):
                    if pid in A.SKIP or A.printed(a.id,pid,r['by']): out.add((a.id,top(r['by'])))
    return out-set(BY)
STARTED=started()
def source():
    for y in (*A.EARLIER,*A.YEARS):
        for d in sorted(glob.glob(f'{ROOT}/acts-as-passed/{y}/*')):
            for num,files,mk,q in A.units(d):
                if (f'{y}/{os.path.basename(d)}',num) not in STARTED: yield f'{y}/{os.path.basename(d)}',num,files,mk,q
VERB=re.compile(r'\b(?:is|are) (?:further )?(?:amended|repealed)\b|(?:^|[,(—)]\s*|\band )(?:delete|replace|insert|Repeal|renumber|rename) |renumber',re.M)
def amending(num,mk):
    b=re.sub(r'^#.*\n','',mk)
    return bool(re.search(r'\b(?:[Ii]n the .{3,200}?(?:Act|Code|Charter|Constitution|principal|[A-Z]{2,})|[Aa]ct|Code|Charter|Constitution)\b',b)) and bool(VERB.search(b)) and not (num=='1')
def auto():
    n=collections.Counter(); bad=collections.defaultdict(list)
    texts={}
    def sect(pid,s):
        if pid not in texts:
            p=f'{ROOT}/acts/{pid}' if '/' not in pid else f'{ROOT}/acts-as-passed/{pid}'
            texts[pid]={key(os.path.basename(f)[:-3].split('-',1)[1]):flat(open(f).read()) for f in glob.glob(p+'/*.md') if re.search(r'/(section|article)-0*\d+[a-z]*\.md$',f)}
        return texts[pid].get(s)
    whole={}
    for act,num,files,mk,q in source():
        k=(act,num)
        if amending(num,mk):
            n['provisions']+=1
            got={c.get('section') for _,c in BY[k]}
            for i in map(int,re.findall(r'⟦(\d+)⟧',mk)):
                x=re.split(r'(?:^|\n)\s*(?:THE |[A-Z]+ )?SCHEDULES?\b',q[i])[0]
                for z in re.findall(r'(?<![\w(])(\d{1,3}[A-Z]*)\.—\(1\)',x):
                    n['printed']+=1
                    if z not in got and not re.search(r'Schedule',re.sub(r'\([^)]*\)','',mk.split(f'⟦{i}⟧')[0][-300:].rsplit('⟧',1)[-1])): bad['printed'].append((k,z))
            if not BY[k] and act not in whole: bad['silent'].append((k,mk[:260].replace('\n',' ')))
        h=mk.split('\n',1)[0]
        if h.startswith('#') and re.search(r'(?:Amendment|New|Repeal|Replacement|Deletion|enactment)\b.*\b(?:section|Article)s? \d',h) and num!='1' and VERB.search(mk):
            t=re.sub(r'^# \w+\. ','',h); n['headings']+=1; got={c.get('section') for _,c in BY[k]}
            for m in A.REF.finditer(t):
                for a,b,_ in A.reflist(t,m.end())[0]:
                    for x in (a,b):
                        if x and x not in got and not any(c.get('cited_as')==x for _,c in BY[k]): bad['headings'].append((k,x,t,sorted(z for z in got if z)))
    src={}
    for pid,es in D.items():
        for e in es:
            if e['act'] not in src: src[e['act']]=flat(''.join(open(f).read() for f in sorted(glob.glob(f"{ROOT}/acts-as-passed/{e['act']}/*.md"))))
            for c in e['changes']+([e['repeal']] if e['repeals'] else []):
                n['quotes']+=1
                if flat(c['quote'].rstrip(' …')) not in src[e['act']]: bad['quotes'].append((e['act'],c['by'],c['quote'][:150]))
    ins=collections.defaultdict(str)
    old=flat(''.join(open(f).read() for y in range(2015,2022) for f in sorted(glob.glob(f'{ROOT}/acts-as-passed/{y}/*/*.md'))))
    for pid,es in D.items():
        for e in es:
            for c in e['changes']:
                if c.get('waiting') and c.get('how')=='new' and 'section' in c:
                    n['waiting']+=1
                    if sect(pid,c['section']) is not None: bad['waiting'].append((pid,c['section'],e['act'],c['by'],c['quote'][:140]))
                if c.get('how')!='amended' or 'section' not in c: continue
                m=re.search(r'(?:delete|replace|after|before|deleting (?:the )?words?|deleting)\s+“([^“”]{4,200})”',c['quote'])
                t=sect(pid,c['section'])
                if not m or t is None or re.search(r'following provisions',c['quote']): continue
                n['words']+=1
                w=flat(m.group(1))
                if w not in t: bad['words in an Act passed 2015 to 2021, not yet in our copy' if w in old and w not in ins[pid] else 'words' if w not in ins[pid] and w not in flat(' '.join(x['quote'] for x in e['changes'] if x is not c and x['by']<c['by'])) else 'words (inserted by an Act in the period)'].append((pid,c['section'],e['act'],c['by'],c['quote'][:140]))
            ins[pid]+=src[e['act']]
    for k,v in BY.items():
        for pid in {p for p,_ in v}:
            new=sorted({c['section'] for p,c in v if p==pid and c.get('section') and c['how']=='new'},key=A.order); n['new runs']+=1
            for a,b in zip(new,new[1:]):
                (x,y),(z,w)=A.order(a),A.order(b)
                if (x==z and len(y)==len(w)>0 and y[:-1]==w[:-1] and ord(w[-1])-ord(y[-1])>1) or (y==w=='' and z-x>1): bad['gaps'].append((k,pid,a,b))
    print('checked',dict(n)); print('failed',{k:len(v) for k,v in bad.items()})
    for k,v in bad.items():
        if '-v' in sys.argv:
            print('##',k)
            for x in v: print('  ',x)
PLAIN=re.compile(r'# \w+\. (?:(?:Amendment|Deletion|Replacement) of|New) section \w+\n')
def forward(n,seed,hard=False):
    """hard: leaves out provisions that touch one section of one Act, which are most of them and the easiest."""
    pool=[(a,num,mk,q) for a,num,f,mk,q in source() if amending(num,mk) and not(hard and PLAIN.match(mk))]; print(len(pool),'to draw from'); random.Random(seed).shuffle(pool)
    for i,(a,num,mk,q) in enumerate(pool[:n],1):
        def cut(m):
            x=q[int(m.group(1))]; nums=' '.join(re.findall(r'\s(\d+[A-Z]*)\.(?=—|\s+[A-Z(])',x)); return '“'+(x if len(x)<45 else x[:30]+'… {'+nums[:200]+'}')+'”'
        got={}
        for p,c in BY[(a,num)]: got.setdefault((p,c['how']),{})[c.get('section') or c.get('schedule') or c.get('other') or 'WHOLE ACT']=1
        print(f'--- {i}. {a} s {num}\n'+re.sub(r'\n+',' ',re.sub(r'⟦(\d+)⟧',cut,mk))[:1800]+'\n ==> '+(' ; '.join(f'{k[0]} {k[1]}: {", ".join(v)}' for k,v in got.items()) or 'NOTHING'))
def back(n,seed):
    pool=[(p,c,e['act']) for p,es in D.items() for e in es for c in e['changes']+([dict(e['repeal'],repealed='whole Act')] if e['repeals'] else [])]; random.Random(seed).shuffle(pool)
    U=collections.defaultdict(list)
    for a,num,f,mk,q in source(): U[(a,num)].append((mk,q))
    for i,(p,c,a) in enumerate(pool[:n],1):
        mk,q=U[(a,top(c['by']))][0]; body=re.sub(r'\n+','\n',mk); lab=re.findall(r'\(\w+\)',c['by']); 
        print(f"--- {i}. {p} | {c.get('section') or c.get('schedule') or c.get('other') or c.get('repealed')} | {c['how']} by {a} s {c['by']} | from {c['commencement']}\n   quote: {c['quote'][:230]}\n   source: {A.unmask(body,q)[:330] if not lab else body[:260]}".replace('\n\n','\n'))
if __name__=='__main__':
    a=[x for x in sys.argv[1:] if x!='-v']
    if not a: auto()
    else: {'forward':forward,'hard':lambda n,s:forward(n,s,True),'back':back}[a[0]](int(a[1]),int(a[2]))
