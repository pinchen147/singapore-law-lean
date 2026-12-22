// Draws the hero chart as SVG that needs no JavaScript. The shape of `chart` is described in README.md.
// Positions are percentages, so the drawing fits any width while its text keeps its size.
const TOP = 26, H = 214, FOOT = 30;

export const format = (n, r = {}) => {
  const d = r.decimals ?? (Number.isInteger(n) ? 0 : 2);
  const s = Math.abs(n).toLocaleString('en-SG', { minimumFractionDigits: d, maximumFractionDigits: d });
  return `${n < 0 ? '−' : r.signed && n > 0 ? '+' : ''}${r.prefix ?? ''}${s}${r.suffix ?? ''}`;
};

function ticks(lo, hi) {
  const rough = (hi - lo) / 4 || 1, p = 10 ** Math.floor(Math.log10(rough));
  const step = [1, 2, 2.5, 5, 10].map((m) => m * p).find((s) => s >= rough);
  const out = [];
  for (let v = Math.ceil(lo / step) * step; v <= hi + step / 1e6; v += step) out.push(+v.toPrecision(12));
  return out;
}

export function chartCard(chart, { t, pick, raw, la, esc }) {
  const plot = chart.plot ?? 1;
  const readouts = chart.readouts;
  const xr = readouts.find((r) => r.column === 0) ?? {}, yr = readouts.find((r) => r.column === plot) ?? {};
  const all = chart.scenarios.flatMap((s) => s.points);
  const xs = all.map((p) => p[0]), ys = all.map((p) => p[plot]);
  const x0 = Math.min(...xs), x1 = Math.max(...xs), lo = Math.min(...ys), hi = Math.max(...ys);
  // Extra room below a drop, so its label sits under the line and never on it.
  const pad = (hi - lo) * 0.08 || 1, y0 = lo === 0 ? 0 : lo - pad * (chart.scenarios.some((s) => s.drop) ? 2 : 1), y1 = hi + pad;
  const X = (v) => +(1.5 + ((v - x0) / (x1 - x0 || 1)) * 97).toFixed(3);
  const Y = (v) => +(TOP + (1 - (v - y0) / (y1 - y0)) * H).toFixed(2);
  const YP = (v) => +((1 - (v - y0) / (y1 - y0)) * 100).toFixed(3);
  const text = (v, tag = 'span', cls = '') => { const p = pick(v); return `<${tag}${cls && ` class="${cls}"`}${p.attr}>${esc(p.text)}</${tag}>`; };
  const side = (px) => (px > 62 ? { a: 'end', d: -10 } : { a: 'start', d: 10 });

  const grid = ticks(y0, y1).map((v) => `<line x1="0" x2="100%" y1="${Y(v)}" y2="${Y(v)}" class="${v === 0 ? 'zero' : 'grid'}"/>`).join('');
  const scale = ticks(y0, y1).map((v) => `<text x="0" y="${Y(v) - 5}" class="tick">${esc(format(v, { ...yr, decimals: undefined }))}</text>`).join('');

  const layer = (s, i) => {
    const pts = s.points, [a, b] = s.drop ?? [];
    const seg = (list) => list.map((p, j) => `${j ? 'L' : 'M'}${X(p[0])} ${YP(p[plot])}`).join('');
    const line = s.drop ? seg(pts.slice(0, a + 1)) + seg(pts.slice(b)) : seg(pts);
    const base = YP(Math.max(y0, Math.min(0, y1)));
    const wash = (list) => (list.length ? `${seg(list)}L${X(list.at(-1)[0])} ${base}L${X(list[0][0])} ${base}Z` : '');
    const area = s.drop ? wash(pts.slice(0, a + 1)) + wash(pts.slice(b)) : wash(pts);
    let extra = '';
    if (s.drop) {
      const px = X(pts[b][0]), k = side(px), ya = Y(pts[a][plot]), yb = Y(pts[b][plot]);
      extra += `<line x1="${px}%" x2="${px}%" y1="${ya}" y2="${yb}" class="drop"/>`;
      extra += `<text x="${px}%" dx="${k.d}" y="${yb + (yb > TOP + H - 8 ? -10 : 20)}" text-anchor="${k.a}" class="key">${esc(format(pts[b][plot] - pts[a][plot], { ...yr, signed: true }))}</text>`;
      extra += `<circle cx="${px}%" cy="${ya}" r="4.5" class="end"/><circle cx="${px}%" cy="${yb}" r="4.5" class="end low"/>`;
    }
    for (const m of s.marks ?? []) {
      const p = pts[m.point], px = X(p[0]), label = pick(m.label), anchor = px < 18 ? 'start' : px > 82 ? 'end' : 'middle';
      extra += `<text x="${px}%" y="${Y(p[plot]) - 12}" text-anchor="${anchor}" class="key"${label.attr}>${esc(label.text)}</text>`;
      if (!s.drop?.includes(m.point)) extra += `<circle cx="${px}%" cy="${Y(p[plot])}" r="4.5" class="end"/>`;
    }
    return `<g data-layer="${i}"${i ? ' class="off"' : ''}><svg x="0" y="${TOP}" width="100%" height="${H}" viewBox="0 0 100 100" preserveAspectRatio="none"><path d="${area}" class="wash"/><path d="${line}" class="line" vector-effect="non-scaling-stroke"/></svg>${extra}</g>`;
  };

  const first = chart.scenarios[0], start = first.start ?? first.drop?.[1] ?? Math.floor(first.points.length / 2), at = first.points[start];
  const mid = first.drop ? first.points[first.drop[0]][0] : first.marks?.[0] ? first.points[first.marks[0].point][0] : null;
  const feet = [[x0, 'start'], ...(mid != null && X(mid) > 25 && X(mid) < 75 ? [[mid, 'middle']] : []), [x1, 'end']]
    .map(([v, a]) => `<text x="${a === 'start' ? 0 : a === 'end' ? 100 : X(v)}%" y="${TOP + H + 22}" text-anchor="${a}" class="tick">${esc(format(v, xr))}</text>`).join('');

  const table = chart.scenarios.map((s) => `<table><caption${pick(s.label).attr}>${esc(pick(s.label).text)}</caption><thead><tr>${readouts.map((r) => text(r.label, 'th').replace('<th', '<th scope="col"')).join('')}</tr></thead><tbody>${s.points.map((p) => `<tr>${readouts.map((r) => `<td>${esc(format(p[r.column], r))}</td>`).join('')}</tr>`).join('')}</tbody></table>`).join('');

  const json = JSON.stringify({
    plot, x0, x1, y0, y1, TOP, H,
    readouts: readouts.map(({ column, prefix, suffix, decimals, signed }) => ({ column, prefix, suffix, decimals, signed })),
    scenarios: chart.scenarios.map((s) => ({ points: s.points, start: s.start ?? s.drop?.[1] ?? 0 })),
  }).replace(/</g, '\\u003c');

  return `<div class="card chart" id="chart">
<div class="head">${text(chart.title, 'h2')}${chart.scenarios.length > 1 ? `<div class="tabs js" role="group" aria-labelledby="tabs-label"><span class="vh" id="tabs-label">${t('chart.scenarios')}</span>${chart.scenarios.map((s, i) => `<button type="button" data-scenario="${i}" aria-pressed="${i === 0}">${text(s.label)}</button>`).join('')}</div>` : ''}</div>
<div class="notes">${chart.scenarios.map((s, i) => `<p data-note="${i}"${i ? ' class="off"' : ''}>${s.note ? text(s.note) : ''}</p>`).join('')}</div>
<svg class="plot" height="${TOP + H + FOOT}" aria-hidden="true">${grid}<line id="cursor" class="cursor" x1="${X(at[0])}%" x2="${X(at[0])}%" y1="${TOP}" y2="${TOP + H}"/>${chart.scenarios.map(layer).join('')}${scale}
<circle id="dot" class="dot" r="7" cx="${X(at[0])}%" cy="${Y(at[plot])}"/>${feet}</svg>
<p class="slide js"><label for="slider"${la('chart.move')}>${esc(raw('chart.move', { label: pick(xr.label).text }))}</label><input id="slider" type="range" min="0" max="${first.points.length - 1}" value="${start}"></p>
<dl class="readouts">${readouts.map((r) => `<div>${text(r.label, 'dt')}<dd data-column="${r.column}"${r.signed && at[r.column] < 0 ? ' class="loss"' : ''}>${esc(format(at[r.column], r))}</dd></div>`).join('')}</dl>
<details class="numbers"><summary>${t('chart.table')}</summary><p>${t('chart.computed')}</p><div class="scroll" tabindex="0" role="group" aria-labelledby="table-label"><span class="vh" id="table-label">${t('chart.table')}</span>${table}</div></details>
<script type="application/json" id="chart-data">${json}</script>
</div>`;
}
