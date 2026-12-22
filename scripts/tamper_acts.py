"""Corrupts the generated files one way at a time and confirms that Lean refuses each.

Usage: LEAN_BIN=... python3 scripts/tamper_acts.py [Act ...]     one Lean process, about two minutes"""
import sys,os,re,shutil,subprocess,tempfile
ROOT=os.path.dirname(os.path.dirname(os.path.abspath(__file__))); LEAN=os.path.join(os.environ['LEAN_BIN'],'lean') if os.environ.get('LEAN_BIN') else 'lean'
read=lambda p: open(p).read()

def lean(d,f):
    r=subprocess.run([LEAN,'-DwarningAsError=true','-o',f'build/{f}.olean',f'{f}.lean'],cwd=d,env={**os.environ,'LEAN_PATH':'build'},capture_output=True,text=True)
    return r.returncode==0,r.stdout+r.stderr
def block(t,name):
    """(start,end) of the text inside `def name ... % "..."`"""
    m=re.search(r'def '+name+r' : [^"]*"\n',t); return m.end(),t.index('"',m.end())
def edit(t,name,f): a,b=block(t,name); new=f(t[a:b]); assert new!=t[a:b],name; return t[:a]+new+t[b:]
def drop(word): return lambda x: re.sub(r'(?<!\S)'+re.escape(word)+r'(?!\S)','',x,count=1)

def trial(act):
    src=read(f'{ROOT}/acts/{act}.lean'); deps=re.findall(r'^import Tables\.(\w+)',src,re.M)
    out=[]
    with tempfile.TemporaryDirectory() as base:
        os.makedirs(f'{base}/Tables'); os.makedirs(f'{base}/build/Tables')
        for f in ['Law',act]+['Tables/'+d for d in deps]: shutil.copy(f'{ROOT}/acts/{f}.lean',f'{base}/{f}.lean')
        for f in ['Law']+['Tables/'+d for d in deps]+[act]:
            ok,log=lean(base,f); assert ok,(f,log)
        rows=lambda n: [l.split(' | ') for l in src[slice(*block(src,n))].strip().split('\n')]
        group=next(n for n in re.findall(r'def (\w+)Missing :',src)); other='own' if group!='own' else None
        mine=[r for r in rows('own')]; tgt=mine[len(mine)//2][2]
        foreign=re.findall(r'def to(\w+) : Tree Ref',src)
        gaps=[r[:3:2] for r in rows(group+'Missing')]; miss=next(r for r in rows(group+'Missing') if gaps.count(r[:3:2])==1); tabfile='Tables/'+(act if group=='own' else group[2:])
        def table(f,change): return {f:edit(read(f'{ROOT}/acts/{f}.lean'),'provisions',change)}
        T=[('remove a cited section from this Act',table(f'Tables/{act}',drop(tgt))),
           ('add a reference to a provision that does not exist',{act:edit(src,'own',lambda x:x+f'\n{mine[0][0]} | 9999 | 9999')}),
           ('add a reference standing in a provision that does not exist',{act:edit(src,'own',lambda x:x+f'\n9999 | 1 | {tgt}')}),
           ('drop an entry from the missing list',{act:edit(src,group+'Missing',lambda x:x.replace(' | '.join(miss)+('\n' if '\n' in x else ''),'',1))}),
           ('call a provision missing when it is there',{act:edit(src,group+'Missing',lambda x:x+'\n'+' | '.join(next(r for r in rows(group) if r[2] not in {m[2] for m in rows(group+'Missing')})))}),
           ('add an entry to the missing list that no reference makes',{act:edit(src,group+'Missing',lambda x:x+f'\n{mine[0][0]} | 9999 | 9999')}),
           ('invent the missing provision',table(tabfile,lambda x:x+' '+miss[2])),
           ('list a provision twice',table(f'Tables/{act}',lambda x:x+' '+tgt)),
           ('change the count of missing references',{act:re.sub(r'(def counts : Counts := ⟨\d+, \d+, )(\d+)',lambda m:m.group(1)+str(int(m.group(2))-1),src)})]
        if foreign:
            r=[x for x in rows('to'+foreign[0])][0]; T.insert(1,('remove a section that this Act cites from another Act',table('Tables/'+foreign[0],drop(r[2]))))
        if 'def deleted :' in read(f'{ROOT}/acts/Tables/{act}.lean'):
            t=read(f'{ROOT}/acts/Tables/{act}.lean'); w=t[slice(*block(t,'deleted'))].split()[0]; T.append(('list a deleted provision as if it were in force',table(f'Tables/{act}',lambda x:x+' '+w)))
        for what,files in T:
            for f,t in files.items():
                assert t!=read(f'{ROOT}/acts/{f}.lean'); open(f'{base}/{f}.lean','w').write(t)
            order=[f for f in files if f!=act]+[act]; hit=None
            for f in order:
                ok,log=lean(base,f)
                if not ok: hit=(f,log); break
            # refused for the right reason: the theorem about references, the order of the table, or the counts
            want='counts =' if 'count' in what else 'ordered provisions' if 'twice' in what else r'check\s+provisions|has\s+provisions'
            good=bool(hit and re.search(r'is false|\(kernel\)',hit[1]) and re.search(want,hit[1])); out.append(good)
            print(('REJECTED ' if good else 'ACCEPTED ' if not hit else 'OTHER ERROR ')+f'{act}: {what}'+('' if good or not hit else '\n'+hit[1][:600]),flush=True)
            for f in files: shutil.copy(f'{ROOT}/acts/{f}.lean',f'{base}/{f}.lean')
            for f in order: 
                ok,log=lean(base,f); assert ok,log
    return out
if __name__=='__main__':
    R=[x for a in (sys.argv[1:] or ['CoronersAct','IncomeTaxAct','InsolvencyRestructuringAndDissolutionAct']) for x in trial(a)]
    print(f'{sum(R)} of {len(R)} corruptions rejected by Lean'); sys.exit(not all(R))
