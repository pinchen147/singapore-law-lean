// The stage on the home page: one drawing from scenes.mjs, and under it always the same panel: two things side by side,
// each with a small picture, a label and a number, then a sentence that says why, then the condition in small type.
// Everything is there from the start. Every number comes from data/hero.json, where Lean calculated it.
import { format } from './chart.mjs';
import { SCENES, DAYS, calendar, symbol } from './scenes.mjs';

export const sceneOf = (finding) => SCENES[finding]?.name;

// The small pictures, 100 by 72 units. Things that can be counted are drawn in the true number.
const small = (inner, cls = '') => `<svg viewBox="0 0 100 72"${cls && ` class="${cls}"`} aria-hidden="true">${inner}<path class="ground" d="M1 70h98"/></svg>`;
const times = (n, f) => Array.from({ length: n }, (_, i) => f(i)).join('');
const years = (n) => small(times(n, (i) => `<path d="M${[10, 13, 8, 11, 9, 12, 10, 13, 9, 11][i]} ${62.8 - i * 6.6}h78v6.2h-78z"/>`));
const packet = (candy) => small(`${times(3, (i) => `<path class="paper" d="M${33 + i * 12} ${10 + (i % 2) * 5}h9v20h-9z"/>`)}<path${candy ? '' : ' class="paper"'} d="M27 28h46v41h-46z"/>${candy ? '<path class="paper" d="M39 48l-7 -6v13zM61 48l7 -6v13zM41 48a9 9 0 0 1 18 0a9 9 0 0 1 -18 0z"/>' : '<path class="dark" d="M27 40h46v15h-46z"/>'}`);
const post = (n) => small(times(n, (i) => { const y = 54 - i * 15; return `<g${i === 3 ? ' class="extra"' : ''}><path class="paper" d="M${[24, 28, 22, 27][i]} ${y}h50v14.5h-50z"/><path class="line" d="M${[24, 28, 22, 27][i]} ${y}l25 9l25 -9"/></g>`; }));
const bill = (long) => small(long ? `<path class="paper" d="M32 1h36v68l-6 -5l-6 5l-6 -5l-6 5l-6 -5l-6 5z"/>${times(6, (i) => `<path class="line" d="M39 ${10 + i * 7}h${[22, 15, 22, 18, 22, 12][i]}"/>`)}<path d="M39 51h22v7h-22z"/>` : '<path class="paper" d="M32 53h36v16l-6 -5l-6 5l-6 -5l-6 5l-6 -5l-6 5z"/>');
const tray = (extra) => small(`${times(30, (i) => `<ellipse class="shell" cx="${9.5 + (i % 10) * 9}" cy="${35 + Math.floor(i / 10) * 13}" rx="3.9" ry="5.2"/>`)}${extra ? '<ellipse cx="50" cy="20" rx="5.4" ry="7.2"/>' : ''}`);
// One bundle is S$10,000, and stage.js cuts the pile at the exact amount.
const cash = (gone) => small(`${gone ? `<path class="gone" d="M7 ${69.5 - gone / 1000}h86v${gone / 1000 - 1}h-86z"/>` : ''}<g class="heap">${times(7, (n) => `<rect x="${[7, 10, 5, 8, 6, 9, 7][n]}" y="${59.5 - n * 10}" width="84" height="10" rx="2"/><path d="M${[40, 44, 38, 42, 39, 43, 40][n]} ${59.5 - n * 10}h15v10h-15z"/>`)}</g>`);

/** A tile under the picture: a symbol, what you do, and what it can cost you. The numbers are the ones in the panel. */
export function tile(x, { t, pick, esc, title }) {
  const name = sceneOf(x.finding), d = x.diagram, s = x.chart?.scenarios[0], id = `tile.${x.finding.toLowerCase()}`;
  if (!name) { const n = pick(x.number); return `<span class="words"><span>${title}</span>${n.text ? ` <strong${n.attr}>${esc(n.text)}</strong>` : ''}</span>`; }
  const n = s ? s.points[s.drop[1]][0] : d.stepper && Math.min(...Object.keys(d.states).filter((k) => d.states[k].bad).map(Number));
  const jail = d && d.states[n ? n : name === 'kidney' ? 'child' : 'candy,child'].jail;
  const cost = s ? t('tile.tax', { n: format(s.points[s.drop[1]][1], { prefix: 'S$' }) }) : jail % 12 || jail === 12 ? t('tile.months', { n: jail }) : t('tile.years', { n: jail / 12 });
  return `${symbol(name)}<span class="words"><span>${t(id, n ? { n: format(n, {}) } : {})}</span> <strong>${cost}</strong></span>`;
}

