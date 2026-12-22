// Writes the made-up data in this folder. Every Act, section and finding here is fictional.
import fs from 'node:fs';
const dir = new URL('./', import.meta.url);
const put = (name, value) => fs.writeFileSync(new URL(name, dir), JSON.stringify(value, null, 1) + '\n');
let seed = 7;
const rand = (n) => (seed = (seed * 48271) % 2147483647) % n;
const slug = (s) => s.toLowerCase().replace(/[^a-z0-9]+/g, '-').replace(/^-|-$/g, '');

const subjects = ['Umbrella', 'Kite', 'Lantern', 'Paper Boat', 'Kopi Stall', 'Bubble Tea', 'Durian', 'Void Deck Chess', 'Rubber Band', 'Bicycle Bell', 'Tissue Packet', 'Mooncake', 'Satay', 'Songbird', 'Pinwheel', 'Rain Poncho', 'Tiffin Carrier', 'Marble', 'Ice Kacang', 'Jigsaw', 'Yo-yo', 'Clog', 'Wet Market Trolley', 'Sandcastle', 'Karaoke', 'Balloon', 'Chapteh', 'Five Stones', 'Paper Fan', 'Cassette Tape', 'Teh Tarik', 'Picnic Mat', 'Whistle', 'Flip-flop', 'Hammock', 'Doorbell', 'Birdcage', 'Button', 'Potted Plant', 'Snow Globe', 'Origami', 'Bamboo Pole', 'Roti Prata', 'Fishball', 'Abacus', 'Joss Paper', 'Bookmark', 'Toy Train', 'Garden Gnome', 'Clothes Peg', 'Lost Umbrella', 'Beach Ball', 'Stamp Album', 'Hopscotch', 'Mahjong Table', 'Rice Dumpling', 'Pandan Cake'];
const kinds = ['Tax', 'Savings Scheme', 'Housing', 'Road Traffic', 'Employment', 'Family Provision', 'Offences', 'Companies', '(Licensing)', 'Museum Board'];
const acts = [];
for (const [i, s] of subjects.entries()) for (const [j, k] of kinds.entries()) {
  const name = `${s} ${k} Act ${1948 + ((i * 7 + j * 13) % 74)}`;
  acts.push({ id: slug(name.replace(/ \d{4}$/, '')), name });
}
acts[17].name = 'Kite String, Paper Lantern and Other Airborne Amusements (Prevention of Entanglement and Compensation of Bystanders) Act 2014';
acts[17].id = 'kite-string-paper-lantern-and-other-airborne-amusements-prevention-of-entanglement-and-compensation-of-bystanders-act';

const amendments = {};
for (const [i, a] of acts.entries()) {
  a.edition = '2020 Revised Edition';
  a.sections = 4 + rand(180);
  a.refs = a.sections * 2 + rand(200);
  a.broken = Array.from({ length: i % 9 === 0 ? 1 + rand(7) : 0 }, () => {
    const n = 2 + rand(40), t = 50 + rand(150);
    return { reason: 'fault', note: 'The section was repealed; finding S01-03', where: rand(8) ? `section-${String(n).padStart(3, '0')}${rand(5) ? '' : 'a'}` : `schedule-0${1 + rand(3)}`, cites: `section ${t}(${1 + rand(4)})(b)`, quote: `A person who has given notice under section ${t}(2)(b) must return the item within 14 days after the date of the notice.` };
  });
  a.explained = Array.from({ length: i % 7 ? 0 : 1 + rand(3) }, () => ({ where: 'section-008', at: '8(4)', cites: 'Kite Tax Act 1967, 200A', quote: 'in force under section 200A immediately before 1 November 2007', reason: ['old law on purpose', 'spent', 'renumbered', 'a reason with no string'][rand(4)], note: '' }));
  a.outside = rand(5); a.unclear = rand(3);
  a.lean = `acts/${a.id.split('-').map((w) => w[0].toUpperCase() + w.slice(1)).join('')}.lean`;
  amendments[a.id] = rand(4) ? [] : Array.from({ length: 1 + rand(2) }, (_, n) => ({
    act: `202${2 + rand(5)}/00${n + 1}-sample-amendment-act`, name: `${subjects[rand(subjects.length)]} (Miscellaneous Amendments) Act 202${2 + rand(5)}`,
    sections: Array.from({ length: 1 + rand(4) }, () => String(2 + rand(60))), repeals: rand(25) === 0,
  }));
}
put('acts.json', acts);
put('amendments.json', amendments);

