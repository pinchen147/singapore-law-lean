"""Collects the findings that survived into data/findings.json. Those scored 1 or 2 out of 5 for interest stay
only in findings/, so the site is not buried in dull ones. Usage: python3 scripts/publish_findings.py"""
import glob,json,os
ROOT=os.path.join(os.path.dirname(os.path.abspath(__file__)),'..')
# What the page says about whether the law has changed, set by hand where the note in `current` is not enough to tell.
STATES=json.load(open(ROOT+'/data/states.json'))
out=[]; killed=dull=0
for f in sorted(glob.glob(ROOT+'/findings/*.verified.json')):
    for x in json.load(open(f)):
        if x['verdict']=='killed': killed+=1; continue
        if (x.get('wow') or 0)<3: dull+=1; continue
        lean=x.get('lean') or ''
        if lean and not os.path.exists(f'{ROOT}/cases/{lean}.lean'): raise SystemExit(f"{x['id']}: no proof file {lean}")
        out.append({k:x.get(k) for k in ('id','kind','title','summary','example','provisions','assumptions','current','wow')}
                   |({'state':STATES[x['id']]} if x['id'] in STATES else {})
                   |{'caveat':x.get('innocent',''),'lean':lean,'theorems':x.get('theorems') or []})
gone=set(STATES)-{x['id'] for x in out}
if gone or set(STATES.values())-{'same','changed','later','pending','new','waiting','unknown'}: raise SystemExit(f'data/states.json: check {sorted(gone)}')
out.sort(key=lambda x:(-(x['wow'] or 0),x['id']))
json.dump(out,open(ROOT+'/data/findings.json','w'),ensure_ascii=False,indent=1)
print(len(out),'published',dull,'kept in the repo only',killed,'killed',sum(1 for x in out if x['lean']),'with a proof')
