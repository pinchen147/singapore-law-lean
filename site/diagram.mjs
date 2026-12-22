// Interactive diagrams for the hero: the reader changes something small and the outcome flips.
// Two controls, a set of picture choices and a stepper, share one readout. The shape of `diagram` is in README.md.
// The home page shows a simpler version: the first row of choices only, and no fine or note. The title and the verdict are only announced.
// Every outcome a control can reach is already in `diagram.states`, computed by Lean (see hero.mjs), and every text
// is already in the page, stacked in one cell, so nothing is worked out in the browser and nothing moves.
import { format } from './chart.mjs';

const adult = '<circle cx="32" cy="15" r="9"/><path d="M14 82V50a18 18 0 0 1 36 0v32"/>';
const box = '<path d="M14 40h36v42H14z"/><path d="M14 50h36"/>';
const sticks = (tip) => [19, 28, 37].map((x, i) => `<path d="M${x} 40V${[22, 14, 22][i]}h8v${[18, 26, 18][i]}"/>${tip(x, [22, 14, 22][i])}`).join('');
const ART = {
  self: `${adult}<path fill="none" d="M23 12c4 1 11 0 14-5"/>`,
  spouse: `${adult}<path fill="none" d="M20 28V15a12 12 0 0 1 24 0v13"/>`,
  friend: `${adult}<path fill="none" d="M22 11h26M23 11a9 9 0 0 1 18 0"/>`,
  child: '<circle cx="32" cy="38" r="8"/><path d="M19 82V64a13 13 0 0 1 26 0v18"/>',
  person: `${adult}<path fill="none" d="M23 12c4 1 11 0 14-5"/>`,
  real: `${box}${sticks((x, y) => `<path class="ink" d="M${x} ${y}h8v9h-8z"/>`)}<path d="M22 62h20M22 69h20"/>`,
  candy: `${box}${sticks((x, y) => `<path d="M${x} ${y + 9}l8-5M${x} ${y + 16}l8-5"/>`)}<circle cx="32" cy="66" r="6"/><path d="M26 66l-6-5v10zM38 66l6-5v10z"/>`,
};
const KIDNEY = 'M30 59c5-2.500 10 1.500 10 7.500s-5 10-9 7.500c-3-2 1-4.500 0-7.500s-6-5-1-7.500z';
const ITEM = {
  letter: { w: 76, h: 52, gap: 10, draw: (x, y) => `<path d="M${x + 1} ${y + 1}h74v50h-74z"/><path d="M${x + 1} ${y + 2}l37 27 37-27"/>` },
  egg: { w: 30, h: 36, gap: 4, draw: (x, y) => `<path d="M${x + 15} ${y + 2}c7 0 12 11 12 19a12 12 0 0 1-24 0c0-8 5-19 12-19z"/>` },
};

