"""Puts i18n/hero.<lang>.json (English text -> translation) into data/hero.json. Usage: python3 scripts/merge_hero.py"""
import json,os
ROOT=os.path.join(os.path.dirname(os.path.abspath(__file__)),'..'); LANGS=['zh-hans','zh-hant','ms','ta']
T={l:json.load(open(f'{ROOT}/i18n/hero.{l}.json')) for l in LANGS if os.path.exists(f'{ROOT}/i18n/hero.{l}.json')}
h=json.load(open(f'{ROOT}/data/hero.json')); missing=set()
def walk(o):
    if isinstance(o,dict):
        if isinstance(o.get('en'),str):
            for l,t in T.items():
                if t.get(o['en']): o[l]=t[o['en']]
                else: o.pop(l,None); missing.add((l,o['en']))
            return
        for v in o.values(): walk(v)
    elif isinstance(o,list):
        for v in o: walk(v)
walk(h); json.dump(h,open(f'{ROOT}/data/hero.json','w'),ensure_ascii=False,indent=1)
print(sorted(T),len(missing),'missing'); [print(m) for m in sorted(missing)[:10]]
