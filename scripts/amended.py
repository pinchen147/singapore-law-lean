#!/usr/bin/env python3
"""What changed a section after our main text (31 December 2021)?

    python3 scripts/amended.py penal-code 377A
    python3 scripts/amended.py income-tax-act "Second Schedule"
    python3 scripts/amended.py sale-of-food-act            every change to the Act

Covers the Acts of 2022 to 2026, and what the main text leaves out of the Acts of 2020 and 2021 because it had not
started by then. Reads data/amendments.json (made by scripts/amendments.py). Exit code: 0 no change found, 1 changed, 2 unknown Act or section."""
import json, os, re, sys
import law

DATA = os.path.join(os.path.dirname(os.path.dirname(os.path.abspath(__file__))), 'data', 'amendments.json')

def changes(act, section=None):
    """(amending entry, change) pairs for one section, or for the whole Act. A repeal of the Act touches every section."""
    out = []
    for e in json.load(open(DATA)).get(act, []):
        for c in e['changes']:
            whole = not (c.get('section') or c.get('schedule') or c.get('other'))
            names = [c.get('section'), c.get('schedule'), c.get('other'), c.get('cited_as')]
            if section is None or whole or section.lower() in [n.lower() for n in names if n]: out.append((e, c))
    return out

def exists(act, section):
    d = os.path.join(law.ROOT, 'acts', act)
    if not os.path.isdir(d): return None
    m = re.match(r'(\d+)([A-Z]*)$', section)
    return not m or os.path.exists(os.path.join(d, f'section-{int(m[1]):03d}{m[2].lower()}.md'))

def main(argv):
    if not os.path.isdir(os.path.join(law.ROOT, 'acts')): print('Set SG_LAW to the law text folder first.'); return 2
    if len(argv) not in (1, 2): print(__doc__); return 2
    act = argv[0].strip('/').removeprefix('acts/'); section = argv[1] if len(argv) == 2 else None
    if section and re.match(r'(?i)(?:s|section)?\s*\d+[a-z]*$', section): section = re.sub(r'(?i)^(?:section|s)?\s*', '', section).upper()
    found = changes(act, section); there = exists(act, section or '')
    if not found:
        if there is None and act not in json.load(open(DATA)): print(f'No Act called {act}.'); return 2
        if section and there is False: print(f'{act} has no section {section} in the 2021 text, and no Act of 2020 to 2026 adds one.'); return 2
        print(f'{act} {section or ""}: no change found in the Acts of 2020 to 2026. Subsidiary legislation is not covered.'); return 0
    for e, c in found:
        what = c.get('section') and 'section ' + c['section'] or c.get('schedule') or c.get('other') or 'the whole Act'
        print(f"{act}, {what}: {c['how']} by {e['name']}, {'' if c['by'].startswith('schedule') else 'section '}{c['by']}")
        if c.get('waiting'): print('  passed before our main text but not in it, because it had not started by 31 December 2021')
        print(f"  file: acts-as-passed/{e['act']}\n  in force: {c['commencement']}\n  {c['quote']}\n")
    return 1

if __name__ == '__main__': sys.exit(main(sys.argv[1:]))
