"""Finds every cross-reference in every Act and says which provision it points at.

Each reference gets a status:
  ok        the target is in the table of this Act (or of another Act in the collection)
  missing   the target Act is known, and has no such provision   (class says why, when the text shows it)
  outside   the target is something this collection does not hold (class says what)
  unclear   the words do not settle what is meant                (class says why)
Usage: SG_LAW=... python3 scripts/resolve.py out.jsonl"""
import re,sys,json,collections
from structure import load,norm,ORD,ROMAN,nextalpha

LAB=r'\((?:\d+[A-Z]{0,3}|[a-z]{1,5}|[A-Z]{1,4})\)'
NUM=r'\d+[A-Z]{0,4}(?![a-z0-9])'
UNIT={'section':'sec','article':'art','subsection':'sub','clause':'cl','paragraph':'para','sub-paragraph':'spara','subparagraph':'spara','part':'part','division':'div','subdivision':'subdiv','chapter':'chap'}
HEAD=re.compile(r'\b((?:[Ss]ub-?)?(?:[Ss]ection|[Pp]aragraph)|[Aa]rticle|[Cc]lause|Part|Division|Subdivision|Chapter)(s?) (?=(?:'+NUM+r'|[IVXL]+\b|'+LAB+r'))')
ORDS='|'.join(o.capitalize() for o in ORD)
SCHED=re.compile(r'\b((?:'+ORDS+r')(?:(?:, | and | or |, and |, or | to )(?:the )?(?:'+ORDS+r'))*) Schedules?\b(?! Act)|\b(the|The|this) (Schedule)\b(?! of (?!this|that|the ))')
SUBS=re.compile(r'\b([Rr]egulations?|[Rr]ules?|[Bb]y-laws?|Orders?) ('+NUM+r')((?:'+LAB+r')*)')
CONN=re.compile(r'(?:,? (?:and|or|to|and/or)|,(?: and| or)?|;)(?: (?:in|under|of|by|with))? ?')
NOTNUM=re.compile(r'\s?(?:days?|months?|years?|hours?|weeks?|minutes|working|calendar|consecutive|per\b|%|metres|kilo|centi|milli|persons?|members?|or more|of the (?:members|persons|directors)|January|February|March|April|May|June|July|August|September|October|November|December|times|copies|,\d{3}\b|\.\d|/|–\d|other|different|separate|such|clear|decimal|square|cents|dollars|cm|mm|kg|m\b|MW|kV|knots|feet|of \d{4})')
KEY=r'(?:Act|Acts|Code|Ordinance|Ordinances|Enactment|Charter|Constitution|Convention|Conventions|Agreement|Treaty|Protocol|Regulations|Rules|Order|Orders|Statute|Model Law|Covenant|Directive|Articles of Agreement|Regulation|Arrangement|Proclamation|Annex|Standard|Listing Manual|By-laws|Notification|Scheme|Constitutional Documents|Measure|Statutes)'
W=r"(?:[A-Z0-9(“‘][\w’'‑\-–—./&]*[)”’]?,?|\((?:[^()]|\([^()]*\))*\),?|of|and|for|the|in|on|from|to|by|with|against|at|or|etc\.,?|—)"
INST=re.compile(r'(?:the |The |any |an? |of |to )?((?:'+W+r' ){0,24}?(?:[(“]?'+KEY+r'))(?![\w])')
AFTER=re.compile(r'(?:,? ?(\d{4}))?((?: ?\((?:Cap|Chapter|Act|Ordinance|c\.|No|Order|S |G\.N|R )[^()]*(?:\([^()]*\)[^()]*)*\)))?((?: \d{4})?)(?: (?:of|\(?of) (?:the )?([A-Z][A-Za-z ]+?)(?=[,.;)—]| (?:as|or|and|in|is|for|to|on|if|by|which|under|\())|)(?: \(([A-Z][a-z]+(?: [A-Z][a-z]+)*)\))?')
HISTB=re.compile(r'\((?:previously|formerly) [^()]{0,90}$|\b(?:repealed|former|previous|old|revoked|then existing|unamended|cancelled|deleted|pre-existing|Repealed|superseded|previously|formerly)\s+(?:the )?$')
HISTA=re.compile(r'^[^.;:“”]{0,150}?(?:\(as in(?! force on)(?! force from)\b|\(previously\b|\b(?:as|which (?:is|was|were)|that (?:is|was|were)|was|were|being)?\s?in force (?:immediately |just )?(?:before|prior|at any time before|on or before)|\bas in force (?:until|up to|during|at the time|as at)|\bas in force (?:on|from|at|immediately)|\b(?:immediately )?(?:before|prior to) (?:its|the|their) (?:repeal|amendment|deletion|re-enactment|substitution|commencement of)|\bas it (?:was|stood|read|had effect)|\brepealed by|\bdeleted by|\(repealed\)|\bas (?:then )?(?:in force|enacted) (?:before|immediately))')
SMALLWORD=re.compile(r'^(?:under|in|of|to|by|and|or|the|any|for|with|from|on|if|where|section|subsection|that|which|is|as|when|an?|must|may|this|See|see)$',re.I)

class Names:
    """Finds which Act a name means."""
    def __init__(s,A):
        s.by=collections.defaultdict(list); s.A=A
        for a in A.values(): s.by[norm(a.name.replace('‑','-'))].append(a)
        for a in A.values():
            f=norm(re.sub(r'-\d{4}$','',a.id).replace('-',' '))
            if a not in s.by[f]: s.by[f].append(a)
        c=A['constitution-of-the-republic-of-singapore']
        for n in ('constitution of the republic of singapore','constitution of singapore','singapore constitution','constitution'): s.by[n]=[c]
    def find(s,name,year,src):
        L=s.by.get(norm(name.replace('‑','-')))
        if not L: return None
        if year:
            for a in L:
                if a.year==year: return a
            return 'year' if all(a.year for a in L) else L[0]
        # an Act passed later is only known to Acts passed after it
        L=[a for a in L if not a.passed or (src.passed and a.passed<=src.passed)] or L
        return L[-1] if src.passed and L[-1].passed else L[0]

class Inst:
    setkind='amend'
    def __init__(s,start,end,text,act=None,why='',kind='',old=False): s.start,s.end,s.text,s.act,s.why,s.kind,s.old=start,end,text,act,why,kind,old

