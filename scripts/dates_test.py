#!/usr/bin/env python3
"""Does what each finding says about start dates agree with data/commencement.json?

    python3 scripts/dates_test.py                          every finding that was not dropped
    python3 scripts/dates_test.py --starts FILE --findings DIR    the same on other copies

Reads "current", title, summary, example and caveat, sentence by sentence. It fails when
  1. a sentence gives a start date that is on record for none of the Acts it speaks of, or not for the section it names
  2. it says a start is unknown, or that something has not started, when its date is on record
  3. it says a section with no start date is in force
  4. it calls something in force from a date after 23 December 2026
  5. the record contradicts itself. Exit code: 0 clean, 1 something to fix."""
import glob, json, os, re, sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
TODAY = '2026-12-23'
MONTHS = 'January February March April May June July August September October November December'.split()
ACTS = re.compile(r'\bActs? ((?:\d+(?:, | and )?)+) of (20\d\d)')
STARTED = r"in force|took effect|takes? effect|came into (?:force|operation)|commenced|started|effective"
SAYS = re.compile(rf"\b(?:{STARTED}|starts? on|from)\b", re.I)
UNKNOWN = re.compile(r"no (?:start|commencement) (?:notice|date)(?! had been published)|no confirmed start|no notice (?:was )?(?:found|starting)|found no (?:start )?notice|uncommenced as at|(?:could|did|do|does) not (?:confirm|find|separately|be established)[^.]*"
                     r"|could not be (?:established|verified|confirmed)|unconfirmed|unverified|not in the collection|assumes s \d", re.I)
WAITING = re.compile(r"\b(?:not|n't|never|yet to) (?:yet )?(?:been )?(?:start|in force|commence)", re.I)
LIVE = re.compile(r"\b(?:in force (?:since|from)|took effect|came into (?:force|operation)|commenced on)\b", re.I)

def iso(text):
    """Every full date in a sentence, as 2026-05-01. "14 April and 1 December 2026" gives two."""
    out = []; text = re.sub(r'\b(?:after|as of|as at|by|before|(?:sales|accidents|dated) (?:from|after)) \d{1,2} \w+ 20\d\d', '', text)
    text = re.sub(r'(\d{1,2} (?:%s)) and (\d{1,2} (?:%s)) (20\d\d)' % ('|'.join(MONTHS), '|'.join(MONTHS)), r'\1 \3 and \2 \3', text)
    text = re.sub(r'(\d{1,2} (?:%s)) to (\d{1,2} (?:%s)) (20\d\d)' % ('|'.join(MONTHS), '|'.join(MONTHS)), r'\1 \3 to \2 \3', text)
    for d, m, y in re.findall(r'\b(\d{1,2}) (%s) (20\d\d)' % '|'.join(MONTHS), text): out.append((f'{y}-{MONTHS.index(m) + 1:02d}-{int(d):02d}'))
    return out

def numbers(text):
    """Section numbers in "ss 72 to 74 and 79(1)", or paragraph numbers after "paragraph"."""
    out = set()
    for run in re.findall(r'\b(?:ss?|[Ss]ections?|paras?|[Pp]aragraphs?) ((?:\d+[A-Z]*(?:\(\w+\))*(?:, | and | to |, and )?)+)', text):
        run = re.sub(r'\([^)]*\)', '', run)
        for a, b in re.findall(r'(\d+)[A-Z]*(?: to (\d+))?', run): out |= set(range(int(a), int(b or a) + 1))
    return out

def sentences(text):
    return [x for x in re.split(r'(?<=[.;?!])\s+(?=[A-Z“"\'a-z])', text) if x]

