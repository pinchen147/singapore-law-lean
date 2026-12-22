// Fills in the numbers of data/hero.json with Lean: every point of a chart and every state of a diagram.
// Usage: LEAN_BIN=... node hero.mjs [--check]     --check changes nothing and exits 1 if a number differs.
import fs from 'node:fs';
import os from 'node:os';
import path from 'node:path';
import { execFileSync } from 'node:child_process';
import { fileURLToPath } from 'node:url';

const ROOT = path.join(path.dirname(fileURLToPath(import.meta.url)), '..');
const FILE = path.join(ROOT, 'data/hero.json');
const hero = JSON.parse(fs.readFileSync(FILE, 'utf8'));
const before = JSON.stringify(hero);
const slide = (id) => hero.slides.find((s) => s.finding === id);

// Runs the case files followed by one expression, and reads back the nested list it prints.
function lean(files, defs, expression) {
  const dir = fs.mkdtempSync(path.join(os.tmpdir(), 'sg-law-hero-'));
  try {
    const src = files.map((f) => fs.readFileSync(path.join(ROOT, 'cases', `${f}.lean`), 'utf8')).join('\n');
    fs.writeFileSync(path.join(dir, 'h.lean'), `${src}\n${defs}\n#eval (${expression} : List (List Int))\n`);
    const out = execFileSync(process.env.LEAN_BIN ? path.join(process.env.LEAN_BIN, 'lean') : 'lean', [path.join(dir, 'h.lean')], { encoding: 'utf8' });
    return JSON.parse(out.slice(out.indexOf('[[')));
  } finally { fs.rmSync(dir, { recursive: true, force: true }); }
}
const agree = (id, rows) => { for (const r of rows) if (r.at(-1) !== 1) throw new Error(`Hero_${id} disagrees with ${id} at ${r}`); };
const states = (id, rows, key = (r) => String(r[0])) => {
  agree(id, rows);
  slide(id).diagram.states = Object.fromEntries(rows.map((r) => [key(r), { bad: r[1] === 1, jail: r[2], fine: r[3] }]));
};

// 1. Days: [days, tax, take-home pay, change against 60 days, days taxed]
if (slide('B01-01')) for (const [i, wage] of [1000, 500, 2000].entries()) {
  const points = lean(['B01_01'], '', `(List.range 41).map fun (i : Nat) => let d : Nat := i + 40
    [(d : Int), ((B01_01.visitorTax d (${wage} * d) / 1000 : Nat) : Int), B01_01.takeHome ${wage} d / 1000,
     (B01_01.takeHome ${wage} d - B01_01.takeHome ${wage} 60) / 1000, if B01_01.visitorTax d (${wage} * d) = 0 then 0 else (d : Int)]`);
  Object.assign(slide('B01-01').chart.scenarios[i], { points, drop: [20, 21], start: 20, marks: [{ ...slide('B01-01').chart.scenarios[i].marks[0], point: 20 }] });
}
// 4. Carbon: [tonnes, tax, tax added by the last tonne]
const tonnes = [20000, 21000, 22000, 23000, 24000, 24500, 24900, 24990, 24998, 24999, 25000, 25001, 25010, 25100, 25500, 26000, 27000, 28000, 29000, 30000];
if (slide('B23-04')) for (const [i, year] of [2026, 2024, 2023].entries()) {
  const points = lean(['B23_04'], '', `[${tonnes}].map fun (n : Nat) => [(n : Int), (B23_04.carbonTax ${year} n : Int), (B23_04.carbonTax ${year} n : Int) - B23_04.carbonTax ${year} (n - 1)]`);
  const at = tonnes.indexOf(24999);
  Object.assign(slide('B23-04').chart.scenarios[i], { points, drop: [at, at + 1], start: at, marks: [{ ...slide('B23-04').chart.scenarios[i].marks[0], point: at + 1 }] });
}
// The others: [state, offence or heavier offence, jail in months, fine in dollars, 1 if the finding's own model agrees]
if (slide('B15-02')) {
  const who = ['buyer', 'child', 'spouse', 'friend'];
  states('B15-02', lean(['B15_02', 'Hero_B15_02'], '', `[${who.map((w, i) => `((${i} : Nat), Hero_B15_02.Recipient.${w}, (${i ? i + 2 : 1} : Nat))`)}].map fun (i, r, person) =>
    let p := Hero_B15_02.penalty r
    [(i : Int), if r = .buyer then 0 else 1, p.jail, p.fine, if B15_02.maxMonths ⟨1, 2, person⟩ = p.jail then 1 else 0]`), (r) => who[r[0]]);
}
if (slide('B27-03')) states('B27-03', lean(['B27_03', 'Hero_B27_03'],
  'theorem same (n : Nat) : B27_03.Offence .anyUnpaidCarrier ⟨n, .friend, false⟩ ↔ Hero_B27_03.offence n = true := by\n  rw [B27_03.friend_offence_iff, Hero_B27_03.offence_iff]',
  `(List.range 9).map fun (n : Nat) => let p := Hero_B27_03.penalty n
    [(n : Int), if Hero_B27_03.offence n then 1 else 0, p.jail, p.fine, 1]`));
if (slide('B12-01')) {
  const items = ['real', 'candy'], buyers = ['child', 'adult'];
  states('B12-01', lean(['B12_01', 'Hero_B12_01'], '', `[${items.flatMap((a, i) => buyers.map((b, j) => `((${i} : Nat), (${j} : Nat), Hero_B12_01.Item.${a}, Hero_B12_01.Buyer.${b})`))}].map fun (i, j, a, b) =>
    let p := Hero_B12_01.penalty a b
    let q := if a = .candy then B12_01.imitation2026 false else if b = .child then B12_01.realToChild false else ⟨0, 0⟩
    [((10 * i + j : Nat) : Int), if 0 < p.jail then 1 else 0, p.jail, p.fine, if p.jail = q.jail ∧ p.fine = q.fine then 1 else 0]`), (r) => `${items[Math.floor(r[0] / 10)]},${buyers[r[0] % 10]}`);
}
if (slide('B09-01')) states('B09-01', lean(['B09_01', 'Hero_B09_01'], '', `(List.range 41).map fun (n : Nat) =>
  let p := Hero_B09_01.penalty 2000 n
  [(n : Int), if Hero_B09_01.unlicensedEggs 2000 n = 0 then 0 else 1, p.jail, p.fine, if (B09_01.StrictOffence (B09_01.tray n)) ↔ 0 < p.jail then 1 else 0]`));

const same = JSON.stringify(hero) === before;
if (process.argv.includes('--check')) {
  console.log(same ? 'Every number in data/hero.json matches Lean' : 'data/hero.json does not match Lean');
  process.exitCode = same ? 0 : 1;
} else if (!same) { fs.writeFileSync(FILE, `${JSON.stringify(hero, null, 1)}\n`); console.log('data/hero.json updated'); }
