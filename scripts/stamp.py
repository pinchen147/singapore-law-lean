"""Keeps data/dates.json: when each finding was first published and when its words last changed.
Run it after publish_findings.py. The site uses these dates in its sitemap and structured data.
  python3 scripts/stamp.py [YYYY-MM-DD]"""
import datetime, hashlib, json, pathlib, sys
data = pathlib.Path(__file__).resolve().parent.parent / 'data'
file = data / 'dates.json'
today = sys.argv[1] if len(sys.argv) > 1 else datetime.date.today().isoformat()
old = json.loads(file.read_text()) if file.exists() else {}
new = {}
for f in json.loads((data / 'findings.json').read_text()):
    mark = hashlib.sha256(json.dumps(f, sort_keys=True, ensure_ascii=False).encode()).hexdigest()[:12]
    was = old.get(f['id'])
    new[f['id']] = was if was and was['hash'] == mark else {'published': was['published'] if was else today, 'modified': today, 'hash': mark}
file.write_text(json.dumps(new, indent=1) + '\n')
print(f"{len(new)} findings, {sum(new[k] != old.get(k) for k in new)} stamped {today}")
