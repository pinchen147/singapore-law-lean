const $ = (s, root = document) => root.querySelector(s);
const $$ = (s, root = document) => [...root.querySelectorAll(s)];
const fill = (node, vars) => { node.textContent = node.dataset.text.replace(/\{(\w+)\}/g, (_, k) => vars[k]); };
const count = (n) => n.toLocaleString('en-SG');

// Language menu: keep the place on the page, close on Escape or a click elsewhere.
const menu = $('.lang');
for (const a of $$('a', menu)) a.addEventListener('click', () => { a.hash = location.hash; });
addEventListener('click', (e) => { if (!menu.contains(e.target)) menu.open = false; });
menu.addEventListener('keydown', (e) => { if (e.key === 'Escape' && menu.open) { menu.open = false; $('summary', menu).focus(); } });

const copy = $('#copy');
copy?.addEventListener('click', async () => {
  await navigator.clipboard.writeText(location.origin + location.pathname);
  const [before, after] = copy.children;
  before.hidden = true; after.hidden = false;
  setTimeout(() => { before.hidden = false; after.hidden = true; }, 2000);
});

// ---- chart ----
const card = $('#chart');
if (card) {
  const c = JSON.parse($('#chart-data').textContent);
  const slider = $('#slider'), svg = $('.plot', card), cursor = $('#cursor'), dot = $('#dot');
  const cells = $$('.readouts dd', card), tabs = $$('[data-scenario]', card);
  let now = 0;
  const show = (n, r) => {
    const d = r.decimals ?? (Number.isInteger(n) ? 0 : 2);
    return `${n < 0 ? '−' : r.signed && n > 0 ? '+' : ''}${r.prefix ?? ''}${Math.abs(n).toLocaleString('en-SG', { minimumFractionDigits: d, maximumFractionDigits: d })}${r.suffix ?? ''}`;
  };
  const X = (v) => 1.5 + ((v - c.x0) / (c.x1 - c.x0 || 1)) * 97;
  const draw = () => {
    const p = c.scenarios[now].points[slider.value];
    cursor.setAttribute('x1', `${X(p[0])}%`); cursor.setAttribute('x2', `${X(p[0])}%`);
    dot.setAttribute('cx', `${X(p[0])}%`);
    dot.setAttribute('cy', c.TOP + (1 - (p[c.plot] - c.y0) / (c.y1 - c.y0)) * c.H);
    c.readouts.forEach((r, i) => {
      cells[i].textContent = show(p[r.column], r);
      cells[i].classList.toggle('loss', !!r.signed && p[r.column] < 0);
    });
    slider.setAttribute('aria-valuetext', cells.map((d) => `${d.previousElementSibling.textContent}: ${d.textContent}`).join(', '));
  };
  slider.addEventListener('input', draw);
  for (const tab of tabs) tab.addEventListener('click', () => {
    const x = c.scenarios[now].points[slider.value][0];
    now = +tab.dataset.scenario;
    const pts = c.scenarios[now].points;
    slider.max = pts.length - 1;
    slider.value = nearest(pts, x);
    for (const b of tabs) b.setAttribute('aria-pressed', b === tab);
    for (const g of $$('[data-layer]', card)) g.classList.toggle('off', g.dataset.layer !== String(now));
    for (const n of $$('[data-note]', card)) n.classList.toggle('off', n.dataset.note !== String(now));
    draw();
  });
  function nearest(pts, x) { let best = 0; pts.forEach((p, i) => { if (Math.abs(p[0] - x) < Math.abs(pts[best][0] - x)) best = i; }); return best; }
  const point = (e) => {
    const box = svg.getBoundingClientRect(), share = ((e.clientX - box.left) / box.width) * 100;
    slider.value = nearest(c.scenarios[now].points, c.x0 + ((share - 1.5) / 97) * (c.x1 - c.x0));
    draw();
  };
  svg.addEventListener('pointermove', (e) => { if (e.pointerType === 'mouse' || e.buttons) point(e); });
  svg.addEventListener('pointerdown', point);
  draw();
}

// A set of buttons where exactly one is pressed.
const choose = (buttons, onPick) => { for (const b of buttons) b.addEventListener('click', () => { for (const x of buttons) x.setAttribute('aria-pressed', x === b); onPick(b); }); };

