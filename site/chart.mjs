// Draws the hero chart as SVG that needs no JavaScript. The shape of `chart` is described in README.md.
// Positions are percentages, so the drawing fits any width while its text keeps its size.
// Text never shares space with data: amounts sit in a column of their own on the left, names of points in a
// band above the plot, and slider values below it.
const H = 214, FOOT = 36, ROW = 22;
const NARROW = 200; // The narrowest plot, in px. Labels are placed so that they fit even here.
const width = (s) => [...s].reduce((n, c) => n + (c > '\u2e80' ? 17 : c > '\u0b80' ? 13 : 9), 0); // Generous estimate, in px.

export const format = (n, r = {}) => {
  const d = r.decimals ?? (Number.isInteger(n) ? 0 : 2);
  const s = Math.abs(n).toLocaleString('en-SG', { minimumFractionDigits: d, maximumFractionDigits: d });
  return `${n < 0 ? '−' : r.signed && n > 0 ? '+' : ''}${r.prefix ?? ''}${s}${r.suffix ?? ''}`;
};

// A readout turns red below zero when it is signed, or above zero when it is marked as a loss.
const isLoss = (n, r) => (r.signed ? n < 0 : !!r.loss && n > 0);

function ticks(lo, hi) {
  const rough = (hi - lo) / 4 || 1, p = 10 ** Math.floor(Math.log10(rough));
  const step = [1, 2, 2.5, 5, 10].map((m) => m * p).find((s) => s >= rough);
  const out = [];
  for (let v = Math.ceil(lo / step) * step; v <= hi + step / 1e6; v += step) out.push(+v.toPrecision(12));
  return out;
}

