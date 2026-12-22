"""Reads the Acts (lexifina/singapore-law) into sections, subsections and paragraphs."""
import os,re,glob,collections
ROOT=os.environ.get('SG_LAW','lex')
def key(n):
    m=re.match(r'0*(\d+)([a-z]*)$',n); return m.group(1)+m.group(2).upper()
class Act:
    def __init__(s,path):
        s.id=os.path.basename(path); s.path=path; s.prov={}; s.sched={}; s.title=''
        for f in sorted(glob.glob(path+'/*.md')):
            b=os.path.basename(f)[:-3]; t=open(f).read()
            if re.match(r'(section|article)-0*\d+[a-z]*$',b): s.prov[key(b.split('-',1)[1])]=t
            elif b.startswith('schedule'): s.sched[b]=t
            elif b=='title':
                s.title=t
                m=re.search(r'^(.*\b(?:ACT|CODE|CONSTITUTION|ORDINANCE|CHARTER)\b.*)$',t,re.M); s.name=(m.group(1).strip() if m else s.id)
        if not hasattr(s,'name'): s.name=s.id
def acts(sub='acts'):
    return {a.id:a for a in (Act(p) for p in sorted(glob.glob(f'{ROOT}/{sub}/*'))) if a.prov}
def subs(t):
    """Subsections of a provision: label -> text. A provision without them has the single label ''."""
    out=collections.OrderedDict(); cur=''; body=t.split('\n',1)[1] if '\n' in t else ''
    body=re.sub(r'^(Part|Chapter|Division):.*$','',body,flags=re.M)
    for p in body.split('\n\n'):
        p=p.strip()
        m=re.match(r'\((\d+[A-Z]*)\)\s',p)
        if m: cur=m.group(1)
        if p: out[cur]=out.get(cur,'')+p+'\n'
    return out
def paras(st):
    """Top-level paragraph labels, by position: (a), (b), ... (aa), (ba)."""
    return re.findall(r'(?:^|\n|—\s*|\s)\(([a-z]{1,3})\)\s',st)
