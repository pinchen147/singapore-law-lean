// When did a newer Act start? Reads one entry of data/commencement.json for one finding.
//   on: in force, with a date   in: partly in force, including the part the finding uses
//   out: partly in force, no start notice found for that part   part: partly in force, that part not known
//   not: not in force           none: no start notice found for any of it
export function startOf(entry, id, sections = []) {
  if (entry.status === 'in force') return 'on';
  if (entry.status === 'not in force') return 'not';
  if (entry.status === 'unknown') return 'none';
  const text = entry.sections ?? '';
  // "Whole Act, including ss 4 and 7, except s 34(c)"
  const whole = /^Whole Act\b(.*)$/.exec(text);
  if (whole && sections.length) return sections.some((n) => new RegExp(`except[^.]*\\b${n}\\b`).test(whole[1])) ? 'part' : 'in';
  // The clause that names the finding, such as "ss 32 and 38 (B04-12) are not among them; no later notice found".
  const clause = text.split(/\.\s+(?=[A-Zs])/).find((x) => x.includes(id));
  if (!clause) return 'part';
  return /\bnot\b|\bno\b|unconfirmed/i.test(clause) ? 'out' : 'in';
}
