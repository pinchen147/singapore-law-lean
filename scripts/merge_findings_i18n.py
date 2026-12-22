"""Joins translated chunks into i18n/findings.<lang>.json and checks them against the English.
Usage: python3 scripts/merge_findings_i18n.py CHUNK_DIR"""
import json,glob,re,sys,os
ROOT=os.path.join(os.path.dirname(os.path.abspath(__file__)),'..'); F={x['id']:x for x in json.load(open(ROOT+'/data/findings.json'))}
SCRIPT={'zh-hans':r'[\u4e00-\u9fff]','zh-hant':r'[\u4e00-\u9fff]','ta':r'[\u0b80-\u0bff]','ms':r'[a-z]'}; bad=0
digits=lambda s:sorted(set(n.replace(',','').rstrip('.') for n in re.findall(r'\d[\d,]*(?:\.\d+)?',s)))
for l,pat in SCRIPT.items():
    T={}
    for f in sorted(glob.glob(f'{sys.argv[1]}/{l}.*.json')): T.update(json.load(open(f)))
    for i,x in F.items():
        t=T.get(i)
        if not t: print(l,i,'missing'); bad+=1; continue
        for k in ('title','summary','example','caveat'):
            if not x[k]: continue
            if not t.get(k) or not re.search(pat,t[k]): print(l,i,k,'empty or wrong script'); bad+=1
            else:
                lost=[n for n in digits(x[k]) if len(n)>2 and n not in digits(t[k]) and n not in t[k].replace(',','')]
                if lost: print(l,i,k,'numbers missing',lost); bad+=1
        if len(t.get('assumptions') or [])!=len(x['assumptions'] or []): print(l,i,'assumptions count'); bad+=1
    json.dump({i:T[i] for i in F if i in T},open(f'{ROOT}/i18n/findings.{l}.json','w'),ensure_ascii=False,indent=1)
print(bad,'problems')