export function diagramCard(full, { t, pick, raw, la, esc }, id, simple = false) {
  let d = full;
  if (simple && full.choices?.length > 1) {
    const [first, ...rest] = full.choices, tail = rest.map((c) => c.start);
    const of = (map) => map && Object.fromEntries(first.options.map((o) => [o.value, map[[o.value, ...tail].join()]]).filter(([, v]) => v));
    d = { ...full, title: first.label, choices: [first], states: of(full.states), verdicts: of(full.verdicts) };
  }
  const text = (v, tag = 'span', cls = '') => { const p = pick(v); return p.text === '' ? '' : `<${tag}${cls && ` class="${cls}"`}${p.attr}>${esc(p.text)}</${tag}>`; };
  const s = d.stepper, states = d.states;
  const start = s ? String(s.start) : d.choices.map((c) => c.start).join();
  const now = states[start];

  // Texts that take turns lie in one cell. Each state points at the one it shows.
  const list = (of) => [...new Set(Object.values(states).map(of))];
  const verdictOf = (key) => d.verdicts?.[key] ?? (states[key].bad ? d.bad : d.safe);
  const verdicts = [...new Set(Object.keys(states).map(verdictOf))], jails = list((x) => x.jail), fines = list((x) => x.fine);
  const jail = (m) => { const y = m % 12 === 0, n = y ? m / 12 : m, key = `diagram.${y ? 'year' : 'month'}${n === 1 ? '' : 's'}`; return m ? `<span${la(key)}>${esc(raw(key, { n }))}</span>` : `<span>${t('diagram.none')}</span>`; };
  const fine = (n) => (n ? `<span${la('diagram.upto')}>${esc(raw('diagram.upto', { amount: format(n, { prefix: 'S$' }) }))}</span>` : `<span>${t('diagram.none')}</span>`);
  const stack = (name, items, on) => `<span class="stack" data-stack="${name}">${items.map((h, i) => (i === on ? h : h.replace(/^<span/, '<span class="off"'))).join('')}</span>`;
  const longest = Math.max(...jails) || 1, share = (m) => +((m / longest) * 100).toFixed(3);
  const cells = longest > 36 ? Math.ceil(longest / 12) : longest; // One cell for each month, or each year when there are many.

  const picks = d.choices && `<div class="picks n${d.choices.length}">${d.choices.map((c, i) => {
    const at = c.options.findIndex((o) => o.value === c.start), n = c.options.length;
    return `<fieldset><legend${d.choices.length === 1 ? ' class="vh"' : ''}>${text(c.label)}</legend><div class="tiles t${n}">${c.options.map((o) => `<label><input type="radio" name="${id}-${i}" value="${esc(o.value)}"${o.value === c.start ? ' checked' : ''}><svg viewBox="0 0 64 84" aria-hidden="true" class="art">${ART[o.art] ?? ''}</svg>${text(o.label)}</label>`).join('')}${c.moves ? `<svg viewBox="0 0 64 84" aria-hidden="true" class="moves" data-at="${at}"><path d="${KIDNEY}"/></svg>` : ''}</div></fieldset>`;
  }).join('')}</div>`;

  let steps = '';
  if (s) {
    const { w, h, gap, draw } = ITEM[s.art], cols = s.columns, tray = s.tray ?? 0;
    const lift = (i) => (tray && i >= tray ? 14 : 0), rows = Math.ceil(s.max / cols);
    const W = cols * (w + gap) - gap + 16, Ht = rows * (h + gap) - gap + 16 + lift(s.max - 1);
    const items = Array.from({ length: s.max }, (_, i) => `<g class="it${i < s.start ? ' in' : ''}"><rect x="${(i % cols) * (w + gap) + 8}" y="${8 + Math.floor(i / cols) * (h + gap) + lift(i)}" width="${w}" height="${h}" class="hit"/>${draw(8 + (i % cols) * (w + gap), 8 + Math.floor(i / cols) * (h + gap) + lift(i))}</g>`).join('');
    const frame = tray ? `<rect x="1" y="1" width="${W - 2}" height="${(tray / cols) * (h + gap) - gap + 14}" class="tray"/>` : '';
    steps = `<svg viewBox="0 0 ${W} ${Ht}" class="items ${s.art}" aria-hidden="true">${frame}${items}</svg>
<div class="step"><button type="button" data-by="-1"><span aria-hidden="true">−</span> ${text(s.remove)}</button><p><strong data-count>${s.start}</strong> ${text(s.label)}</p><button type="button" data-by="1" class="add"><span aria-hidden="true">+</span> ${text(s.add)}</button></div>`;
  }

  const json = JSON.stringify({ start, min: s?.min ?? 0, max: s?.max, states: Object.fromEntries(Object.entries(states).map(([k, x]) => [k, { bad: x.bad, verdict: verdicts.indexOf(verdictOf(k)), jail: jails.indexOf(x.jail), fine: fines.indexOf(x.fine), share: share(x.jail) }])) }).replace(/</g, '\\u003c');

  return `<div class="card diagram js${now.bad ? ' bad' : ''}" id="${id}">
${text(d.title, 'h2', simple ? 'vh' : '')}
${picks || ''}${steps}
<p class="verdict${simple ? ' vh' : ''}">${stack('verdict', verdicts.map((v) => text(v)), verdicts.indexOf(verdictOf(start)))}</p>
<dl class="readouts"><div><dt>${t('diagram.jail')}</dt><dd>${stack('jail', jails.map(jail), jails.indexOf(now.jail))}</dd></div>${simple ? '' : `<div><dt>${t('diagram.fine')}</dt><dd>${stack('fine', fines.map(fine), fines.indexOf(now.fine))}</dd></div>`}</dl>
<svg width="100%" height="22" aria-hidden="true" class="term"><rect width="${share(now.jail)}%" height="22" class="fill"/>${Array.from({ length: cells - 1 }, (_, i) => `<line x1="${+(((i + 1) * 100) / cells).toFixed(3)}%" x2="${+(((i + 1) * 100) / cells).toFixed(3)}%" y2="22"/>`).join('')}<rect width="100%" height="22" class="track"/></svg>
${simple ? '' : `<p class="small">${text(d.note)} <span>${t('diagram.computed')}</span></p>`}
<p class="vh" role="status"></p>
<script type="application/json">${json}</script>
</div>`;
}