def instruments(t,names,src):
    """Every named Act, code, treaty or set of rules in the text, in order."""
    out=[]; pos=0
    for m in re.finditer(r'\b'+KEY+r'(?=[^\w]|$)',t):
        if out and m.end()<=out[-1].end: continue
        w=m.group(0)
        if w in('Order','Orders','Regulation','Standard','Scheme','Annex','Arrangement','Notification','Measure') and not re.match(r' \d{4}| \(',t[m.end():m.end()+8]): continue
        # walk left over the words of the name
        i=m.start(); lo=out[-1].end if out else 0; words=[]; j=i
        ls_=t.rfind('\n',0,i)+1; lo=max(lo,ls_)
        while j>lo:
            k=t.rfind(' ',max(lo,0),j-1)
            k=k+1 if k>=0 else lo
            w1=t[k:j].strip()
            if w1.endswith(')') and w1.count('(')<w1.count(')'):
                o=t.rfind('(',lo,k); 
                if o<0: break
                k=t.rfind(' ',lo,o)+1; w1=t[k:j].strip()
            if not w1 or w1[-1] in '.;:”' and not w1.endswith('etc.'): break
            c=w1.lstrip('(“‘')
            if not (c[:1].isupper() or c.rstrip(',') in('of','and','for','the','in','on','from','to','by','with','against','at','or','etc.','—','&','a')) : break
            if re.match(r'(?:'+LAB+r')$',w1) or re.fullmatch(r'\d.*',w1): break
            if w1[0] in '“‘': words.append((k,w1)); break
            words.append((k,w1)); j=k
            if len(words)>26: break
        # drop leading small words; try the longest known name first
        starts=[k for k,x in words if x.lstrip('(“‘')[:1].isupper()]
        yr=re.match(r',? ?(\d{4})\b(?!/)',t[m.end():m.end()+8]); year=yr.group(1) if yr else ''
        cap=re.match(r'(?: \d{4})?( ?\((?:Cap|Chapter|Act \d|Ordinance|c\.|No\.|Malaysia|M|U\.K|UK|India|United)[^()]*(?:\([^()]*\)[^()]*)*\))',t[m.end():m.end()+140])
        end=m.end()+(yr.end() if yr else 0); end=m.end()+cap.end() if cap else end
        frn=re.match(r' (?:of|\() ?(?:the )?((?:Commonwealth of )?(?:United Kingdom|Malaysia|Australia|India|England|Imperial Parliament|Hong Kong|New Zealand|Republic of India|Parliament of|State of|Johor|Canada|Brunei|Indonesia|United States|France|Germany|European|Federation of Malaya|Kelantan))',t[end:end+60])
        const=re.match(r' of (?:the Republic of )?Singapore(?: \d{4})?',t[end:end+40]) if w=='Constitution' else None
        if const: end+=const.end()
        old='Rev' in cap.group(1) if cap else False
        full=None; best=None
        for k in sorted(starts):
            n=t[k:m.end()].lstrip('(“‘')
            a=names.find(n,'' if (old or cap and not year) else year,src)
            if a: full=(k,n,a); break
        if not full and starts and ls_==min(starts) and ls_>1:
            z=t.rfind('\n',0,ls_-1)+1; head=re.sub(r'^(?:\d+[A-Z]*\. )?(.*?)[ .]*$',r'\1',t[z:ls_-1]); hw=head.split()
            for q in range(min(len(hw),12),0,-1):
                a=names.find(' '.join(hw[-q:])+' '+t[ls_:m.end()],year,src)
                if a and a!='year': full=(ls_,'',a); break
        if frn and w!='Constitution' or frn and frn.group(1).startswith('Mala'): out.append(Inst(min(starts or [i]),end+frn.end(),t[min(starts or [i]):end+frn.end()],None,'foreign or imperial law','',old)); continue
        if const: out.append(Inst(i,end,'Constitution',names.by['constitution'][0])); continue
        if full and full[2]!='year':
            out.append(Inst(full[0],end,t[full[0]:end],full[2],'',w,old)); continue
        if full: out.append(Inst(full[0],end,t[full[0]:end],None,'Act not in the collection','Act')); continue
        if not starts: # "that Act", "the Convention", "those Regulations"
            d=re.search(r'\b(this|the present|that|the|those|these|its|each|any|either|every|both|another|either of those|The|This|That|said) (?:said |last-mentioned |2 )?$',t[max(0,i-24):i])
            if d and not yr: out.append(Inst(i-len(d.group(0)),m.end(),t[i-len(d.group(0)):m.end()],None,'det:'+d.group(1).lower(),w)); continue
            h=re.search(r'\b(?:repealed|former|previous|old|unamended|original|existing|revoked|superseded|\d{4}) (?:repealed )?$',t[max(0,i-28):i])
            if h: out.append(Inst(i-len(h.group(0)),m.end(),t[i-len(h.group(0)):m.end()],None,'earlier law',w,True)); continue
            if d or yr or cap: out.append(Inst(i,end,t[i:end],None,'outside:'+w,w)); 
            continue
        k=min(starts); n=t[k:m.end()]
        # keep only the part of the name after the last "the"/"or"/comma chain when several names run together
        z=re.search(r'.*\b(?:the|or) (?=[A-Z“])',n); 
        if z: k+=z.end(); n=t[k:m.end()]
        if n in('Rules','Regulations'): pass
        if re.match(r'(?:Repealed|Previous|Former|Old|repealed)\b',n): out.append(Inst(k,end,n,None,'earlier law','',True)); continue
        if t[max(0,k-1):k]=='(' and False: continue
        kind=w.rstrip('s')
        if kind in('Regulation','Rule','Order','By-law','Notification','Scheme') : why='subsidiary legislation'
        elif kind in('Act','Code','Ordinance','Enactment','Charter','Statute','Proclamation'): why='Act not in the collection'
        else: why='treaty or international text'
        if re.search(r'\bAmendments?\b',n) and why.startswith('Act not'): why='amending Act, not a principal Act'
        elif why.startswith('Act not') and not year and not cap: why='unclear which Act'
        out.append(Inst(k,end,t[k:end],None,why,kind,old))
    return out

UPPER=re.compile(r"\b((?:[A-Z][A-Z’'\-]*,?|OF|AND|\([A-Z][^()]*\),?)(?: (?:[A-Z][A-Z’'\-]*,?|\([A-Z][^()]*\),?)){0,14}? ?(?:ACT|CODE|CHARTER)) (\d{4})\b")
def aliases(a,names):
    """Short names an Act gives to other Acts: “ITA” means the Income Tax Act 1947."""
    out={}
    for u in a.units.values():
        t=u.text
        for m in re.finditer(r'“((?:[A-Z]|\d{4} )[A-Za-z&’\- ]{1,40})” means (?=the [A-Z])',t):
            i=instruments(t[m.end():m.end()+200],names,a)
            if i and i[0].start<=5 and re.match(r'(?:\s*\([^)]*\))?\s*(?:[;.,]|$|\n| as )',t[m.end()+i[0].end:m.end()+i[0].end+60]): out[m.group(1)]=i[0]
        for m in re.finditer(r'\((?:called in this \w+,? |referred to in this \w+ as )?(?:the )?“?([A-Z]{2,}[A-Za-z]*(?: Act| Code)?|[A-Z][\w ]{2,40} Act)”?\)',t):
            i=[x for x in instruments(t[max(0,m.start()-200):m.start()],names,a)]
            if i and i[-1].act and t[max(0,m.start()-200)+i[-1].end:m.start()].strip()=='' and not re.search(r'\d',m.group(1)): out.setdefault(m.group(1),i[-1])
    return {k:v for k,v in out.items() if not re.match(r'(?:Act|Code)$',k)}
def withaliases(I,t,al):
    if not al: return I
    add=[]
    for m in re.finditer(r'\b(?:the |The )?('+'|'.join(re.sub(r'(?<=\S)(?:\\ )?(Act|Code)$',r' ?\1',re.escape(k).replace('\\ ',' ?')) for k in sorted(al,key=len,reverse=True))+r')\b(?![”\w])',t):
        if t[m.start(1)-1:m.start(1)]=='“': continue
        v=al.get(m.group(1)) or next(x for k,x in al.items() if k.replace(' ','')==m.group(1).replace(' ','')); old=v.old or bool(re.search(r'\b(?:old|former|repealed|unamended|previous|original) $',t[max(0,m.start(1)-12):m.start(1)]))
        add.append(Inst(m.start(1),m.end(),m.group(1),v.act,v.why,'Act',old))
    I=[x for x in I if not any(y.start<=x.start<y.end or x.start<=y.start<x.end and not x.act for y in add)]
    return sorted(I+[y for y in add if not any(x.start<=y.start<x.end for x in I)],key=lambda x:x.start)
def setters(t,I,u,names,src):
    """Places where a list of offences or amendments turns to another Act: [(position, Inst, kind)]."""
    out=[]; sched=u.sch
    bs=[0]+[m.end() for m in re.finditer('\n',t)]
    import bisect
    for x in I:
        if x.why.startswith(('det:','outside:')): continue
        b=bs[bisect.bisect_right(bs,x.start)-1]; e=t.find('\n',x.end); e=len(t) if e<0 else e
        pre=t[b:x.start]; post=t[x.end:e]
        lab=r'(?:PART \w+ )?(?:\d+[A-Z]*\.(?:—\(1\))? ?)?(?:\(\w{1,5}\) ?)*'
        if re.fullmatch(lab+r'(?:[Aa]mendments? (?:of|to) |Offences? under )?(?:The |the )?',pre) and (sched and re.match(r'(?: ?\([^()]*(?:\([^()]*\))*[^()]*\))*[ .:—]*(?:\((?:as in|previously)[^)]*\)?)?(?:$|— continued|\. [A-Z]|(?:— )?(?:Sections?|Articles?) )',post)): out.append((x.start,x,'head'))
        elif re.search(r'(?:—|:)$',post) and re.search(r'(?:provisions?|[Oo]ffences?|[Ss]ections)\b[^.;]{0,60}(?:of|under|in) (?:the )?$',pre) and len(post)<(900 if re.search(r'[Tt]he following provisions of (?:the )?$',pre) else 120): out.append((b,x,'lead'))
        elif src.passed and re.fullmatch(lab+r'In (?:the )?',pre) and re.match(r'\s?(?:,|—|\()',post): out.append((b,x,'amend'))
        elif (sched or 'mend' in u.heading) and re.search(r'(?:^|\W)[Ii]n (?:the )?$',pre) and re.match(r'\s?(?:,|—)',post) and re.search(r'\b(?:replace|delete|insert|omit|substitut\w*|deleting|inserting|omitting)\b[^\n]*(?:“|—)',t[b:]+''): out.append((x.start,x,'amend'))
        elif re.match(r'[^;]{0,40}?\b(?:is|are) (?:further )?amended\b',post): out.append((b if len(pre)<400 else x.start,x,'amend'))
    if sched:
        for m in UPPER.finditer(t):
            if re.search(r'SAVING|TRANSITION|REPEAL',t[max(0,m.start()-90):m.start()]+m.group(0)): continue
            a=names.find(m.group(1),m.group(2),src)
            w=m.group(1).split()
            while w and (a is None): 
                w=w[1:]; a=names.find(' '.join(w),m.group(2),src) if w else None
            if a: out.append((m.start(),Inst(m.start(),m.end(),m.group(0),None if a=='year' else a,'Act not in the collection' if a=='year' else '','Act'),'amend' if re.search(r'AMENDMENTS? (?:OF|TO) (?:THE )?',t[max(0,m.start()-20):m.end()]) else 'head'))
        # table rows "Prevention of Human Trafficking ... Sections 3, 5 and 6." / "Act 2014": the name is broken by the columns
        for m in re.finditer(r'(?m)^(?:\d+\. )?([A-Z(][^\n]{4,120}?)( ?\.\.\.)? (?:Sections?|Parts?|The whole)\b([^\n]*)(?:\n([^\n]*))?',t):
            pre=re.sub(r'[ .]+$','',m.group(1))
            if re.search(r'[.;—]|\b(?:Act|Code|Charter|Ordinance)\b(?: \d{4})?$|\bunder$',pre) or not re.match(r'[A-Z(]\w+ (?:[A-Z(]|of|and|to|for|\()',pre): continue
            rest=(m.group(3) or '')+' '+(m.group(4) or ''); ys=re.findall(r'\b(1[89]\d\d|20\d\d)\b',rest)
            c2=[x for x in names.A.values() if norm(x.name).startswith(norm(pre)+' ') and x.year in ys]
            if len(c2)==1: out.append((m.start(),Inst(m.start(),m.start(1)+len(m.group(1)),c2[0].name,c2[0],'','Act'),'head'))
            elif m.group(2) and not re.search(r'\b(?:of|in|by|to)$',pre): out.append((m.start(),Inst(m.start(),m.start(1)+len(m.group(1)),pre,None,'unclear which Act','Act'),'head'))
    out.sort(key=lambda z:z[0]); return out