const P = (id, name, s, quote) => ({ act: id, file: `section-${String(parseInt(s)).padStart(3, '0')}`, label: `${name}, s ${s}`, quote });
const U = ['umbrella-tax-act', acts.find((a) => a.id === 'umbrella-tax-act').name];
const F = (kind, title, summary, provisions, more = {}) => ({ kind, title, summary, provisions, example: 'Take the smallest case. On one side of the line the person pays S$500. On the other side the same person pays S$2,000. The difference is S$1,500, for one extra day.', assumptions: ['The person holds one licence.', 'No exemption has been granted.'], caveat: 'The drafters may have wanted a simple line that is easy to enforce.', current: 'unchanged since 2021', lean: '', theorems: [], wow: 3, ...more });
const act = (id) => acts.find((a) => a.id === id);
const Q = (id, s, q) => P(id, act(id).name, s, q);
const findings = [
  F('cliff', 'Rent out one more umbrella and lose S$4,800', 'A stall that rents out 1,000 umbrellas pays no levy. At 1,001, the levy of S$4.80 applies to every umbrella from the first one, not only to the extra one.',
    [P(...U, '7(1)', 'a levy of $4.80 is payable on each umbrella rented out in the year'), P(...U, '7(2)(a)', 'No levy is payable by a person who rents out not more than 1,000 umbrellas in the year')],
    { wow: 5, lean: 'S01_01', example: 'At 1,000 umbrellas, rent of S$12 each brings in S$12,000 and the levy is nil. At 1,001 umbrellas, rent is S$12,012 and the levy is 1,001 × S$4.80 = S$4,804.80. The stall keeps S$7,207.20, which is S$4,792.80 less than before.', assumptions: ['Each umbrella rents for S$12.', 'The stall has no other relief.', 'The year is a full calendar year.'],
      theorems: ['one_more_costs: going from 1,000 to 1,001 umbrellas leaves the stall with S$4,792.80 less.', 'levy_is_zero_below: for every count up to 1,000 the levy is zero.'] }),
  F('penalty', 'Losing a borrowed kite is fined more than stealing one', 'Taking a kite carries a fine of up to S$1,000. Returning a borrowed kite late carries a fine of up to S$5,000.', [Q('kite-offences-act', '4(1)', 'shall be liable on conviction to a fine not exceeding $1,000'), Q('kite-offences-act', '9(3)', 'shall be liable on conviction to a fine not exceeding $5,000')], { wow: 5, lean: 'S01_02', theorems: ['late_exceeds_theft: the highest fine for a late return is greater than the highest fine for theft.'] }),
  F('contradiction', 'A lantern must be lit and unlit at 7 pm', 'One section requires every hung lantern to be lit from 7 pm. Another forbids a lit lantern until after 7 pm.', [Q('lantern-licensing-act', '5', 'must be lit from 7 p.m.'), Q('lantern-licensing-act', '12(2)', 'must not be lit until after 7 p.m.')], { wow: 4, current: 'changed' }),
  F('gap', 'A kopi stall with exactly 20 stools fits no licence', 'Small stalls have fewer than 20 stools. Large stalls have more than 20. The Act says nothing about 20.', [Q('kopi-stall-licensing-act', '3(1)', '“small stall” means a stall with fewer than 20 stools')], { wow: 4 }),
  F('order', 'Marry before you open the savings account, or lose the bonus', 'The bonus goes to an account held by a married person on the day it opens. Opening it a day earlier gives nothing.', [Q('mooncake-savings-scheme-act', '14ZB(2)(a)(iii)', 'who is married on the date on which the account is opened')], { wow: 4, current: 'unknown' }),
  F('reference', 'The appeal section sends you to a section that is not there', 'Section 31 lets a hawker appeal under section 88. The Act ends at section 60.', [Q('satay-companies-act', '31(4)', 'may appeal in the manner provided by section 88')], { wow: 3 }),
  F('oddity', 'It is an offence to whistle at a registered songbird', 'The offence has no exception for the owner of the bird, who also has a duty to train it.', [Q('songbird-offences-act', '8', 'Any person who whistles at a registered songbird shall be guilty of an offence')], { wow: 3 }),
  ...Array.from({ length: 41 }, (_, i) => F(['cliff', 'penalty', 'contradiction', 'gap', 'order', 'reference', 'oddity'][i % 7], `Sample result ${i + 8}: a ${subjects[i + 9].toLowerCase()} rule that turns on a single day`, 'One extra day moves the person from the small charge to the large one, although nothing else about the case has changed.', [Q(acts[(i * 11 + 3) % 570].id, String(3 + i), 'within 14 days after the date of the notice')], { wow: 1 + (i % 3) })),
].map((f, i) => ({ id: `S01-${String(i + 1).padStart(2, '0')}`, ...f }));
put('findings.json', findings);

