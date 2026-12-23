// When did the part of a newer Act that a finding uses start? Reads one entry of data/commencement.json.
//   on: in force since a date   from: starts on a later date   not: not started   none: no start notice found
// "parts" names the sections a finding uses, each with its own date: null means not started, and "start": "none" means we
// found no notice but have not seen every one. Without "parts", the Act's own date and status apply.
export function startsOf(entry, id) {
  const say = (date) => (!date ? (entry.status === 'unknown' ? 'none' : 'not') : date > entry.checked ? 'from' : 'on');
  const parts = entry.parts?.[id];
  if (parts) return parts.map((p) => ({ ...p, start: p.start ?? say(p.date) }));
  return [{ date: entry.date, start: entry.status === 'partly in force' ? 'part' : say(entry.date) }];
}
// One word for the whole Act, seen from one finding.
export function startOf(entry, starts) {
  if (entry.status !== 'partly in force' || starts[0].start === 'part') return starts[0].start;
  return starts.every((x) => x.start === 'on') ? 'in' : starts.some((x) => x.start !== 'not') ? 'part' : 'out';
}
