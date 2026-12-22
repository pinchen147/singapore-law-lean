"""Checks a findings file: every quote must be in the law it cites. Usage: SG_LAW=... python3 quotes.py findings/NN.json"""
import json,sys,os,re,glob
from law import ROOT
def n(s): return re.sub(r'[^a-z0-9$%]+',' ',s.lower()).strip()
bad=0; F=json.load(open(sys.argv[1]))
for f in F:
    for q in f['provisions']:
        p=f"{ROOT}/{'acts-as-passed/' if re.match(r'20[0-9][0-9]/',q['act']) else 'acts/'}{q['act']}/{q['file']}.md"
        if not os.path.exists(p): print(f['id'],'NO FILE',p); bad+=1; continue
        t=n(open(p).read())
        for part in q['quote'].split('…'):
            if len(n(part))<8 or n(part) not in t: print(f['id'],'QUOTE NOT FOUND',q['file'],part[:90]); bad+=1
print(len(F),'findings',bad,'bad'); sys.exit(bad>0)