export function stageCard(finding, x, { t, pick, raw, la, esc }, id) {
  const { name, draw } = SCENES[finding], d = x.diagram, s = x.chart?.scenarios[0];
  const text = (v) => { const p = pick(v); return `<span${p.attr}>${esc(p.text)}</span>`; };
  const money = (n) => format(n, { prefix: 'S$' }), count = (n) => t(`scene.${name}.n`, { n: `\u2060${format(n, {})}` });
  // The longest jail term, with the number and its unit kept on one line.
  const jail = (m) => { if (!m) return t('scene.nojail'); const y = m % 12 === 0 && m > 12, n = y ? m / 12 : m, w = `diagram.${y ? 'year' : 'month'}${n === 1 ? '' : 's'}`; return `<span${la(w)}>${esc(raw(w, { n })).replace(/(\d) /, '$1\u00a0')}</span>`; };
  const option = (v) => text(d.choices[0].options.find((o) => o.value === v).label);
  let art = '', json = null, turns = '', two, note = null;

  if (name === 'candy') {
    const real = d.states['real,child'], sweet = d.states['candy,child'];
    two = [[packet(false), option('real'), jail(real.jail)], [packet(true), option('candy'), jail(sweet.jail)]];
    note = t('scene.candy.note', { real: money(real.fine), candy: money(sweet.fine) });
  } else if (name === 'kidney') {
    two = ['buyer', 'child'].map((v) => [years(d.states[v].jail / 12), option(v), jail(d.states[v].jail)]);
    art = ['buyer', 'child'].map((v, i) => `<p class="label l${i}" aria-hidden="true">${option(v)}</p>`).join('');
  } else if (name === 'letters') two = [3, 4].map((n) => [post(n), count(n), jail(d.states[n].jail)]);
  else if (name === 'eggs') two = [30, 31].map((n) => [tray(n > 30), count(n), jail(d.states[n].jail)]);
  else if (name === 'factory') two = s.drop.map((k, i) => [bill(i), count(s.points[k][0]), money(s.points[k][1])]);
  else {
    const [good, worse] = s.drop, move = esc(raw('chart.move', { label: pick(x.chart.readouts[0].label).text }));
    two = s.drop.map((k, i) => [cash(i && s.points[good][2]), count(s.points[k][0]), money(s.points[k][2])]);
    const points = s.points.filter((p) => p[0] <= DAYS), tax = pick(x.chart.readouts[1].label);
    json = { day: worse, drop: worse, kept: points.map((p) => [p[0], money(p[2]), p[2], money(p[1])]), best: s.points[good][2] };
    art = calendar(count(s.points[worse][0]), `<span${tax.attr}>${esc(tax.text)}</span> <strong>${money(s.points[worse][1])}</strong>`);
    const button = (by, sign) => `<button type="button" data-by="${by}" aria-label="${esc(raw(`scene.payday.${by > 0 ? 'more' : 'less'}`))}"${la(`scene.payday.${by > 0 ? 'more' : 'less'}`)}>${sign}</button>`;
    turns = `<div class="turns js">${button(-1, '−')}<input type="range" min="0" max="${json.kept.length - 1}" value="${worse}" aria-label="${move}">${button(1, '+')}</div>`;
  }
  return `<div class="stage ${name}" id="${id}" data-scene="${name}">
<div class="scene">${draw ? `<div class="world"><svg viewBox="0 0 960 600" aria-hidden="true">${draw(s)}</svg>${art}</div>` : art}${turns}</div>
<div class="board">${two.map(([picture, label, value], i) => `<div class="side${i ? ' worse' : ''}">${picture}<p><span class="name">${label}</span> <strong>${value}</strong></p></div>`).join('')}
<div class="why"><p>${t(`scene.${name}.why`)}</p><p class="note">${note ?? t(`scene.${name}.note`)}</p></div></div>${json ? `\n<p class="vh" role="status"></p>\n<script type="application/json">${JSON.stringify(json).replace(/</g, '\\u003c')}</script>` : ''}
</div>`;
}