// ---- findings ----
const rows = $$('#rows > li');
if (rows.length) {
  const texts = rows.map((r) => r.textContent.toLowerCase());
  const box = $('#find'), none = $('#rows-none');
  let kind = '', open = false;
  const more = $('#more'), first = +$('#rows').dataset.first;
  const apply = () => {
    const words = box.value.toLowerCase().split(/\s+/).filter(Boolean);
    let n = 0;
    const short = more && !open && !kind && !words.length;
    rows.forEach((r, i) => { const ok = (!kind || r.dataset.kind === kind) && words.every((w) => texts[i].includes(w)); n += ok; r.hidden = !ok || (short && n > first); });
    if (more) more.parentNode.hidden = !short;
    none.hidden = n > 0;
  };
  more?.addEventListener('click', () => { open = true; apply(); $('summary', rows[first]).focus(); });
  apply();
  $('#rows').classList.add('ready');
  box.addEventListener('input', apply);
  choose($$('[data-kind][aria-pressed]'), (b) => { kind = b.dataset.kind; apply(); });

  // The details live on the finding's own page and are fetched when a row is opened.
  for (const d of $$('details[data-src]')) d.addEventListener('toggle', async () => {
    if (!d.open || d.dataset.done) return;
    d.dataset.done = '1';
    const slot = $('.slot', d);
    slot.replaceChildren($('#loading').content.cloneNode(true));
    try {
      const res = await fetch(d.dataset.src);
      if (!res.ok) throw new Error(res.status);
      const part = new DOMParser().parseFromString(await res.text(), 'text/html').querySelector('.detail');
      for (const h of part.querySelectorAll('h2')) { const h4 = document.createElement('h4'); h4.append(...h.childNodes); h.replaceWith(h4); }
      slot.replaceChildren(document.adoptNode(part));
    } catch {
      delete d.dataset.done;
      slot.replaceChildren($('#failed').content.cloneNode(true));
    }
  });
}

// ---- index of Acts ----
const table = $('#table');
if (table) {
  const body = table.tBodies[0], size = +table.dataset.size, heads = $$('thead th', table);
  const cols = heads.map((h) => $('button', h).dataset.col);
  const all = [...body.rows].map((tr) => ({ tr, topics: tr.dataset.t.split(' '), v: [...tr.cells].map((c, i) => (i ? +c.textContent.replace(/\D/g, '') : c.textContent)) }));
  const box = $('#look'), select = $('#sort'), prev = $('#prev'), next = $('#next');
  let topic = '', col = 0, down = false, page = 1;
  const draw = () => {
    const words = box.value.toLowerCase().split(/\s+/).filter(Boolean);
    const hits = all.filter((a) => (!topic || a.topics.includes(topic)) && words.every((w) => a.v[0].toLowerCase().includes(w)));
    hits.sort((a, b) => (col ? a.v[col] - b.v[col] : 0) * (down ? -1 : 1) || a.v[0].localeCompare(b.v[0], 'en') * (!col && down ? -1 : 1));
    const pages = Math.max(1, Math.ceil(hits.length / size));
    page = Math.min(page, pages);
    body.replaceChildren(...hits.slice((page - 1) * size, page * size).map((a) => a.tr));
    heads.forEach((h, i) => (i === col ? h.setAttribute('aria-sort', down ? 'descending' : 'ascending') : h.removeAttribute('aria-sort')));
    table.dataset.show = col ? cols[col] : 'broken';
    select.value = cols[col];
    table.hidden = !hits.length; $('#acts-none').hidden = hits.length > 0;
    prev.disabled = page === 1; next.disabled = page === pages;
    fill($('#acts-shown'), { n: count(hits.length) });
    fill($('#acts-page'), { page, pages });
  };
  // Numbers start with the largest, names with A.
  const sort = (i, flip) => { down = flip && i === col ? !down : i > 0; col = i; page = 1; draw(); };
  heads.forEach((h, i) => $('button', h).addEventListener('click', () => sort(i, true)));
  select.addEventListener('change', () => sort(cols.indexOf(select.value)));
  box.addEventListener('input', () => { page = 1; draw(); });
  choose($$('[data-topic]'), (b) => { topic = b.dataset.topic; page = 1; draw(); });
  const turn = (by) => () => { page += by; draw(); if (table.getBoundingClientRect().top < 0) table.scrollIntoView(); };
  prev.addEventListener('click', turn(-1));
  next.addEventListener('click', turn(1));
  $('[data-sort-acts]')?.addEventListener('click', (e) => sort(cols.indexOf(e.currentTarget.dataset.sortActs)));
  draw();
  table.classList.add('ready');
}
