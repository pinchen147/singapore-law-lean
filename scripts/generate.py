"""Writes the Lean for every Act, and data/acts.json, from the law text.

  acts/Tables/X.lean   every provision of Act X, and a proof that the table is in order
  acts/X.lean          every cross-reference in Act X, and the theorems about them
  acts/All.lean        imports every Act and proves the grand totals
Usage: SG_LAW=... python3 scripts/generate.py [output folder, default the repository]
       SG_LAW=... python3 scripts/generate.py --check    compare the files here with the law text, write nothing"""
import sys,os,json,collections,tempfile,filecmp,shutil,glob
import resolve
from reasons import reason,REASONS

# Why a reference is not looked up: label in resolve.py -> constructor of Law.Why
OUTSIDE={'earlier version of the law':'earlierVersion','earlier law':'earlierLaw','Act not in the collection':'notHeld','amending Act, not a principal Act':'amendingAct',
 'foreign or imperial law':'foreignLaw','treaty or international text':'treaty','subsidiary legislation':'subsidiary','clause of a Bill, contract or other document':'otherDocument',
 'Part of a register, form, licence or other document':'otherDocument','grade of public officers, not a Division of an Act':'otherDocument','note that the numbers are unused':'unusedNumber'}
UNCLEAR={'inside quoted or replacement text':'quotedText','unclear which Act':'unclearAct','treaty text: number not separately printed':'treatyNumbering',
 'Division number used in several Parts':'severalDivisions','Subdivision number used in several Parts':'severalDivisions','subsection cited inside a Schedule':'scheduleSubsection',
 '“that paragraph” has no clear antecedent':'noAntecedent','“that section” has no clear antecedent':'noAntecedent','Part or Division of something else':'otherPart',
 'numbered paragraph without its Schedule':'noSchedule','number not readable':'unreadable','table whose columns the PDF reader ran together':'brokenTable','list of offences: heading and Act do not line up':'brokenTable'}
def wrap(names,width=110):
    out=[]; line=''
    for n in names:
        if line and len(line)+len(n)+1>width: out.append(line); line=n
        else: line=f'{line} {n}' if line else n
    return '\n'.join(out+[line])
def clean(w): return ' '.join(w.replace('"',"'").replace('\\','').replace('|','').split())
def comment(s): return s.replace('-/','- /').replace('/-','/ -')