// Each point is [umbrellas, levy, what the stall keeps, change against 1,000 umbrellas].
const counts = [...Array.from({ length: 17 }, (_, i) => 600 + i * 25), 1001, ...Array.from({ length: 28 }, (_, i) => 1025 + i * 25)];
const row = (levy) => (n) => { const l = levy(n); return [n, l, +(12 * n - l).toFixed(2), +(12 * n - l - 12000).toFixed(2)]; };
const at = (n) => counts.indexOf(n);
const law = counts.map(row((n) => (n > 1000 ? +(4.8 * n).toFixed(2) : 0)));
const choices = {
  title: { en: 'What happened to the kite?' },
  choices: [{ label: { en: 'What happened to the kite?' }, start: 'given', moves: 'kidney', options: [['given', 'Given away', 'self'], ['stolen', 'Stolen', 'child'], ['late', 'Returned late', 'spouse'], ['lost', 'Lost', 'friend']].map(([value, en, art]) => ({ value, label: { en }, art })) }],
  safe: { en: 'Allowed' }, bad: { en: 'An offence' }, verdicts: { lost: { en: 'An offence only if careless' } }, note: { en: 'For a first offence.' },
  states: { given: { bad: false, jail: 0, fine: 0 }, stolen: { bad: true, jail: 1, fine: 1000 }, late: { bad: true, jail: 12, fine: 5000 }, lost: { bad: false, jail: 0, fine: 200 } },
};
const songbirds = {
  title: { en: 'Whistles at one songbird' },
  stepper: { label: { en: 'Whistles' }, add: { en: 'Whistle again' }, remove: { en: 'Take one back' }, art: 'egg', max: 20, columns: 10, tray: 10, start: 10, min: 0 },
  safe: { en: 'Allowed' }, bad: { en: 'Every whistle becomes an offence' }, note: { en: 'For a first offence.' },
  states: Object.fromEntries(Array.from({ length: 21 }, (_, n) => [n, { bad: n > 10, jail: n > 10 ? 18 : 0, fine: 0 }])),
};
const chartSlide = {
  finding: 'S01-01',
  sentence: { en: 'Rent out one more umbrella and keep' },
  number: { en: 'S$4,792' },
  after: { en: 'less.' },
  explanation: { en: 'A stall that rents out 1,000 umbrellas pays no levy. At 1,001, the levy covers every umbrella, starting from the first. It takes 1,667 umbrellas to catch up.' },
  chart: {
    title: { en: 'What the stall gains or loses' },
    plot: 3,
    readouts: [
      { label: { en: 'Umbrellas rented' }, column: 0 },
      { label: { en: 'Levy' }, column: 1, prefix: 'S$' },
      { label: { en: 'Change in takings' }, column: 3, prefix: 'S$', signed: true },
    ],
    scenarios: [
      { label: { en: 'The law' }, note: { en: 'Compared with 1,000 umbrellas. The levy covers all of them once the limit is passed.' }, points: law, drop: [at(1000), at(1001)], marks: [{ point: at(1001), label: { en: 'No. 1,001:' } }], start: at(1001) },
      { label: { en: 'Extra only' }, note: { en: 'If the levy covered only the umbrellas above 1,000.' }, points: counts.map(row((n) => +(4.8 * Math.max(0, n - 1000)).toFixed(2))), start: at(1001) },
      { label: { en: 'No levy' }, note: { en: 'If there were no levy at all.' }, points: counts.map(row(() => 0)), start: at(1001) },
    ],
  },
};
put('hero.json', {
  slides: [
    chartSlide,
    {
      finding: 'S01-02', sentence: { en: 'Return a borrowed kite late and pay up to' }, number: { en: 'S$5,000' }, after: { en: 'in fines.' },
      explanation: { en: 'Stealing the same kite carries a fine of up to S$1,000.' },
      diagram: choices,
      compare: { title: { en: 'Highest fine' }, unit: { en: 'Singapore dollars' }, rows: [
        { label: { en: 'Returning it late' }, value: 5000, display: { en: 'S$5,000' }, loss: true },
        { label: { en: 'Stealing it' }, value: 1000, display: { en: 'S$1,000' } },
        { label: { en: 'Giving it away' }, value: 0, display: { en: 'S$0' } },
      ], note: { en: 'For a first offence.' } },
    },
    { finding: 'S01-03' },
    { finding: 'S01-07', sentence: { en: 'Whistle at a songbird and face up to' }, number: { en: '18 months' }, after: { en: 'in jail.' }, diagram: songbirds },
  ],
  featured: ['S01-04', 'S01-05', 'S01-06'],
});
// Start dates of newer Acts, one of each kind.
const start = (status, findings, more = {}) => ({ status, date: '2025-03-01', sections: null, source: 'https://www.egazette.gov.sg/', source_kind: 'official', checked: '2026-12-22', findings, ...more });
put('commencement.json', {
  '2024/001-sample-kite-act': start('in force', ['S01-01', 'S01-02']),
  '2024/002-sample-lantern-act': start('partly in force', ['S01-03', 'S01-04', 'S01-05'], { sections: 'ss 1 and 2 (S01-03): 2025-03-01. s 9 (S01-04) is in no list we saw', source_kind: 'search snippet' }),
  '2025/003-sample-songbird-act': start('not in force', ['S01-06'], { date: null, sections: 'Expected in 2027' }),
  '2026/004-sample-umbrella-act': start('unknown', ['S01-07', 'S01-05'], { date: null, source: null, source_kind: null }),
});