def check(f, starts, by):
    wrong = []; current = f.get('current') or ''
    mentioned = [by[f'{y}/{int(n):03d}'] for ns, y in ACTS.findall(current) for n in re.findall(r'\d+', ns) if f'{y}/{int(n):03d}' in by]
    mine = list(dict.fromkeys(mentioned + [k for k, e in starts.items() if f['id'] in e['findings']]))
    def parts(k): return starts[k].get('parts', {}).get(f['id'], [])
    def dates(k):
        e = starts[k]; own = {p['date'] for p in parts(k) if p['date']}
        return own or {e['date']} | set(re.findall(r'20\d\d-\d\d-\d\d', e.get('sections') or ''))
    for field in ('current', 'title', 'summary', 'example', 'innocent'):
        last = []
        for s in sentences(f.get(field) or ''):
            named = [by[f'{y}/{int(n):03d}'] for ns, y in ACTS.findall(s) for n in re.findall(r'\d+', ns) if f'{y}/{int(n):03d}' in by]
            acts = named or last or mine
            if named: last = named
            if not acts: continue
            nums = numbers(s); hit = [p for k in acts for p in parts(k) if numbers(p['sections']) & nums]
            show = f'{field}: "{s[:170]}"'
            if SAYS.search(s) and re.search(STARTED + '|starts? on', s, re.I) and not WAITING.search(s) and not UNKNOWN.search(s):
                allowed = {d for k in (acts if named else mine) for d in dates(k)}
                for d in iso(s):
                    if field != 'current' and d < '2022': continue  # older history, not the newer Acts on record
                    if d not in allowed: wrong.append(f'gives {d}, but the record has {", ".join(sorted(x for x in allowed if x)) or "no date"}. {show}')
                    elif hit and len(acts) == 1 and len(hit) == 1 and hit[0]['date'] and hit[0]['date'] != d and hit[0]['date'] not in iso(s): wrong.append(f"{hit[0]['sections']} started on {hit[0]['date']}, not {d}. {show}")
                    if d > TODAY and LIVE.search(s): wrong.append(f'calls {d} in force. {show}')
                if LIVE.search(s) and hit and all(not p['date'] for p in hit) and len(acts) == 1: wrong.append(f"says {hit[0]['sections']} is in force, but it has not started. {show}")
                if named and len(acts) == 1 and not hit and iso(s) and parts(acts[0]) and re.search(r'\bAct \d+ of 20\d\d (?:has been in force|started|came into force|took effect)', s) and len({p['date'] for p in parts(acts[0])}) == 1 and parts(acts[0])[0]['date'] not in iso(s):
                    wrong.append(f"dates the whole Act, but the part used here started on {parts(acts[0])[0]['date']}. {show}")
            if UNKNOWN.search(s) and re.search(r'start|commenc|date|notice|force|unconfirmed|unverified|effect', s, re.I):
                known = [p for p in hit if p['date']] if hit else [p for k in acts for p in (parts(k) or [{'sections': 'the Act', 'date': starts[k]['date']}]) if p['date']]
                settled = [p for p in hit if not p['date'] and p.get('start') != 'none'] or [k for k in acts if starts[k]['status'] == 'not in force']
                if known and not (hit and len(known) < len(hit)): wrong.append(f"says the start is unknown, but {known[0]['sections']} is on record for {known[0]['date']}. {show}")
                elif settled: wrong.append(f'says the start is unknown, but the Gazette shows it has not started. {show}')
            elif WAITING.search(s) and hit and len(acts) == 1 and all(p['date'] and p['date'] <= TODAY for p in hit):
                wrong.append(f"says it has not started, but {hit[0]['sections']} started on {hit[0]['date']}. {show}")
    for s in sentences((f.get('title') or '') + ' ' + (f.get('summary') or '')):
        if re.search(r'as far as we could (?:find|tell|confirm)', s, re.I) and re.search('start', s): wrong.append(f'vague: "{s[:170]}"')
    return list(dict.fromkeys(wrong))

def record(starts):
    wrong = []
    for k, e in starts.items():
        if e['status'] == 'in force' and (not e['date'] or e['date'] > TODAY): wrong.append(f'{k}: in force, but dated {e["date"]}')
        if e['status'] in ('not in force', 'unknown') and e['date']: wrong.append(f'{k}: {e["status"]}, but dated {e["date"]}')
        late = {int(x[8:11]) for x in e.get('waiting', []) if x.startswith('section-')}
        for i, ps in e.get('parts', {}).items():
            for p in ps:
                if p['date'] and p['date'] <= TODAY and '(' not in p['sections'] and numbers(p['sections']) & late: wrong.append(f"{k}: {p['sections']} is dated for {i} and also waiting")
                if p['date'] and e['status'] in ('not in force', 'unknown'): wrong.append(f"{k}: {p['sections']} is dated, but the Act is {e['status']}")
        if e['status'] == 'partly in force':
            for i in e['findings']:
                if i not in e.get('parts', {}): wrong.append(f'{k}: partly in force, but the part {i} uses has no date of its own')
    return wrong

def main(args):
    def option(name, default): return args[args.index(name) + 1] if name in args else default
    starts = json.load(open(option('--starts', os.path.join(ROOT, 'data', 'commencement.json'))))
    by = {k[:8]: k for k in starts}; bad = 0; total = 0
    for line in record(starts): print(line); bad += 1
    for path in sorted(glob.glob(os.path.join(option('--findings', os.path.join(ROOT, 'findings')), '*.verified.json'))):
        for f in json.load(open(path)):
            if f['verdict'] == 'killed': continue
            total += 1; wrong = check(f, starts, by); bad += len(wrong)
            for w in wrong: print(f"{f['id']}: {w}")
    print(f'{total} findings read, {bad} contradictions')
    return 1 if bad else 0

if __name__ == '__main__': sys.exit(main(sys.argv[1:]))
