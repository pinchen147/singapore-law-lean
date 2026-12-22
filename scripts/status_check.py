#!/usr/bin/env python3
"""Does every published finding say so when the law it quotes has not started?

    python3 scripts/status_check.py            every finding
    python3 scripts/status_check.py B09 R1     only these batches

Reads data/commencement.json. A quoted provision is "waiting" when its Act is "not in force" or "unknown", or when its
file is in the Act's "waiting" list (parts of a started Act with no start notice). Then the title or the summary must say
that it has not started, and so must "current". It also fails when a quoted Act of 2020 or later has no entry, or when a
published field still says that we do not know a date that is on record. Exit code: 0 clean, 1 something to fix."""
import glob, json, os, re, sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
WAITING = re.compile(r"\b(not|n't|never|yet to) (yet )?(been )?(start|in force|commence)|no (start )?(notice|date)[^.]*(start|found)"
                     r"|could not (confirm|find)[^.]*start", re.I)
NO_DATE = re.compile(r"start dates?( is| was| are)? not (in|known)|not in (our|the) (files|sources) |no known start|date not in|"
                     r"could not (check|confirm)[^.]*\b(the|either) act has started|start date was not", re.I)

def main(only):
    dates = json.load(open(os.path.join(ROOT, 'data', 'commencement.json')))
    total = bad = waiting = 0
    for path in sorted(glob.glob(os.path.join(ROOT, 'findings', '*.verified.json'))):
        if only and os.path.basename(path).split('.')[0] not in only: continue
        for f in json.load(open(path)):
            if f['verdict'] == 'killed': continue
            total += 1; wrong = []
            head = f['title'] + ' ' + f['summary']; current = f.get('current') or ''
            late = set()
            for p in f['provisions']:
                if not re.match(r'20\d\d/', p['act']): continue
                d = dates.get(p['act'])
                if not d:
                    if p['act'] >= '2020': wrong.append(f"no start date on record for {p['act']}")
                elif d['status'] in ('not in force', 'unknown') or p['file'] in d.get('waiting', []):
                    late.add(f"{p['act']} {p['file']}")
            if late:
                waiting += 1
                if not WAITING.search(head): wrong.append('title and summary do not say it has not started: ' + ', '.join(sorted(late)))
                if not WAITING.search(current): wrong.append('"current" does not say it has not started: ' + ', '.join(sorted(late)))
            if NO_DATE.search(head + ' ' + current): wrong.append('says a start date is unknown to us')
            bad += bool(wrong)
            for w in dict.fromkeys(wrong): print(f"{f['id']}: {w}")
    print(f'{total - bad} of {total} findings agree with the start dates; {waiting} quote law that has not started; {bad} to fix')
    return 1 if bad else 0

if __name__ == '__main__': sys.exit(main(sys.argv[1:]))