class Ref:
    __slots__='unit start end words head labels act key status why kind note hist quoted'.split()
    def __init__(s,**k):
        for x in Ref.__slots__: setattr(s,x,None)
        for a,b in k.items(): setattr(s,a,b)

def labs(s): return re.findall(LAB,s)
def level(l,prev=()):
    x=l[1:-1]
    if x[0].isdigit(): return 1
    if x.isupper(): return 4
    if (x in ROMAN or re.match(r'(?:x{0,3}(?:ix|iv|v?i{1,3}))[a-z]?$',x)) and any(level(p)==2 for p in prev): return 3
    return 2

def context_lead(s,d): return s.context(d['start'])
class Resolver:
    def __init__(s):
        s.A,s.am=load(); s.names=Names(s.A); s.later=s.amended()
    def saving(s,a):
        """Acts whose repealed provisions this Act says to read as they stood before repeal."""
        if not hasattr(a,'_sv'):
            a._sv={}
            for u in a.units.values():
                for m in re.finditer(r'[Rr]eference in this Act to a provision of the ([^.;]{3,90}?) that is repealed [^.;]{0,120}in force immediately before',u.text):
                    f=s.names.find(re.sub(r' \d{4}$','',m.group(1)),'',a)
                    if f and f!='year': a._sv[f.id]='section '+u.full(u.at(m.start()))
        return a._sv
    def amended(s):
        """(Act, section) pairs that some Act passed from 2022 inserts or replaces, with the year."""
        L=collections.defaultdict(set)
        for a in s.am+[x for x in s.A.values() if x.passed]:
            for u in a.units.values():
                h=re.match(r'.*?[Aa]mendments? (?:of|to) (.*)',u.heading); tg=set()
                for i in instruments(u.heading,s.names,a)+instruments(u.text[:500],s.names,a):
                    if i.act: tg.add(i.act.id)
                    if h and i.act: break
                if not tg: 
                    for i in instruments(a.long,s.names,a)[:3]:
                        if i.act: tg.add(i.act.id)
                for n in re.findall(r'(?:“|\b[Ss]ections? |, | and )(\d+[A-Z]*)(?=[.(,—]| and)',u.text+' '):
                    for x in tg: L[x,n].add(a.passed[:4])
                for n in re.findall(r'(?:“|\n)(\d+[A-Z]*)\.',u.text):
                    for x in tg: L[x,n].add(a.passed[:4])
        return L
    # ---- one unit
    def unit(s,a,u):
        t=u.text
        if a is not getattr(s,'_a',None): s._a=a; s._al=aliases(a,s.names)
        I=withaliases(instruments(t,s.names,a),t,s._al); R=[]
        ST=setters(t,I,u,s.names,a); heads=sum(1 for z in ST if z[2]=='head')
        def context(pos):
            """The Act a list or an amending provision is talking about at this point."""
            c=None
            for z in ST:
                if z[2]=='lead':
                    e=t.find('\n',z[1].end)
                    b0=t.rfind('\n',0,pos)+1
                    if not re.fullmatch(r'(?:\d+[A-Z]*\. ?)?(?:\(\w{1,5}\) ?)*(?:[Tt]he )?(?:[Ss]ections? |[Aa]rticles? |Parts? )?',t[b0:pos]) and not re.match(r'(?:\(\w{1,5}\) ?)?(?:[Ss]ections? |Articles? |Parts? |The (?:First|Second|Third))',t[b0:]): continue
                    if not(0<e<pos and (u.at(pos)[:len(u.at(z[0]))]==u.at(z[0]) and u.at(pos)!=u.at(z[0]) or t.find('\n',e+1) in range(pos,len(t)))): continue
                if z[0]<=pos: c=z
                else: break
            if c is None or c[1].act is a: return None
            if c[2]=='head' and heads<3 and not re.search(r'APPLICABLE PROVISIONS OF ',t[max(0,c[1].start-40):c[1].end]) and c[1].start<pos and not re.match(r'[^\n]{0,40}$',t[c[1].end:pos]) and not re.match(r'\bS',t[pos:pos+1]): return None
            c[1].setkind=c[2]; return c[1]
        s.context=context; s.alts={}; s.skips=[]        # the Act an amending section talks about
        dflt=a; amend=None
        if re.search(r'\b[Aa]mendments?\b.* (?:of|to) |\bamend',u.heading) and not re.search(r'by (?:Minister|order)|of (?:Schedule|register|application|licen|constitution|rules|memor)',u.heading):
            h=[i for i in instruments(u.heading,s.names,a) if i.act or not i.why.startswith('det')] or [i for i in I if (i.act or not i.why.startswith('det')) and i.start<300]
            if h and h[0].act is not a and re.search(r'\bamended\b|\b(?:replace|delete|insert|substitute)\b',t): amend=h[0]
        amend0=amend
        # 1. collect mentions
        M=[]
        for m in HEAD.finditer(t):
            w=m.group(1).lower(); hd=UNIT[w]; items=s.items(t,m.end(),hd,m.group(2)!='')
            if u.sch and hd in('art','para') and len(items)==1 and (m.start()==0 or t[m.start()-1]=='\n') and re.match(r'(?:\.|:)?(?:\n|$)|(?:\.|:) [A-Z“1]| ?(?:—|–|-) ?[A-Z]| [A-Z][a-z]+ [^\n]{0,80}(?:\n|$)',t[items[-1][2]:items[-1][2]+90]): continue # the heading of an Article, not a reference
            if hd in('part','div','subdiv','chap') and items:
                e=items[-1][2]
                if re.match(r' ?(?:—|–)',t[e:e+3]) and (m.start()==0 or t[m.start()-1]=='\n' or re.search(r'[A-Z]{3,},? $',t[max(0,m.start()-6):m.start()])): continue
                if hd=='part' and (m.start()==0 or t[m.start()-1]=='\n') and re.match(r' [A-Z]{2}|\n|$',t[e:e+3]): continue
            if items: M.append(dict(head=hd,start=m.start(),end=items[-1][2],items=items,plural=bool(m.group(2)),word=m.group(1)))
        for m in SCHED.finditer(t):
            if m.group(1):
                it=[(('Sch'+str(ORD.index(o.group(0).lower())+1),()),m.start()+o.start(),m.start()+o.end()) for o in re.finditer(ORDS,m.group(1))]
            elif m.group(2).lower()=='this':
                continue
            else: it=[(('Sch',()),m.start(),m.end())]
            M.append(dict(head='sch',start=m.start(),end=m.end(),items=it,plural=False,word='Schedule'))
        for m in SUBS.finditer(t):
            M.append(dict(head='sl',start=m.start(),end=m.end(),items=[((m.group(2),tuple(labs(m.group(3)))),m.start(),m.end())],plural=False,word=m.group(1)))
        M.sort(key=lambda d:d['start'])
        # drop mentions inside another (e.g. "Division 2 of Part 4" stay separate; overlapping lists go)
        N=[]
        for d in M:
            if N and d['start']<max(x['end'] for x in N[-3:]) and not any(x<=d['start']<y for x,y in s.skips): 
                continue
            N.append(d)
        M=N
        # 2. owner of each mention
        for i,d in enumerate(M):
            tail=t[d['end']:d['end']+420]; d['own']=None; d['parent']=None; d['chain']=None
            # skip a bracket: "section 5 (other than subsection (2)) of the X Act"
            sk=0
            b=re.match(r' \((?:[^()]|\((?:[^()]|\([^()]*\))*\))*\)',tail)
            if b and re.match(r',? (?:of|to|in) ',tail[b.end():]): sk=b.end(); d['bracket']=(d['end'],d['end']+sk)
            elif b: d['bracket']=(d['end'],d['end']+b.end())
            g=re.match(r'(?:, (?:both )?inclusive,?)?(?:,? as (?:applied|modified) by [^,;.]{1,60},?)?(?:\)(?= of (?:subsection|section)))?(?:,? respectively)?(?:, as the case may be)?,? (?:of|to|(?<!, )in|contained in|set out in|appearing in),? (?:and to )?(?:the proviso to )?(?=(.*))',tail[sk:],re.S)
            if g:
                p=d['end']+sk+g.end(); d['p']=p
                nx=t[p:p+60]
                j=next((k for k in range(i+1,len(M)) if M[k]['start'] in(p,p+4) and (M[k]['start']==p or t[p:p+4]=='the ')),None)
                z=re.match(r'(this|that|the|those|these|such|any|each|either|both|every|another|which(?:ever)?) (?:same |first-mentioned |last-mentioned |2 |firstmentioned )?(section|subsection|Article|paragraph|sub-paragraph|Schedule|Part|Division|clause|definition|item)s?\b',nx)
                if j is not None and z is None or j is not None and M[j]['head']=='sch': d['parent']=j
                if d['parent'] is not None and d['head'] in('sub','cl') and M[d['parent']]['head'] in('sub','para'): d['parent']=None
                elif d['parent'] is not None: pass
                elif z: d['parent']=(z.group(1),z.group(2)); d['pend']=p+z.end()
                else:
                    inst=next((x for x in I if p<=x.start<=p+4 or x.start<=p<x.end or p<=x.start<=p+15 and re.fullmatch(r'the (?:old|former|repealed|unamended|previous|original) ',t[p:x.start])),None)
                    if inst and re.fullmatch(r'the (?:old|former|repealed|unamended|previous|original) ',t[p:inst.start]): inst=Inst(inst.start,inst.end,inst.text,inst.act,inst.why,inst.kind,True)
                    if inst is None and u.sch:
                        # table columns run together: "Section 11D(1) of the Misuse of Instructing person to cultivate Drugs Act 1973"
                        w=re.match(r'the ((?:[A-Z]\w+)(?: (?:of|and|[A-Z]\w+))*)',nx); ln=t[p:(t.find('\n',p) if t.find('\n',p)>0 else len(t))]
                        ws=w.group(1).split() if w else []
                        while len(ws)>1 and inst is None:
                            c2=[x for x in s.A.values() if x.year and norm(x.name).startswith(norm(' '.join(ws))+' ') and x.year in ln and all(y in ln for y in x.name.replace('(','').replace(')','').split())]
                            if len(c2)==1: inst=Inst(p,p+4+len(w.group(1)),c2[0].name,c2[0],'','Act')
                            ws=ws[:-1]
                    if inst and (inst.start<=p or inst.old or t[p:inst.start] in('the ','The ','“','the “','any ','an ')): d['own']=inst
            # "section 39 of, and the Fifth Schedule to, the X Act"; "section 5, or section 6, of the X Act"
            if d['own'] is None and d['parent'] is None and i+1<len(M):
                gap=t[d['end']+sk:M[i+1]['start']]
                if re.fullmatch(r',? (?:of|to|under|in),? (?:and|or)(?: (?:of|to|under|in|with))? (?:the )?',gap): d['chain']='sure'
                elif re.fullmatch(r'(?:,|,? (?:and|or|read with|as read with|and/or|to))(?: (?:of|to|under|in|by|with))?(?: the| any)? ?',gap): d['chain']='maybe'
        # 3. resolve left to right
        last={'act':None,'sec':None,'sub':None,'sch':None,'inst':None}
        done=[None]*len(M)
        def antecedent(pos,w):
            for x in reversed([x for x in I if x.end<=pos]):
                if x.why.startswith('det:'): continue
                if w and x.kind and x.kind.rstrip('s')!=w.rstrip('s') and not(w=='Act' and x.act): continue
                if w and not x.kind and not x.act and w not in x.text: continue
                return x
            return None
        def instact(x,pos,depth=0):
            """(act or None, why, old)"""
            if x.act: return x.act,'',x.old
            if x.why.startswith('det:'):
                d=x.why[4:]; w=x.kind
                if w in('Act','Code','Constitution','Ordinance') and (d=='this' or (d=='the' and (w=='Act' and not a.passed or w=='Act' or w in a.name))): 
                    if d=='the' and w=='Constitution': return s.names.by['constitution'][0],'',False
                    return a,'',False
                if d=='the' and w=='Constitution': return s.names.by['constitution'][0],'',False
                if d in('that','those','the','its','said','each') or d.endswith('present'):
                    if w in('Regulations','Rules','Order','By-laws','Orders','Regulation'): return None,'subsidiary legislation',False
                    y=antecedent(x.start,w)
                    if y: return y.act,y.why,y.old
                    if w in('Convention','Agreement','Protocol','Treaty','Model Law','Statute','Covenant','Conventions'): return None,'treaty or international text',False
                    h=[i for i in instruments(u.heading,s.names,a) if i.act]
                    if h and d=='that': return h[-1].act,'',False
                    # defined elsewhere in the Act: "the Convention"
                    return None,'unclear which Act',False
                return None,'any Act of that kind',False
            if x.why=='number not readable': return None,'unclear which Act',False
            if x.why.startswith('outside:'): return None,'treaty or international text' if x.kind in('Convention','Agreement','Protocol','Treaty','Model Law','Statute') else 'subsidiary legislation' if x.kind.rstrip('s') in('Regulation','Rule','Order','By-law') else 'Act not in the collection',False
            return None,x.why,x.old
        def owner(i,seen=()):
            """(act, why, old, baseunit, basepath, explicit)"""
            d=M[i]
            if d['own'] is None and d['parent'] is None and d['head'] in('sec','art','sub','part'):
                b=re.search(r' \((?:other than|except(?: for)?|excluding|apart from) (?:the )?(?:[^()]{0,60}(?:,|and|or) )?$',t[max(0,d['start']-90):d['start']])
                if b:
                    p0=max(0,d['start']-90)+b.start(); x=next((x for x in I if p0-6<=x.end<=p0 and not t[x.end:p0].strip(' 0123456789')),None)
                    if x is not None and d['head']!='sub' and instact(x,d['start'])[0]: return (*instact(x,d['start']),None,None,True)
                    for j in range(i-1,max(-1,i-5),-1):
                        if j in seen: continue
                        its=[q for q,(_,_,e1) in enumerate(M[j]['items']) if e1==p0]
                        if its and M[j]['head'] in('sec','art','part'):
                            q=settle(j)
                            if len(q)<=its[0]: break
                            q=q[its[0]]
                            if d['head']=='sub': return (q.act,q.why if not q.act else '',False,q,None,True)
                            if q.act is not None and q.act is not a: return (q.act,'',False,None,None,True)
                            break
            if d['own'] is not None and u.treaty and d['own'].why in('det:this','det:the present','det:the') and d['own'].kind in('Convention','Protocol','Agreement','Treaty','Statute'): return (None,'',False,None,None,False)
            if d['own'] is not None: return (*instact(d['own'],d['start']),None,None,True)
            if isinstance(d['parent'],int) and i not in seen:
                q=settle(d['parent']); 
                if q: return (q[-1].act,q[-1].why if not q[-1].act else '',False,q[-1],None,True)
            if d['chain'] and i+1<len(M) and i not in seen:
                j=i+1; o=owner(j,seen+(i,))
                same=M[j]['head']==d['head'] or {M[j]['head'],d['head']}<={'sec','art','sch','part','div','chap'}
                if d['chain']=='sure' and same and o[5]: return (o[0],o[1],o[2],None,None,True)
                if d['chain']=='maybe' and same and o[5] and d['head'] in('sec','art','sch','part') and o[0] is not a:
                    # "section 5 and section 6 of the X Act": this Act if it has one, else the other Act
                    k0=d['items'][0][0]; mine=s.has(a,k0[0],k0[1]) if d['head'] in('sec','art') else k0[0] in a.units
                    if not mine or (M[j]['head']==d['head'] and re.search(r',\s*(?:of|to) $',t[M[j]['end']:M[j]['end']+6]) ): return (o[0],o[1],o[2],None,None,True)
            return (None,'',False,None,None,False)
        def settle(i):
            if done[i] is not None: return done[i]
            done[i]=[]; d=M[i]; hd=d['head']; out=[]
            act,why,old,base,_,explicit=owner(i)
            before=t[max(0,d['start']-110):d['start']]
            amend=context(d['start']) or amend0
            e=d['end']; e=max(e,d['own'].end if d['own'] else 0,d.get('pend',0))
            if isinstance(d['parent'],int):
                k=d['parent']; e=M[k]['end']; e=max(e,M[k]['own'].end if M[k]['own'] else 0)
            stop=M[i+1]['start']-d['end'] if i+1<len(M) and not isinstance(d['parent'],int) and M[i+1]['start']>e else None
            ah=t[e:e+170]
            hist=bool(HISTB.search(before)) or bool(HISTA.match(ah)) or old
            if hist and not HISTB.search(before) and not old:
                # "as in force before" belongs to the nearest reference, unless they form one list
                cut=HISTA.match(ah).group(0); nxt=[m2 for m2 in M[i+1:] if m2['start']>=e and m2['start']<e+len(cut)]
                if nxt and nxt[0]['head'] in('sec','art','sch') and not re.fullmatch(r'(?:,|,? (?:and|or|read with))(?: under)? ?(?:the )?',t[e:nxt[0]['start']]): hist=False
            q=u.quoted(d['start']); longq=q and (q[1]-q[0]>160 or re.match(r'“ ?(?:'+LAB+r'|\d+[A-Z]*\.|“)',t[q[0]:q[0]+12]) or amend)
            path=u.at(d['start']); prevlab=None
            for (k,ls),x0,x1 in d['items']:
                r=Ref(unit=u.key,start=x0,end=x1,words=t[x0:x1],head=hd,labels=ls,hist=hist,quoted=bool(longq),note='')
                r.act=act; r.why=why; r.kind='other' if act and act is not a else 'same'
                out.append(r)
                if hd=='sl': r.act=None; r.why='subsidiary legislation' if not (act and act.id=='x') else ''; r.status='outside'; continue
                if explicit and not act and why=='treaty or international text' and hd=='art' and d['own'] is not None and d['own'].why.startswith('det:'):
                    ts=[x for x in a.units.values() if x.treaty]
                    if len(ts)==1 and ('Art'+k,) in ts[0].nodes and s.table(r,a,ts[0].key+':Art'+k,ls): continue
                    r.act=None; r.key=None
                if explicit and not act:
                    r.status='unclear' if why.startswith(('table whose','list of offences','unclear','unclear which','inside','“that','treaty text','number','subsection cited','paragraph of','Part or D')) or 'used in several' in why or 'without its' in why else 'outside'; r.why=why or 'unclear which Act'; continue
                if re.search(r'\[(?:There (?:is|are) no|Omitted|Spent|Sections? [^\]]{0,80}(?:not in|omitted|excluded|not applic|repealed|deleted))[^\]]*$',t[max(0,x0-80):x0]) or re.match(r'\[Sections? ',t[max(0,d['start']-1):d['start']+9]): r.act=None; r.status='outside'; r.why='note that the numbers are unused'; continue
                s.point(a,u,t,r,k,ls,d,base,path,explicit,amend,I,antecedent,done,M,i)
                if x0 in s.alts and r.status=='missing':
                    for al in s.alts[x0]:
                        r2=Ref(unit=u.key,start=x0,end=x1,words=t[x0:x1],head=hd,labels=al,hist=hist,quoted=bool(longq),note='',act=act,why=why,kind=r.kind)
                        s.point(a,u,t,r2,k,al,d,base,path,explicit,amend,I,antecedent,done,M,i)
                        if r2.status=='ok': out[-1]=r2; r=r2; break
                if r.status=='missing' and r.why not in('deleted','omitted here as spent') and not explicit and hd in('sec','art','sch','part','para'):
                    # "section 31M, and any tariff payable under section 31N, of the X Act"
                    for j in range(i-1,max(-1,i-3),-1): # "section 57 (read with section 56) of that Act"
                        b=M[j].get('bracket')
                        if b and b[0]<=d['start']<b[1] and hd in('sec','art') and M[j]['own'] is not None and M[j]['own'].start>=b[1]:
                            o=owner(j)
                            if o[0] and o[0] is not a: r2=Ref(unit=u.key,start=x0,end=x1,words=t[x0:x1],head=hd,labels=ls,hist=hist,note='',quoted=bool(longq),kind='other'); s.table(r2,o[0],k,ls); r=r2 if r2.status=='ok' else r; out[-1]=r
                            elif not o[0]: r.act=None; r.key=None; r.status='outside'; r.why=o[1]
                    if r.status=='missing' and hd=='sec' and r.act is a and int(re.match(r'\d+',k).group(0))>max([int(re.match(r'\d+',x).group(0)) for x in a.units if x[0].isdigit()] or [0]):
                        for y in reversed([y for y in I if y.end<=x0 and y.act and y.act is not a and '\n\n' not in t[y.end:x0] and x0-y.end<1500]):
                            if s.has(y.act,k,ls): r2=Ref(unit=u.key,start=x0,end=x1,words=t[x0:x1],head=hd,labels=ls,hist=hist,note='',quoted=bool(longq),kind='other'); s.table(r2,y.act,k,ls); r=r2; out[-1]=r2; break
                    if r.status=='missing':
                      for j in range(i+1,min(len(M),i+4)):
                          if M[j]['start']-d['end']>140 or re.search(r'[;.:]\s',t[d['end']:M[j]['start']]): break
                          o=owner(j)
                          if hd=='para' and k is not None and isinstance(M[j]['parent'],int) and o[3] is not None and o[3].key: r2=Ref(unit=u.key,start=x0,end=x1,words=t[x0:x1],head=hd,labels=ls,hist=hist,note='',quoted=bool(longq),kind=r.kind); s.table(r2,o[3].act,o[3].key,(k,)+ls)
                          elif hd!='para' and o[5] and o[0] and o[0] is not a and M[j]['head'] in('sec','art','sch','part'): r2=Ref(unit=u.key,start=x0,end=x1,words=t[x0:x1],head=hd,labels=ls,hist=hist,note='',quoted=bool(longq),kind='other'); s.table(r2,o[0],{'part':'Part'}.get(hd,'')+k,ls)
                          else: continue
                          if r2.status=='ok': out[-1]=r2; r=r2
                          break
            for r in out:
                if r.hist and r.status!='outside': r.status='outside'; r.why='earlier version of the law'
            for r in out:
                if r.why and r.why.startswith('outside:'): r.why='Act not in the collection'
            done[i]=out; return out
        for i in range(len(M)): settle(i)
        s.M=M
        return [r for x in done for r in x]
    def items(s,t,p,hd,plural):
        """[( (number, labels), start, end )] for "5, 6(2) and (3) or 7"."""
        out=[]; base=None; first=True; st=p
        while True:
            m=re.compile(r'('+NUM+r'|[IVXL]+(?:[A-Z](?![a-z]))?(?![\w]))?((?: ?'+LAB+r')*)').match(t,p)
            if not m or not m.group(0): break
            n=m.group(1); L=tuple(labs(m.group(2)))
            if L and m.group(2).startswith(' ') and n: # "section 5 (a)" is a list label, not part of the citation
                L=(); e=m.end(1)
            else: e=m.end()
            if hd in('part','div','chap','subdiv') and n and L: L=() ; e=m.end(1)
            if not first:
                if n and not L and (NOTNUM.match(t,e) or not (n[0].isdigit() or hd in('part','chap','art'))): break
                if n and n.isalpha() and hd in('sec',): break
                if n is None and hd in('part','div','chap'): break
                if n and hd in('sub',) : break
                if n and re.match(r' ?[a-z]+',t[e:e+8]) and not plural and not L and not re.match(r' (?:and|or|to|of|in|is|are|does|do|has|have|applies|apply|as|by|if|for|with|within|the|on|before|after|which|that|may|must|shall|not|at|but|from|was|were|where|when|unless|under|he|she|it|an?|any|because|in|relating|above|below|respectively|continues?|had|will|until|except|read)\b',t[e:e+14]): break
                if n is None and re.match(r' (?!and|or|to|of|in|is|are|does|do|has|have|appl|as|by|if|for|with|the|on|before|after|which|that|may|must|shall|not|at|but|from|was|were|where|when|unless|under|above|below|respect|had|will|except|read|continue|relating|a |an |any|be|been|his|her|its|only|who|there|this|must|could|would|makes?|also|because|he|she|it|did|until|ceases?|against|so|to|takes?|comes?|during|then|, |only|occurs|is)',t[e:e+12]) and not plural: break
            if n is not None: base=n; lab=L; prev=L
            else:
                if first or base is None and not out: lab=L; prev=L
                else:
                    lv=level(L[0],prev)
                    if prev and prev[-1][1:-1] in ROMAN and L[0][1:-1] in ROMAN and L[0][1:-1]!='i': lv=level(prev[-1],prev[:-1])
                    # "(a)(i) and (ii)"; "(1)(a) and (b)"; "(1) and (2)(a)"
                    cut=[x for x in prev if True]; keep=[]
                    for q in range(len(prev)):
                        if level(prev[q],prev[:q])>=lv: break
                        keep.append(prev[q])
                    lab=tuple(keep)+L
                    s.alts[p]=[tuple(prev[:q])+L for q in range(len(prev),-1,-1) if tuple(prev[:q])+L!=lab]
                    prev=lab
            out.append(((base,lab),p,e)); first=False
            br=re.compile(r' \((?:including|other than|except|excluding|as|read)[^()]*(?:\([^()]*\)[^()]*)*\)(?=(?:,|,? and|,? or) \d)').match(t,e) if plural else None
            if br: s.skips.append((e,br.end())); 
            c=CONN.match(t,br.end() if br else e)
            if not c: break
            q=c.end()
            if c.group(0).startswith(';') or not c.group(0).endswith(' ') and not c.group(0).endswith(','): break
            nx=re.compile(NUM+'|'+LAB+(r'|[IVXL]+\b' if hd in('part','chap','art') else '')).match(t,q)
            if not nx: break
            # "; or (b) ..." is a new paragraph, not a citation
            if t[q]=='(' and re.search(r'— ?$',t[max(0,p-3):p]): break
            p=q
        if out and out[-1][0][0] is not None and not out[-1][0][0][0].isdigit() and hd=='sec': return []
        return out
    def has(s,a,k,ls): 
        return k in a.units and ((k+(':' if k.startswith('Sch') and ls else '')+''.join(ls)) in a.nodes)
    def table(s,r,act,k,rest=()):
        """Look the name up in the target Act's own table."""
        name=k+(':' if k.startswith('Sch') and rest and not k.endswith(':') and ':' not in k else '')+''.join(rest)
        r.act=act; r.key=name
        if name in act.gone: r.status='missing'; r.why='omitted here as spent' if act.gone[name] in('Omitted','Spent') else 'deleted'
        elif name in act.nodes: r.status='ok'; r.why=''
        else:
            r.status='missing'; r.why='not found'; n=re.match(r'\d+',name)
            for lo,hi,w in act.ranges if n else ():
                if lo<=int(n.group())<=hi: r.why='omitted here as spent' if w in('Omitted','Spent') else 'deleted'
        return r.status=='ok'
    def treatyunit(s,act,n,u=None):
        c=[k for k,x in act.units.items() if x.treaty and ('Art'+n,) in x.nodes]
        if u is not None and u.key in c: return u.key
        return c[0] if c else None
    def point(s,a,u,t,r,k,ls,d,base,path,explicit,amend,I,antecedent,done,M,i):
        act=r.act; hd=r.head; par=d['parent'] if isinstance(d['parent'],tuple) else None
        quoted=r.quoted
        prevsecs=lambda: next((x for j in range(i-1,-1,-1) if done[j] for x in reversed(done[j]) if x.head in('sec','art') or (x.head in('sub','cl') and x.key)),None)
        def rel(why):
            r.status='unclear'; r.why=why
        inbr=None
        for j in range(i-1,max(-1,i-12),-1):
            b=M[j].get('bracket')
            if b and b[0]<=d['start']<b[1] and re.match(r' \((?:except|other than|excluding|apart from|but|and|read|in|with|not|save|including|relating|under|or|being|only)',t[b[0]:b[1]]): inbr=j; break
        br=next((x for x,y in s.skips if x<=d['start']<y),None)
        host=next((x for j in range(i,max(-1,i-4),-1) for x in ((done[j] or []) if done[j] is not None else []) if x.end==br),None) if br is not None else None
        if re.match(r'\)? thereof',t[d['end']:d['end']+10]): host=prevsecs()
        if hd in('sec','art'):
            if k is None: return rel('number not readable')
            if not explicit:
                if amend and not (quoted and False):
                    act=amend.act
                    if not act: r.status='unclear' if amend.why.startswith('unclear') else 'outside'; r.why=amend.why; return
                elif quoted and d['chain'] is None and re.search(r'“ ?\d+[A-Z]*\.|“ ?'+LAB,t[u.quoted(d['start'])[0]:][:8]): 
                    x=antecedent(u.quoted(d['start'])[0],'Act'); act=(x.act if x else None) or a
                    if act is not a and not s.has(act,k,ls): act=a
                else: act=a
                if par and par[0]=='that': pass
            isart=any(f.file.startswith('article') for f in act.units.values()) if hd=='art' else False
            if hd=='art' and not isart or hd=='art' and u.sch and u.treaty and not explicit:
                src=act if explicit else a
                b=None
                if base is not None and base.key and base.key.startswith('Sch'): b=base.key
                b=b or s.treatyunit(src,k,u if not explicit else None)
                sk=b
                if b: 
                    if s.table(r,src,b+':Art'+k,ls): return
                    arts=src.units[b].nodes if b in src.units else ()
                    if ('Art'+k,) in arts and s.table(r,src,b+':Art'+k,(f'({k})',)): return
                    if ('Art'+k,) in arts: r.status='unclear'; r.why='treaty text: number not separately printed'
                    return
                r.act=None; r.status='outside'; r.why='treaty or international text'; return
            if hd=='sec' and u.treaty and not explicit and not s.has(a,k,ls): r.act=None; r.status='outside'; r.why='treaty or international text'; return
            if s.table(r,act,k,ls): return
            s.explain(a,u,r,act,k,ls,quoted,amend)
            return
        if hd in('sub','cl'):
            if k is not None:
                r.status='outside' if hd=='cl' else 'unclear'; r.act=None; r.why='clause of a Bill, contract or other document' if hd=='cl' else 'number not readable'; return
            if hd=='cl' and not (ls and (u.file.startswith('article'))):
                r.status='outside'; r.act=None; r.why='clause of a Bill, contract or other document'; return
            tgt=None
            if base is not None: 
                if base.status not in('ok','missing') or not base.key: r.act=None; r.status=base.status; r.why=base.why; return
                tgt=(base.act,base.key,())
                if base.status=='missing': r.status='missing'; r.act=base.act; r.key=base.key+''.join(ls); r.why=base.why; return
            elif par and par[1] in('section','Article') and par[0]!='this':
                p=prevsecs()
                if p is None or not p.key: 
                    if p is not None and p.status in('outside','unclear'): r.act=None; r.status=p.status; r.why=p.why; return
                    if quoted or amend: return rel('inside quoted or replacement text')
                    return rel('“that section” has no clear antecedent')
                tgt=(p.act,re.match(r'(?:Sch\w*:)?[^(]+',p.key).group(0),())
            elif host is not None:
                if not host.key: r.act=None; r.status=host.status; r.why=host.why; return
                tgt=(host.act,re.match(r'(?:Sch\w*:)?[^(]+',host.key).group(0),())
            elif inbr is not None and done[inbr] and done[inbr][-1].key:
                p=done[inbr][-1]; tgt=(p.act,re.match(r'(?:Sch\w*:)?[^(]+',p.key).group(0),())
            elif inbr is not None and done[inbr] and not done[inbr][-1].key: r.act=None; r.status=done[inbr][-1].status; r.why=done[inbr][-1].why; return
            elif amend or quoted: 
                p=next((x for j in range(i-1,-1,-1) if done[j] for x in reversed(done[j]) if not x.quoted and (x.head=='sec' or x.head=='sub') and x.key and x.act is amend.act),None) if amend and not quoted else None
                if p is not None and p.key and p.status in('ok','missing'): tgt=(p.act,re.match(r'[^(]+',p.key).group(0),())
                else:
                    if s.has(a,u.key,ls) and not amend: tgt=(a,u.key,())
                    else: return rel('inside quoted or replacement text')
            elif u.sch:
                for n in range(len(path),-1,-1):
                    if u.full(path[:n]+ls) in a.nodes: s.table(r,a,u.key,path[:n]+ls); return
                return rel('subsection cited inside a Schedule')
            else: tgt=(a,u.key,())
            act,b,_=tgt; r.kind='same' if act is a else 'other'
            if s.table(r,act,b,ls) or r.why in('deleted','omitted here as spent'): return
            s.explain(a,u,r,act,b.split(':')[-1] if False else b,ls,quoted,amend); return
        if hd in('para','spara'):
            return s.para(a,u,t,r,k,ls,d,base,path,explicit,amend,par,prevsecs,inbr,done,i,rel)
        if hd=='sch':
            act=act or (amend.act if amend and amend.act else a)
            if amend and not amend.act and not explicit: r.status='unclear' if amend.why.startswith('unclear') else 'outside'; r.why=amend.why; return
            if not explicit and quoted and amend is None and k not in a.units: return rel('inside quoted or replacement text')
            if k=='Sch' and 'Sch' not in act.units:
                if u.sch and act is a: k=u.key
                elif 'Sch1' in act.units: k='Sch1'
            if k=='Sch1' and 'Sch1' not in act.units and 'Sch' in act.units: pass
            if s.table(r,act,k): return
            s.explain(a,u,r,act,k,(),quoted,amend); return
        # Parts, Divisions, Chapters
        if hd=='div' and base is None and (k in('I','II','III','IV','V') and 'Div'+k not in ''.join(a.parts) or re.search(r'(?:falling|service) (?:with)?in (?:Division \w+ or )?Division $|falling within Division \w+ or $',t[max(0,r.start-60):r.start])): r.act=None; r.status='outside'; r.why='grade of public officers, not a Division of an Act'; return
        if hd=='part' and k and not k[0].isdigit() and not explicit and base is None and 'Part'+k not in a.nodes and not (amend or quoted) and context_lead(s,d) is None: r.act=None; r.status='outside'; r.why='Part of a register, form, licence or other document'; return
        act=act or (amend.act if amend and amend.act and not explicit else a)
        w={'part':'Part','div':'Div','subdiv':'Sub','chap':'Chap'}[hd]; 
        if k is None: k=ls[0].strip('()') if ls else None
        if k is None: return rel('number not readable')
        nm=w+k; c=[]
        if base is None and not explicit:
            z=re.match(r',? of (?:the|that|its|his|her|a|an|any|each|such|those|Lot|Grant) (?:present |same |said )?(?:[a-z]+ )?(?:[Rr]egister|[Rr]olls?|[Ff]orm|[Ll]icen[cs]e|[Cc]ertificate|[Ll]ist|[Dd]ocument|[Aa]pplication|[Rr]eturn|[Ss]tatement|[Ii]nstrument|[Pp]lan|[Aa]nnex|[Vv]erification|[Tt]hat [Rr]egister|[Bb]ook|[Pp]rogramme)\b|,? of the (?:Register|Roll|Verification|Annex|Code of)|,? of (?:Lot|Grant|Land)',t[d['end']:d['end']+40])
            if z or re.search(r'\b(?:Town|Mukim|Lot|Grant|Survey|Land) $',t[max(0,r.start-22):r.start-0].replace(d['word']+' ','')) : r.act=None; r.status='outside'; r.why='Part of a register, form, licence or other document'; return
        if base is not None and base.key: 
            c=[base.key+nm,base.key+':'+nm] 
            if base.key.startswith('Sch') : c=[base.key+':'+nm]
        elif base is not None and base.status: r.act=None; r.status=base.status; r.why=base.why; return
        else:
            if u.sch and act is a and not explicit: c+=[u.key+':'+nm]+[u.key+':'+p+nm for p in u.parts]
            pd=u.part if act is a else ('','')
            if hd=='div': 
                pp=next((x for j in range(i-1,-1,-1) if done[j] for x in done[j] if x.head=='part' and x.key and x.act is act),None) if par else None
                if pp: c.append(pp.key+nm)
                c+=[pd[0]+nm]
            if hd=='subdiv': c+=[pd[0]+pd[1]+nm,pd[0]+nm]
            if hd=='chap': c+=[pd[0]+nm]
            c+=[nm]
        if base is None and not explicit and hd=='part':
            for j in range(i+1,min(len(M),i+5)):
                if M[j]['head']=='sch' and M[j]['start']-d['end']<200 and re.search(r'(?:of|to),? the $',t[:M[j]['start']]) and not re.search('[.;]',t[d['end']:M[j]['start']]): c.insert(0,M[j]['items'][0][0][0]+':'+nm); break
        for x in c:
            if x in act.nodes and x not in act.gone: s.table(r,act,x); return
        if hd in('div','subdiv','chap') :
            y=[x for x in act.parts if x.endswith(nm)]
            if len(y)==1: s.table(r,act,y[0]); return
            if y: return rel(w.replace('Div','Division').replace('Sub','Subdivision').replace('Chap','Chapter')+' number used in several Parts')
        if amend or quoted: return rel('inside quoted or replacement text')
        if u.treaty or (act is a and hd=='chap'): r.act=None; r.status='outside'; r.why='treaty or international text'; return
        if not act.parts and act is a and not explicit: return rel('Part or Division of something else')
        r.act=act; r.key=c[0]; r.status='missing'; r.why='not found'; s.explain(a,u,r,act,c[0],(),quoted,amend)
    def para(s,a,u,t,r,k,ls,d,base,path,explicit,amend,par,prevsecs,inbr,done,i,rel):
        art=[p for p in path if p.startswith('Art')]
        def tryall(act,cands):
            seen=[]
            for b,rest in cands:
                n=b+(':' if b.startswith('Sch') and rest and ':' not in b else '')+''.join(rest)
                if n in act.nodes and n not in act.gone: s.table(r,act,b,rest); return True
                seen.append((b,rest))
            for b,rest in seen:
                n=b+(':' if b.startswith('Sch') and rest and ':' not in b else '')+''.join(rest)
                if n in act.gone: s.table(r,act,b,rest); return True
            return False
        def miss(act,b,rest):
            s.table(r,act,b,rest); s.explain(a,u,r,act,b,rest,r.quoted,amend)
        num=(k,) if k is not None else ()
        if base is not None:
            if not base.key: r.act=None; r.status=base.status; r.why=base.why; return
            if base.status=='missing' and ':Art' in base.key and num: num=(f'({k})',)
            if base.status=='missing': r.act=base.act; r.status='missing'; r.key=base.key+(':' if base.key.startswith('Sch') and ':' not in base.key else '')+''.join(num+ls); r.why=base.why; return
            b=base.key; act=base.act
            m=re.match(r'(Sch\w*):(Part\w+|Div\w+)$',b)
            if m: b=m.group(1)
            if num and not b.startswith('Sch'): # treaty style: paragraph 3 of Article 5
                num=(f'({k})',)
            if ':Art' in b and num: num=(f'({k})',)
            if tryall(act,[(b,num+ls)]): return
            u2=act.units.get(b.split(':')[0].split('(')[0])
            if ':Art' in b or (u2 is not None and u2.treaty): return rel('treaty text: number not separately printed')
            return miss(act,b,num+ls)
        if explicit and not r.act: return
        if explicit: # paragraph 3 of that Act
            return rel('paragraph of an Act without a section')
        if par and par[0]!='this' and par[1]=='definition' or re.match(r',? (?:of|in) (?:the|both) definition',t[r.end:r.end+24]):
            m=re.match(r'.{0,40}?definitions? of “([^”]+)”',t[r.end:r.end+200]); 
            hit=None; act=a; uu=u
            aft=re.match(r'.{0,40}?definitions? of (?:“[^”]+”(?:,| and| or)* ?)+(?:in|under) (?:the )?',t[r.end:r.end+400])
            if aft:
                e=r.end+aft.end()
                nx=next((j for j in range(i+1,len(s.Mcur)) if s.Mcur[j]['start']==e),None) if hasattr(s,'Mcur') else None
            sec=re.match(r'.{0,40}?definitions? of (?:“[^”]+”(?:,| and| or)* ?)+(?:in|under) section (\d+[A-Z]*)((?:\(\w+\))*)( of (?:the|that)[^;.]{0,140})?',t[r.end:r.end+600])
            if sec:
                if sec.group(3): 
                    ii=instruments(sec.group(3),s.names,a)
                    if ii and ii[0].act: act=ii[0].act
                    elif ii: r.act=None; r.status='outside'; r.why='Act not in the collection'; return
                uu=act.units.get(sec.group(1))
            if not sec and re.match(r'.{0,40}?definitions? of (?:“[^”]+”(?:,| and| or)* ?)+(?:in|under) that (?:section|subsection)',t[r.end:r.end+600]):
                p=prevsecs()
                if p is not None and p.key: act=p.act; uu=act.units.get(re.match(r'[^(]+',p.key).group(0))
                if uu is None: return rel('“that section” has no clear antecedent')
            if amend and not sec: return rel('inside quoted or replacement text')
            if uu is None: r.status='missing'; r.act=act; r.key=sec.group(1); r.why='not found'; return s.explain(a,u,r,act,sec.group(1),(),r.quoted,amend)
            if not sec and not m and par and par[0]=='that':
                z=None
                for z in re.finditer(r'definitions? of “([^”]+)” in section (\d+[A-Z]*)( of [^;.]{0,140})?',t[:r.start]): pass
                if z and not (z.group(3) and re.match(r' of (?:the [A-Z]|that)',z.group(3))) and z.group(2) in a.units: uu=a.units[z.group(2)]; m=re.match(r'.*?“([^”]+)”',z.group(0))
            pos=0
            if m: 
                q=uu.text.find('“'+m.group(1)+'”'); pos=max(q,0)
            for b0,p0 in uu.segs:
                if b0>=pos and p0[len(p0)-len(ls):]==ls: hit=p0; break
            if hit is None: hit=next((p0 for b0,p0 in uu.segs if p0[len(p0)-len(ls):]==ls),None)
            if hit: s.table(r,act,uu.key,hit); return
            return miss(act,uu.key,ls)
        if (amend or r.quoted):
            p=prevsecs()
            if amend and not r.quoted and p is not None and p.key and ls and tryall(p.act,[(p.key,ls)]): return
            q=u.quoted(r.start)
            if not(not amend and q and tryall(a,[(u.key,path[:n]+ls) for n in range(len(path),-1,-1)] if ls else [])): return rel('inside quoted or replacement text')
            return
        if par and par[0] in('that','those','such') and par[1] in('section','subsection','Article','paragraph','sub-paragraph','Schedule','Part'):
            for j in range(i-1,-1,-1):
                for x in reversed(done[j] or []):
                    if x.key and x.act and {'section':'sec','subsection':'sub','Article':'art','paragraph':'para','sub-paragraph':'spara','Schedule':'sch','Part':'part'}[par[1]]==x.head:
                        b=x.key
                        for cut in ([b] if par[1]!='section' else [b,re.match(r'[^(]+',b).group(0)]):
                            if tryall(x.act,[(cut,num+ls)]): return
                        return miss(x.act,b,num+ls)
                    if x.head==par[1][:3].lower() and not x.key: r.act=None; r.status=x.status; r.why=x.why; return
            if not num and tryall(a,[(u.key,path[:n]+ls) for n in range(len(path),-1,-1)]): return
            return rel('“that %s” has no clear antecedent'%par[1])
        if inbr is not None and done[inbr] and done[inbr][-1].key:
            p=done[inbr][-1]
            if tryall(p.act,[(p.key,num+ls)]): return
            b=re.match(r'(?:Sch\w*:)?[^(]+',p.key).group(0)
            if tryall(p.act,[(b,num+ls)]): return
        elif inbr is not None and done[inbr]: r.act=None; r.status=done[inbr][-1].status; r.why=done[inbr][-1].why; return
        if num:
            if u.sch:
                if art:
                    if tryall(a,[(u.key,(art[0],f'({k})')+ls)]): return
                    return rel('treaty text: number not separately printed')
                if tryall(a,[(u.key,num+ls)]): return
                if u.treaty: return rel('treaty text: number not separately printed')
                return miss(a,u.key,num+ls)
            if u.file.startswith('article') and tryall(a,[(u.key,(f'({k})',)+ls)]): return
            sc=[x for x in a.units if x.startswith('Sch')]
            p=next((x for j in range(i-1,-1,-1) for x in reversed(done[j] or []) if x.head=='sch' and x.key),None)
            if p and tryall(p.act,[(p.key,num+ls)]): return
            if len(sc)==1 and tryall(a,[(sc[0],num+ls)]): return
            return rel('numbered paragraph without its Schedule')
        c=[]
        for n in range(len(path),-1,-1): c.append((u.key,path[:n]+ls))
        # closest level first: a label normally sits beside or just above the place that cites it
        c.sort(key=lambda x:0)
        if tryall(a,c): return
        # flush words under another subsection list, or a definition elsewhere in the same subsection
        top=path[:1] if path and path[0].startswith('(') and path[0][1].isdigit() else path[:1] if u.sch else ()
        for b0,p0 in reversed([z for z in u.segs if z[0]<=r.start]):
            if p0[:len(top)]==top and p0[len(p0)-len(ls):]==ls: s.table(r,a,u.key,p0); return
        for b0,p0 in u.segs:
            if p0[:len(top)]==top and p0[len(p0)-len(ls):]==ls: s.table(r,a,u.key,p0); return
        for p in [x for j in range(i-1,max(-1,i-7),-1) for x in reversed(done[j] or []) if x.head in('sub','sec','para') and x.key]:
            if tryall(p.act,[(p.key,ls),(re.match(r'(?:Sch\w*:)?[^(]+',p.key).group(0),ls)]): return
        if u.treaty: return rel('treaty text: number not separately printed')
        return miss(a,u.key,top+ls)
    def explain(s,a,u,r,act,k,ls,quoted,amend):
        """Why a target is absent, when the text itself shows it. Otherwise the class stays "not found"."""
        if r.status!='missing' or r.why not in('not found','deleted','omitted here as spent'): return
        if r.why!='not found':
            sv=s.saving(a)
            if act.id in sv: r.why='saved: read as before its repeal, by '+sv[act.id]
            return
        if quoted: 
            r.status='unclear'; r.why='inside quoted or replacement text'; return
        if not u.at(r.start) and re.match(r'\(\w{1,5}\) ',u.text[u.text.rfind('\n',0,r.start)+1:]) and u.text.rfind('\n',0,r.start)>0 and act is a: # numbering lost inside a long quotation
            r.status='unclear'; r.why='inside quoted or replacement text'; return
        sv=s.saving(a)
        if act.id in sv: r.why='saved: read as before its repeal, by '+sv[act.id]; return
        if re.match(r'[^;]{0,170}?\b(?:before|until|prior to|on or after) (?:\d{1,2} [A-Z][a-z]+ \d{4}|(?:that|the|its) (?:date|commencement|appointed|day|repeal))',u.text[r.end:r.end+260].replace('\n',' ')): r.why='cited for things done before a stated date'; return
        if amend and act is not a and amend.setkind=='amend': r.why='text being amended, now changed'; return
        if act is a and (re.search(r'\b(?:a |any |the )reference (?:\([^)]*\) )?(?:in (?:that|those|the) [^.;]{0,60})?to (?:section |sections |subsection |subsections |paragraph |Part |Division )[^.;]{0,30}$',u.text[max(0,r.start-120):r.start]) or re.match(r'\W{0,3} is a reference to',u.text[r.end:r.end+20])): r.why='words of another Act, read with changes'; return
        near=u.text[max(0,r.start-1500):r.end+300]
        if re.search(r'(?i)\b(?:first|second|third) column\b|\bcolumn —|provision of (?:the )?[\w ]{0,25}paragraph of',near) and (u.sch or 'Paragraph of' in near) and len(re.findall(r'\n',u.text[max(0,r.start-60):r.end+60]))<3 and not re.search(r'\bPART \d',k): r.status='unclear'; r.why='table whose columns the PDF reader ran together'; return
        if u.sch and act is not a and amend and amend.setkind=='head': r.status='unclear'; r.why='list of offences: heading and Act do not line up'; return
        if k.startswith('Sch') and k.split(':')[0] not in act.units: r.why='Schedule cited but not in the printed text'; 
        n=k.split('(')[0]
        if act is not a and a.passed and (act.id,n) in s.later: r.why='target added or changed after 2021'; return
        if act is not a and a.passed and act.passed=='' and re.search('[A-Z]$',n): r.why='target may be newer than 2021'
        # numbering gap: the sibling before and the sibling after are both there
        if k.split(':')[0] in act.units and act.units[k.split(':')[0]].partial: r.why='start of this Schedule lost by the PDF reader'; return
        if k in act.units and ls:
            U=act.units[k]
            for z in range(len(ls)):
                if ls[:z+1] not in U.nodes:
                    x=ls[z][1:-1]; sib={q[z][1:-1] for q in U.nodes if len(q)>z and q[:z]==ls[:z]}
                    g=False
                    if x.isdigit(): g=str(int(x)-1) in sib and str(int(x)+1) in sib or (x=='1' and '2' in sib)
                    elif len(x)==1 and x.isalpha(): g=chr(ord(x)-1) in sib and chr(ord(x)+1) in sib or (x in 'aA' and chr(ord(x)+1) in sib)
                    elif x in ROMAN: inv={v:q for q,v in ROMAN.items()}; g=inv.get(ROMAN[x]-1) in sib and inv.get(ROMAN[x]+1) in sib
                    if g: r.why='number skipped in the printed text'
                    break
        elif k in act.units and getattr(act.units[k],'partial',False): pass
        elif k.startswith('Sch') and k not in act.units:
            m=re.match(r'Sch(\d+)$',k); hs=[int(x[3:]) for x in act.units if re.match(r'Sch\d+$',x)]
            if m and hs and int(m.group(1))<max(hs): r.why='number skipped in the printed text'

def run():
    S=Resolver(); rows=[]
    for a in S.A.values():
        for u in a.units.values():
            for r in S.unit(a,u): rows.append((a,u,r))
    return S,rows
def row(a,u,r):
    t=u.text
    return dict(act=a.id,unit=u.key,file=u.file,src=u.full(u.at(r.start)),pos=r.start,head=r.head,words=r.words,status=r.status,why=r.why or '',target_act=r.act.id if r.act else '',target=r.key or '',hist=bool(r.hist),context=t[max(0,r.start-200):r.start].replace('\n',' ¶ ')+'⟦'+t[r.start:r.end]+'⟧'+t[r.end:r.end+200].replace('\n',' ¶ '))
if __name__=='__main__':
    S,rows=run()
    with open(sys.argv[1],'w') as f:
        for x in rows: f.write(json.dumps(row(*x),ensure_ascii=False)+'\n')
    print(len(rows)); C=collections.Counter((r.status,r.why) for _,_,r in rows)
    for k,v in C.most_common(): print(v,k)