export function chartCard(full, { t, pick, raw, la, esc }, id = 'chart', simple = false) {
  const chart = simple ? { ...full, scenarios: full.scenarios.slice(0, 1), strip: null } : full; // The home page shows one line and no table.
  const plot = chart.plot ?? 1;
  const readouts = chart.readouts;
  const xr = readouts.find((r) => r.column === 0) ?? {}, yr = readouts.find((r) => r.column === plot) ?? {};
  const all = chart.scenarios.flatMap((s) => s.points);
  const xs = all.map((p) => p[0]), x0 = Math.min(...xs), x1 = Math.max(...xs);
  // Tabs share one scale, so their heights compare, unless the chart asks for a scale of its own for each.
  const range = (points) => { const ys = points.map((p) => p[plot]), lo = Math.min(...ys), hi = Math.max(...ys), pad = (hi - lo) * 0.08 || 1; return { y0: lo === 0 ? 0 : lo - pad, y1: hi + pad }; };
  const ranges = chart.scenarios.map((s) => range(chart.own_scale ? s.points : all));
  const X = (v) => +(1.5 + ((v - x0) / (x1 - x0 || 1)) * 97).toFixed(3);
  const text = (v, tag = 'span', cls = '') => { const p = pick(v); return `<${tag}${cls && ` class="${cls}"`}${p.attr}>${esc(p.text)}</${tag}>`; };
  // The names above the plot. Names that would touch go on separate rows.
  const names = chart.scenarios.map((s) => {
    const list = (s.marks ?? []).map((m) => ({ at: m.point, name: pick(m.label) }));
    if (s.drop) {
      const [a, b] = s.drop, amount = format(s.points[b][plot] - s.points[a][plot], { ...yr, signed: true });
      const own = list.find((n) => n.at === b) ?? (list.push({ at: b }), list.at(-1)); // The amount belongs to the point after the drop.
      // One label if it fits the narrowest plot, otherwise two rows.
      if (own.name && width(own.name.text) + width(amount) + 8 > NARROW) list.push({ at: b, amount }); else own.amount = amount;
    }
    const rows = [];
    for (const n of list.sort((p, q) => p.at - q.at)) {
      n.x = X(s.points[n.at][0]);
      const w = width(n.name?.text ?? '') + width(n.amount ?? '') + (n.name && n.amount ? 8 : 0) + 6, px = (n.x / 100) * NARROW;
      const from = Math.max(0, Math.min(px - w / 2, NARROW - w)); // Centred on its point, moved inwards near an edge.
      n.shift = +(from + w / 2 - px).toFixed(1);
      n.row = rows.findIndex((end) => end + 10 < from);
      if (n.row < 0) n.row = rows.push(0) - 1;
      rows[n.row] = from + w;
    }
    return { list, rows: rows.length };
  });
  const TOP = Math.max(...names.map((n) => n.rows)) * ROW + 12;
  const height = ({ y0, y1 }) => (v) => +(TOP + (1 - (v - y0) / (y1 - y0)) * H).toFixed(2);
  const steps = ranges.map(({ y0, y1 }) => ticks(y0, y1).map((v) => ({ v, text: format(v, { ...yr, decimals: Number.isInteger(v) ? 0 : undefined }) })));
  const gutter = Math.max(...steps.flat().map((s) => width(s.text))) + 18;
  const scale = `<svg class="scale" width="${gutter}" height="${TOP + H + FOOT}" aria-hidden="true">${steps.map((list, i) => `<g data-layer="${i}"${i ? ' class="off"' : ''}>${list.map(({ v, text: s }) => `<text x="${gutter - 16}" y="${height(ranges[i])(v) + 5}" text-anchor="end" class="tick">${esc(s)}</text>`).join('')}</g>`).join('')}</svg>`;

  const layer = (s, i) => {
    const pts = s.points, [a, b] = s.drop ?? [], { y0, y1 } = ranges[i], Y = height(ranges[i]);
    const YP = (v) => +((1 - (v - y0) / (y1 - y0)) * 100).toFixed(3);
    const grid = steps[i].map(({ v }) => `<line x1="0" x2="100%" y1="${Y(v)}" y2="${Y(v)}" class="${v === 0 ? 'zero' : 'grid'}"/>`).join('');
    const seg = (list) => list.map((p, j) => `${j ? 'L' : 'M'}${X(p[0])} ${YP(p[plot])}`).join('');
    const line = s.drop ? seg(pts.slice(0, a + 1)) + seg(pts.slice(b)) : seg(pts);
    // The loss after the drop: down to zero and back, or all of it when the amount itself is the loss.
    const base = YP(Math.max(y0, Math.min(0, y1)));
    let lost = s.drop ? pts.slice(b) : [];
    if (yr.signed) {
      const back = lost.findIndex((p) => p[plot] >= 0);
      if (back >= 0) {
        const p = lost[back - 1], q = lost[back], k = p && p[plot] / (p[plot] - q[plot]);
        lost = p ? [...lost.slice(0, back), Object.assign([], { 0: p[0] + (q[0] - p[0]) * k, [plot]: 0 })] : [];
      }
    }
    const area = lost.length ? `${seg(lost)}L${X(lost.at(-1)[0])} ${base}L${X(lost[0][0])} ${base}Z` : '';
    let extra = '';
    for (const n of names[i].list) {
      const top = n.at === b ? Math.min(Y(pts[a][plot]), Y(pts[b][plot])) : Y(pts[n.at][plot]);
      extra += `<line x1="${n.x}%" x2="${n.x}%" y1="${TOP - 10}" y2="${top}" class="guide"/>`;
      if (n.at !== b) extra += `<circle cx="${n.x}%" cy="${top}" r="4.5" class="end"/>`;
      extra += `<text x="${n.x}%" y="${n.row * ROW + 15}" text-anchor="middle"${n.shift ? ` transform="translate(${n.shift})"` : ''} class="key">${n.name ? `<tspan${n.name.attr}>${esc(n.name.text)}</tspan>` : ''}${n.amount ? `<tspan${n.name ? ' dx="8"' : ''}>${esc(n.amount)}</tspan>` : ''}</text>`;
    }
    if (s.drop) {
      const px = X(pts[b][0]), ya = Y(pts[a][plot]), yb = Y(pts[b][plot]);
      extra += `<line x1="${px}%" x2="${px}%" y1="${ya}" y2="${yb}" class="drop"/><circle cx="${px}%" cy="${ya}" r="4.5" class="end"/><circle cx="${px}%" cy="${yb}" r="4.5" class="end low"/>`;
    }
    return `<g data-layer="${i}"${i ? ' class="off"' : ''}>${grid}<svg x="0" y="${TOP}" width="100%" height="${H}" viewBox="0 0 100 100" preserveAspectRatio="none"><path d="${area}" class="wash"/><path d="${line}" class="line" vector-effect="non-scaling-stroke"/></svg>${extra}</g>`;
  };

  const first = chart.scenarios[0], start = first.start ?? first.drop?.[1] ?? Math.floor(first.points.length / 2), at = first.points[start];
  const mid = first.drop ? first.points[first.drop[0]][0] : first.marks?.[0] ? first.points[first.marks[0].point][0] : null;
  const wide = (v) => width(format(v, xr)), midAt = mid == null ? 0 : (X(mid) / 100) * NARROW;
  const fits = mid != null && midAt - wide(mid) / 2 > wide(x0) + 8 && midAt + wide(mid) / 2 < NARROW - wide(x1) - 8;
  const feet = [[x0, 'start'], ...(fits ? [[mid, 'middle']] : []), [x1, 'end']]
    .map(([v, a]) => `<text x="${a === 'start' ? 0 : a === 'end' ? 100 : X(v)}%" y="${TOP + H + 28}" text-anchor="${a}" class="tick">${esc(format(v, xr))}</text>`).join('');

  const table = chart.scenarios.map((s) => `<table><caption${pick(s.label).attr}>${esc(pick(s.label).text)}</caption><thead><tr>${readouts.map((r) => text(r.label, 'th').replace('<th', '<th scope="col"')).join('')}</tr></thead><tbody>${s.points.map((p) => `<tr>${readouts.map((r) => `<td>${esc(format(p[r.column], r))}</td>`).join('')}</tr>`).join('')}</tbody></table>`).join('');

  const json = JSON.stringify({
    plot, x0, x1, TOP, H, strip: chart.strip?.column,
    readouts: readouts.map(({ column, prefix, suffix, decimals, signed, loss }) => ({ column, prefix, suffix, decimals, signed, loss })),
    scenarios: chart.scenarios.map((s, i) => ({ ...ranges[i], points: s.points, start: s.start ?? s.drop?.[1] ?? 0, drop: s.drop?.[1] })),
  }).replace(/</g, '\\u003c');

  // One cell for each day (or other unit) up to the end of the slider: filled when used, red when it counts against you.
  const strip = chart.strip && `<div class="strip"><p>${text(chart.strip.label)} <strong>${esc(format(at[chart.strip.column]))}</strong></p><svg width="100%" height="16" aria-hidden="true">${Array.from({ length: x1 }, (_, i) => `<rect x="${+((i * 100) / x1).toFixed(3)}%" width="${+(78 / x1).toFixed(3)}%" height="16" class="${i < at[chart.strip.column] ? 'on lost' : i < at[0] ? 'on' : ''}"/>`).join('')}</svg></div>`;

  return `<div class="card chart${first.drop && start >= first.drop[1] ? ' bad' : ''}">
<div class="head">${text(chart.title, 'h2')}${chart.scenarios.length > 1 ? `<div class="tabs js" role="group" aria-labelledby="${id}-tabs"><span class="vh" id="${id}-tabs">${t('chart.scenarios')}</span>${chart.scenarios.map((s, i) => `<button type="button" data-scenario="${i}" aria-pressed="${i === 0}">${text(s.label)}</button>`).join('')}</div>` : ''}</div>
${simple ? '' : `<div class="notes">${chart.scenarios.map((s, i) => `<p data-note="${i}"${i ? ' class="off"' : ''}>${s.note ? text(s.note) : ''}</p>`).join('')}</div>`}
<div class="frame">${scale}<svg class="plot" height="${TOP + H + FOOT}" aria-hidden="true"><line class="cursor" x1="${X(at[0])}%" x2="${X(at[0])}%" y1="${TOP}" y2="${TOP + H}"/>${chart.scenarios.map(layer).join('')}<circle class="dot" r="9" cx="${X(at[0])}%" cy="${height(ranges[0])(at[plot])}"/>${feet}</svg></div>
<p class="slider js"><label for="${id}-slider"${la('chart.move')}>${esc(raw('chart.move', { label: pick(xr.label).text }))}</label><input id="${id}-slider" type="range" min="0" max="${first.points.length - 1}" value="${start}"></p>
${strip || ''}<dl class="readouts">${readouts.map((r) => `<div>${text(r.label, 'dt')}<dd data-column="${r.column}"${isLoss(at[r.column], r) ? ' class="loss"' : ''}>${esc(format(at[r.column], r))}</dd></div>`).join('')}</dl>
${simple ? '' : `<details class="numbers"><summary>${t('chart.table')}</summary><p>${t('chart.computed')}</p><div class="scroll" tabindex="0" role="group" aria-labelledby="${id}-table"><span class="vh" id="${id}-table">${t('chart.table')}</span>${table}</div></details>`}
<script type="application/json">${json}</script>
</div>`;
}

// A few amounts side by side, as bars drawn to scale. The empty track keeps zero visible as zero.
export function compareCard(compare, { pick, esc }) {
  const text = (v, tag, cls = '') => { const p = pick(v); return p.text === '' ? '' : `<${tag}${cls && ` class="${cls}"`}${p.attr}>${esc(p.text)}</${tag}>`; };
  const top = Math.max(...compare.rows.map((r) => r.value), 0) || 1;
  return `<div class="card compare">
<div>${text(compare.title, 'h2')}${text(compare.unit, 'p', 'unit')}</div>
<dl>${compare.rows.map((r) => `<div>${text(r.label, 'dt')}<dd${r.loss ? ' class="loss"' : ''}><strong${r.display ? pick(r.display).attr : ''}>${esc(r.display ? pick(r.display).text : format(r.value))}</strong><svg width="100%" height="22" aria-hidden="true"><rect width="100%" height="22" class="track"/><rect width="${+((r.value / top) * 100).toFixed(3)}%" height="22" class="fill"/><rect width="2" height="22" class="base"/></svg></dd></div>`).join('')}</dl>
${text(compare.note, 'p', 'unit')}</div>`;
}
