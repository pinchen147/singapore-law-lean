"""Writes the points of the 61st-day chart in data/hero.json, computed by Lean from cases/B01_01.lean.
Usage: LEAN_BIN=... python3 scripts/hero_points.py"""
import json,os,re,subprocess,tempfile
ROOT=os.path.join(os.path.dirname(os.path.abspath(__file__)),'..'); WAGES=[1000,500,2000]
src=open(f'{ROOT}/cases/B01_01.lean').read()+'''
open B01_01 in
def rows (wage : Nat) : List (List Int) := (List.range 41).map fun i =>
  let d : Nat := i + 40
  [(d : Int), ((visitorTax d (wage * d) / 1000 : Nat) : Int), takeHome wage d / 1000,
   (takeHome wage d - takeHome wage 60) / 1000]
#eval ['''+', '.join(f'rows {w}' for w in WAGES)+']\n'
with tempfile.TemporaryDirectory() as t:
    open(t+'/h.lean','w').write(src)
    r=subprocess.run([os.environ['LEAN_BIN']+'/lean',t+'/h.lean'],capture_output=True,text=True)
if r.returncode: raise SystemExit(r.stdout+r.stderr)
R=json.loads(r.stdout[r.stdout.index('[['):])
i=[p[0] for p in R[0]].index(60)
h=json.load(open(f'{ROOT}/data/hero.json'))
s=next(s for s in h['slides'] if s['finding']=='B01-01')
for w,pts,sc in zip(WAGES,R,s['chart']['scenarios']):
    sc.update(points=pts,drop=[i,i+1],start=i+1); sc['marks'][0]['point']=i
json.dump(h,open(f'{ROOT}/data/hero.json','w'),ensure_ascii=False,indent=1)
print([p for p in R[0] if p[0] in (60,61,70,71)])