def build(out):
    S,rows=resolve.run(); A=S.A
    by=collections.defaultdict(list)
    for a,u,r in rows: by[a.id].append((u,r))
    os.makedirs(f'{out}/acts/Tables',exist_ok=True); os.makedirs(f'{out}/data',exist_ok=True)
    data=[]; T=[0]*5; tally=collections.Counter()
    for a in A.values():
        # text left standing under a deleted number belongs to the provision above it
        def stand(u,r):
            p=u.at(r.start)
            while p and u.full(p) in a.gone: p=p[:-1]
            return u.full(p)
        by[a.id]=R=[(u,r,stand(u,r)) for u,r in by[a.id]]; src={x for _,_,x in R}
        gone=sorted(k for k in a.gone if k not in src and k in a.nodes); g=set(gone); a.table=[k for k in a.nodes if k not in g]; a.table_set=set(a.table); a.deleted=gone
    for a in A.values():
        n=a.lean; R=by[a.id]
        full=f'{a.name}. {a.edition}.' if a.edition else f'{a.name}.'
        tab=f'''import Law
/-! {comment(full)} Every provision, in the order printed. -/
namespace Law.{n}

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order ({a.nfiles} files). -/
def source : String := "{a.sha}"

noncomputable def provisions : Table := table% "
{wrap(a.table)}"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel
'''
        if a.deleted: tab+=f'''
/-- Printed as deleted, repealed, omitted or spent. -/
noncomputable def deleted : Tree Nat := table% "
{wrap(a.deleted)}"

theorem deleted_absent : ∀ k ∈ deleted, ¬ k ∈ provisions := absent sorted (by decide +kernel)
'''
        open(f'{out}/acts/Tables/{n}.lean','w').write(tab+f'\nend Law.{n}\n')
        G=collections.OrderedDict(); O=[]; U=[]; broken=[]; explained=[]
        for u,r,at in R:
            w=clean(r.words)
            assert not(r.status=='missing' and r.key in r.act.table_set), (a.id,at,r.key)
            if r.status in('ok','missing'):
                x=G.setdefault(r.act.id,([],[])); x[0].append(f'{at} | {w} | {r.key}')
                if r.status=='missing':
                    why,note=reason(a.id,at,r.act.id,r.key,r.why); r.why=why
                    x[1].append(f'{at} | {w} | {r.key} | {why}')
                    d=resolve.row(a,u,r); t=u.text; s0=max(0,r.start-110); e0=min(len(t),r.end+90)
                    q=' '.join(t[s0:e0].split()); q=(('… '+q.split(' ',1)[1]) if s0 else q); q=(q.rsplit(' ',1)[0]+' …') if e0<len(t) else q
                    (broken if why=='fault' else explained).append(dict(where=u.file,at=at,cites=r.key if r.act is a else f'{r.act.name}, {r.key}',quote=q,reason=why,note=note or REASONS[why]))
            else: (O if r.status=='outside' else U).append(f'{at} | {w} | '+(OUTSIDE if r.status=='outside' else UNCLEAR)[r.why])
            tally[r.status,r.why]+=1
        G=collections.OrderedDict(sorted(G.items(),key=lambda z:z[0]!=a.id))
        miss=sum(len(x[1]) for x in G.values()); look=sum(len(x[0]) for x in G.values()); c=[len(a.table),look,miss,len(O),len(U)]
        T=[x+y for x,y in zip(T,c)]
        f=''.join(f'import {m}\n' for m in ['Law',f'Tables.{n}']+[f'Tables.{A[k].lean}' for k in G if k!=a.id])
        f+=f'/-! {comment(full)} {len(R)} cross-references, each written `where it stands | the words used | what it cites`. -/\nnamespace Law.{n}\n'
        proofs=[]
        for k,(refs,ms) in G.items():
            t=A[k]; own=k==a.id; p='own' if own else 'to'+t.lean
            f+=f'\n/-- To {"provisions of this Act" if own else comment(t.name)}. -/\nnoncomputable def {p} : Tree Ref := refs% "\n'+'\n'.join(refs)+'"\n'
            if ms: f+=f'\n/-- Of those, the ones whose target is not there, and why. Only `fault` is called broken. -/\nnoncomputable def {p}Missing : Tree Ref := refs% "\n'+'\n'.join(ms)+'"\n'
            m=f'{p}Missing' if ms else '.nil'; tb='provisions' if own else f'{t.lean}.provisions'
            st=f'Checked provisions {tb} {p} {m}'; proofs.append((st,p))
            f+=f'\ntheorem {p}_checked : {st} :=\n  checked {"sorted" if own else t.lean+".sorted"} (by decide +kernel)\n'
        for nm,L,doc in (('outside',O,'Point to something this collection does not hold as a table.'),('unclear',U,'Not settled by the words as printed, so not looked up.')):
            if L:
                f+=f'\n/-- {doc} -/\nnoncomputable def {nm} : Tree Aside := aside% "\n'+'\n'.join(L)+f'"\n\ntheorem {nm}_placed : Placed provisions {nm} := placed (by decide +kernel)\n'
        size=lambda xs: ' + '.join(xs) or '0'
        f+=f'\ndef counts : Counts := ⟨{", ".join(map(str,c))}⟩\n\n/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/\ntheorem counted : counts = ⟨provisions.size, {size([p+".size" for _,p in proofs])}, {size([p+"Missing.size" for (_,p),x in zip(proofs,G.values()) if x[1]])}, {"outside.size" if O else 0}, {"unclear.size" if U else 0}⟩ := by\n  decide +kernel\n'
        f+=f'\n#print axioms counted\n'+''.join(f'#print axioms {p}_checked\n' for _,p in proofs)+f'\nend Law.{n}\n'
        open(f'{out}/acts/{n}.lean','w').write(f)
        data.append(dict(id=a.id,name=a.name,edition=a.edition,sections=a.sections,refs=len(R),broken=broken,explained=explained,outside=len(O),unclear=len(U),provisions=len(a.table),sha256=a.sha,lean=f'acts/{n}.lean'))
    L=[a.lean for a in A.values()]
    f=''.join(f'import {n}\n' for n in L)+f'/-! All {len(L)} Acts together. -/\nnamespace Law\n\ndef acts : List Counts := [\n'+',\n'.join(f'  {n}.counts' for n in L)+f']\n\n/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/\ntheorem totals : acts.length = {len(L)} ∧ acts.foldr Counts.add ⟨0, 0, 0, 0, 0⟩ = ⟨{", ".join(map(str,T))}⟩ := by\n  decide +kernel\n\n#print axioms totals\n\nend Law\n'
    open(f'{out}/acts/All.lean','w').write(f)
    json.dump(data,open(f'{out}/data/acts.json','w'),ensure_ascii=False,indent=1); open(f'{out}/data/acts.json','a').write('\n')
    return tally,T,len(L)

def files(d): return {os.path.relpath(p,d) for p in glob.glob(f'{d}/acts/**/*.lean',recursive=True)}-{'acts/Law.lean'}|{'data/acts.json'}
if __name__=='__main__':
    root=os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
    if sys.argv[1:]==['--check']:
        with tempfile.TemporaryDirectory() as d:
            build(d); a,b=files(d),files(root); bad=sorted(a^b)+[x for x in sorted(a&b) if not filecmp.cmp(f'{d}/{x}',f'{root}/{x}',False)]
        print('law text and Lean files agree' if not bad else f'{len(bad)} files differ from the law text: '+', '.join(bad[:10])); sys.exit(bool(bad))
    out=sys.argv[1] if len(sys.argv)>1 else root
    tally,T,n=build(out); N=sum(tally.values())
    print(f'{n} Acts, {T[0]} provisions, {N} references')
    for (s,w),c in tally.most_common(): print(f'{c:7} {s:8} {w}')
