const $ = (s, root = document) => root.querySelector(s);
const $$ = (s, root = document) => [...root.querySelectorAll(s)];
const count = (n) => n.toLocaleString('en-SG');

// Menus: arrows, Home, End and first letters move through an open menu. Escape or a click elsewhere closes it.
for (const menu of $$('.menu')) {
  const head = $('summary', menu), items = $$('li > *', menu), current = () => Math.max(0, items.findIndex((x) => x.ariaCurrent));
  const shut = (back) => { menu.open = false; if (back) head.focus(); };
  addEventListener('click', (e) => { if (!menu.contains(e.target)) shut(); });
  menu.addEventListener('focusout', (e) => { if (e.relatedTarget && !menu.contains(e.relatedTarget)) shut(); });
  menu.addEventListener('keydown', (e) => {
    const at = items.indexOf(document.activeElement), to = (i) => { e.preventDefault(); items[(i + items.length) % items.length].focus(); };
    if (!menu.open) { if (at < 0 && ['ArrowDown', 'ArrowUp'].includes(e.key)) { menu.open = true; to(current()); } return; }
    if (e.key === 'Escape') { e.preventDefault(); shut(true); }
    else if (e.key === 'ArrowDown') to(at < 0 ? current() : at + 1);
    else if (e.key === 'ArrowUp') to(at < 0 ? current() : at - 1);
    else if (e.key === 'Home') to(0);
    else if (e.key === 'End') to(items.length - 1);
    else if (e.key.length === 1 && e.key !== ' ' && !e.metaKey && !e.ctrlKey) {
      const next = [...items.slice(at + 1), ...items.slice(0, at + 1)].find((x) => x.textContent.toLowerCase().startsWith(e.key.toLowerCase()));
      if (next) to(items.indexOf(next));
    }
  });
}
// Changing the language keeps the place on the page.
for (const a of $$('.lang a')) a.addEventListener('click', () => { a.hash = location.hash; });

// A dialog closes with its button, with Escape and with a click outside. The box fills the dialog, so a press on the dialog itself landed outside it.
// The focus goes back to where it was. Its ring shows only if the keyboard opened or closed the dialog.
let keys = false;
addEventListener('keydown', () => { keys = true; for (const x of $$('[data-quiet]')) delete x.dataset.quiet; }, true);
addEventListener('pointerdown', () => { keys = false; }, true);
const quiet = (x, on) => { if (on) x.dataset.quiet = ''; else delete x.dataset.quiet; };
const shows = (box, opener) => {
  const byKey = keys;
  quiet(opener, !byKey);
  if (box.open) return;
  box.showModal(); quiet(document.activeElement, !byKey);
  box.addEventListener('close', () => { if (box.open) return; quiet(opener, !byKey && !keys); opener.focus({ preventScroll: true }); }, { once: true });
};
const shuts = (box, button) => {
  let outside = false;
  button.addEventListener('click', () => box.close());
  box.addEventListener('pointerdown', (e) => { outside = e.target === box; });
  box.addEventListener('click', (e) => { if (outside && e.target === box) box.close(); });
};

// ---- "What is Lean?" ----
const lean = $('#lean');
{
  const reveal = $('.reveal', lean), n = { a: 3, b: 5 };
  const draw = () => {
    for (const k of ['a', 'b']) {
      const box = $(`[data-num=${k}]`, lean);
      $('output', box).textContent = n[k];
      $$(`.${k} .pair`, lean).forEach((p, i) => p.classList.toggle('in', i < (n[k] - 1) / 2));
      for (const x of $$('button', box)) x.disabled = n[k] + +x.dataset.by < 1 || n[k] + +x.dataset.by > 11;
    }
    $('.total', lean).textContent = n.a + n.b;
  };
  for (const x of $$('[data-by]', lean)) x.addEventListener('click', () => { n[x.closest('[data-num]').dataset.num] += +x.dataset.by; draw(); });
  $('#prove', lean).addEventListener('click', () => {
    lean.classList.add('proved');
    reveal.replaceChildren($('template', lean).content.cloneNode(true));
    const dare = $('.dare button', reveal);
    dare.addEventListener('click', () => { $('.no', reveal).hidden = false; });
    quiet(dare, !keys); dare.focus({ preventScroll: true });
  });
  lean.addEventListener('close', () => { lean.classList.remove('proved'); reveal.replaceChildren(); Object.assign(n, { a: 3, b: 5 }); draw(); }); // Next time it starts again.
  draw();
  $('#what').addEventListener('click', () => shows(lean, $('#what')));
  shuts(lean, $('.x', lean));
}

// The section being read is marked in the row of section names.
const names = new Map($$('.sections a').map((a) => [$(a.hash), a]).filter(([x]) => x));
if (names.size) {
  const seen = new IntersectionObserver((list) => {
    for (const x of list) x.target.dataset.seen = x.isIntersecting ? '1' : '';
    const now = [...names.keys()].findLast((x) => x.dataset.seen);
    for (const [x, a] of names) x === now ? a.setAttribute('aria-current', 'true') : a.removeAttribute('aria-current');
  }, { rootMargin: '0px 0px -70% 0px' });
  for (const x of names.keys()) seen.observe(x);
}

const copy = $('#copy');
copy?.addEventListener('click', async () => {
  await navigator.clipboard.writeText(location.origin + location.pathname);
  const [before, after] = copy.children;
  before.hidden = true; after.hidden = false;
  setTimeout(() => { before.hidden = false; after.hidden = true; }, 2000);
});

// ---- charts ----
const chart = (card) => {
  const c = JSON.parse($('script', card).textContent);
  const slider = $('.slider input', card), svg = $('.plot', card), cursor = $('.cursor', card), dot = $('.dot', card);
  const cells = $$('.readouts dd', card), days = $$('.strip rect', card), tabs = $$('[data-scenario]', card);
  let now = 0;
  const show = (n, r) => {
    const d = r.decimals ?? (Number.isInteger(n) ? 0 : 2);
    return `${n < 0 ? '−' : r.signed && n > 0 ? '+' : ''}${r.prefix ?? ''}${Math.abs(n).toLocaleString('en-SG', { minimumFractionDigits: d, maximumFractionDigits: d })}${r.suffix ?? ''}`;
  };
  const X = (v) => 1.5 + ((v - c.x0) / (c.x1 - c.x0 || 1)) * 97;
  const draw = () => {
    const { points, y0, y1 } = c.scenarios[now], p = points[slider.value];
    cursor.setAttribute('x1', `${X(p[0])}%`); cursor.setAttribute('x2', `${X(p[0])}%`);
    dot.setAttribute('cx', `${X(p[0])}%`);
    card.classList.toggle('bad', c.scenarios[now].drop != null && +slider.value >= c.scenarios[now].drop);
    dot.setAttribute('cy', c.TOP + (1 - (p[c.plot] - y0) / (y1 - y0)) * c.H);
    c.readouts.forEach((r, i) => {
      cells[i].textContent = show(p[r.column], r);
      cells[i].classList.toggle('loss', r.signed ? p[r.column] < 0 : !!r.loss && p[r.column] > 0);
    });
    if (days.length) {
      const lost = p[c.strip];
      days.forEach((d, i) => { d.classList.toggle('on', i < p[0]); d.classList.toggle('lost', i < lost); });
      $('.strip strong', card).textContent = lost.toLocaleString('en-SG');
    }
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
  svg.addEventListener('pointermove', (e) => { if (e.buttons) point(e); });
  svg.addEventListener('pointerdown', (e) => { svg.setPointerCapture(e.pointerId); point(e); });
  draw();
};
$$('.chart').forEach(chart);

// ---- diagrams ----
const diagram = (card) => {
  const c = JSON.parse($('script', card).textContent), radios = $$('input', card), items = $$('.it', card);
  const steps = $$('[data-by]', card), moves = $('.moves', card), status = $('[role=status]', card);
  let n = +c.start || 0;
  const draw = (tell) => {
    const on = radios.filter((r) => r.checked), s = c.states[radios.length ? on.map((r) => r.value).join() : n];
    card.classList.toggle('bad', s.bad);
    for (const box of $$('[data-stack]', card)) [...box.children].forEach((x, i) => x.classList.toggle('off', i !== s[box.dataset.stack]));
    $('.term .fill', card).setAttribute('width', `${s.share}%`);
    if (moves) moves.style.transform = `translateX(${radios.indexOf(on[0]) * 100}%)`;
    items.forEach((x, i) => x.classList.toggle('in', i < n));
    if (items.length) $('[data-count]', card).textContent = n;
    for (const b of steps) b.setAttribute('aria-disabled', n + +b.dataset.by < c.min || n + +b.dataset.by > c.max);
    const seen = (box) => [...box.children].find((x) => !x.classList.contains('off')).textContent;
    if (tell) status.textContent = `${items.length ? `${$('.step p', card).textContent}. ` : ''}${$$('[data-stack]', card).map((b) => `${b.closest('dd') ? `${b.closest('dd').previousElementSibling.textContent}: ` : ''}${seen(b)}`).join('. ')}.`;
  };
  for (const r of radios) r.addEventListener('change', () => draw(true));
  for (const b of steps) b.addEventListener('click', () => { if (b.getAttribute('aria-disabled') === 'true') return; n += +b.dataset.by; draw(true); });
  // The drawing works too: tap an item to add or remove up to it, or drag the kidney to someone.
  $('.items', card)?.addEventListener('click', (e) => {
    const i = items.indexOf(e.target.closest('.it'));
    if (i < 0) return;
    n = Math.max(c.min, i < n ? i : i + 1); draw(true);
  });
  if (moves) {
    const thing = $('path', moves), at = () => radios.findIndex((r) => r.checked);
    let from = null;
    thing.addEventListener('pointerdown', (e) => { from = e.clientX; thing.setPointerCapture(e.pointerId); moves.classList.add('held'); });
    thing.addEventListener('pointermove', (e) => { if (from != null) moves.style.transform = `translateX(calc(${at() * 100}% + ${e.clientX - from}px))`; });
    const drop = (e) => {
      if (from == null) return;
      const by = Math.round((e.clientX - from) / moves.getBoundingClientRect().width), to = Math.max(0, Math.min(radios.length - 1, at() + by)), moved = to !== at();
      from = null; moves.classList.remove('held'); radios[to].checked = true; draw(moved);
    };
    thing.addEventListener('pointerup', drop); thing.addEventListener('pointercancel', drop);
  }
  draw();
};
$$('.diagram').forEach(diagram);

// ---- hero: several findings in turn ----
const hero = $('#hero');
if (hero) {
  const slides = $$('.slide', hero), names = $$('.jump button', hero), still = matchMedia('(prefers-reduced-motion: reduce)');
  let now = 0, timer = 0, stopped = still.matches, hover = false, focus = false;
  const show = (i) => {
    now = (i + slides.length) % slides.length;
    slides.forEach((s, k) => s.classList.toggle('on', k === now));
    names.forEach((d, k) => (k === now ? d.setAttribute('aria-current', 'true') : d.removeAttribute('aria-current')));
    const row = names[0].parentNode, d = names[now];
    row.scrollTo({ left: d.offsetLeft - row.offsetLeft });
  };
  const plan = () => {
    clearTimeout(timer);
    hero.classList.toggle('playing', !stopped);
    hero.classList.remove('running');
    if (stopped || hover || focus || document.hidden) return;
    timer = setTimeout(() => { if (!$('dialog[open]')) show(now + 1); plan(); }, +hero.dataset.every);
    // The line on the current tile fills up in the same time.
    void hero.offsetWidth; hero.style.setProperty('--every', `${hero.dataset.every}ms`); hero.classList.add('running');
  };
  const stop = () => { stopped = true; plan(); };
  // Only a change the reader asked for is announced.
  const go = (i) => { stop(); show(i); $('#hero-status').replaceChildren(names[now].querySelector('.words').cloneNode(true)); };
  names.forEach((d, i) => d.addEventListener('click', () => go(i)));
  $('#hero-play').addEventListener('click', () => { stopped = !stopped; focus = hover = false; plan(); });
  const box = $('.slides', hero);
  for (const type of ['input', 'click', 'pointerdown']) box.addEventListener(type, stop);
  hero.addEventListener('pointerenter', (e) => { if (e.pointerType === 'mouse') { hover = true; plan(); } });
  hero.addEventListener('pointerleave', () => { hover = false; plan(); });
  hero.addEventListener('focusin', (e) => { focus = e.target.matches(':focus-visible'); plan(); });
  hero.addEventListener('focusout', () => { focus = false; plan(); });
  document.addEventListener('visibilitychange', plan);
  still.addEventListener('change', () => { if (still.matches) stop(); });
  // Swipe sideways, except where a sideways drag already means something.
  let from = null;
  box.addEventListener('touchstart', (e) => { from = e.touches.length > 1 || e.target.closest('input, .plot, .scroll, .moves, .grab') ? null : e.touches[0]; }, { passive: true });
  box.addEventListener('touchend', (e) => {
    if (!from) return;
    const x = e.changedTouches[0].clientX - from.clientX, y = e.changedTouches[0].clientY - from.clientY;
    from = null;
    if (Math.abs(x) > 45 && Math.abs(x) > 2 * Math.abs(y)) go(now + (x < 0 ? 1 : -1));
  });
  plan();
}

// A set of buttons where exactly one is pressed.
const choose = (buttons, onPick) => { for (const b of buttons) b.addEventListener('click', () => { for (const x of buttons) x.setAttribute('aria-pressed', x === b); onPick(b); }); };

// ---- lists: findings and references ----
const lists = []; // For each list, its rows and the rows its filter lets through, for Previous and Next.
for (const list of $$('.list')) {
  const ul = $('.rows', list), box = $('input', list), none = $('[data-none]', list), more = $('[data-more]', list), first = +list.dataset.first;
  const chips = $$('[data-kind][aria-pressed]', list);
  let rows = [], passed = [], texts = [], kind = $('[aria-pressed=true]', list).dataset.kind, open = false, rest = list.dataset.rest;
  const read = () => { rows = [...ul.children]; rows.forEach((r, i) => { r.dataset.key ??= `r${i}`; }); texts = rows.map((r) => r.textContent.toLowerCase()); };
  const apply = () => {
    const words = box.value.toLowerCase().split(/\s+/).filter(Boolean);
    const hits = rows.filter((r, i) => (!kind || r.dataset.kind === kind) && words.every((w) => texts[i].includes(w)));
    const short = open || words.length ? hits.length : first;
    passed = hits;
    for (const r of rows) r.hidden = true;
    hits.forEach((r, i) => { r.hidden = i >= short; });
    if (more) { more.parentNode.hidden = hits.length <= short; $('span:not([lang])', more).textContent = count(hits.length); }
    none.hidden = hits.length > 0;
    return hits;
  };
  // References that are no fault are on a page of their own, and are fetched when first asked for.
  const load = async () => {
    if (!rest) return;
    const url = rest; rest = '';
    try {
      const res = await fetch(url);
      if (!res.ok) throw new Error(res.status);
      const doc = new DOMParser().parseFromString(await res.text(), 'text/html');
      ul.append(...[...doc.querySelectorAll('#rest > li')].map((x) => document.adoptNode(x)));
      read();
    } catch { location.href = url; }
  };
  more?.addEventListener('click', () => { const hits = apply(); open = true; apply(); $('a', hits[first]).focus(); });
  read(); apply();
  lists.push({ ul, find: (key) => rows.find((r) => r.dataset.key === key), around: (r) => (passed.includes(r) ? passed : rows) });
  ul.classList.add('ready');
  box.addEventListener('input', apply);
  choose(chips, async (b) => { kind = b.dataset.kind; open = false; if (rest && kind !== 'fault') await load(); apply(); });
}

// ---- a finding or a reference, opened over the page ----
// Opening adds an entry to the history, with the finding's own address, so Back closes it. Every way of closing ends in the dialog's close event.
const reader = $('#reader');
if (reader && lists.length) {
  const body = $('.body', reader), prev = $('#reader-prev'), next = $('#reader-next'), name = document.title, pages = new Map();
  let row = null, list = null, opener = null, byHistory = false;
  const get = (url) => {
    if (!pages.has(url)) pages.set(url, fetch(url).then((r) => { if (!r.ok) throw new Error(r.status); return r.text(); }).then((h) => new DOMParser().parseFromString(h, 'text/html').querySelector('.detail')).catch((e) => { pages.delete(url); throw e; }));
    return pages.get(url);
  };
  const fill = async (r, hash) => {
    row = r;
    const link = $('a', r), here = list.around(r), i = here.indexOf(r), about = $('.about', r), url = link.href;
    $('#reader-kind').replaceChildren($('.tag', r).cloneNode(true));
    $('#reader-title').replaceChildren($('strong', r).cloneNode(true));
    prev.setAttribute('aria-disabled', i === 0); next.setAttribute('aria-disabled', i === here.length - 1);
    body.scrollTop = 0;
    if (about) { document.title = name; const copy = about.cloneNode(true); copy.hidden = false; body.replaceChildren(copy); return; }
    document.title = `${$('strong', r).textContent} | ${name}`;
    const from = document.createElement('p'); from.append($('.from', r).cloneNode(true));
    body.replaceChildren(from, $('#loading').content.cloneNode(true));
    try {
      const part = document.importNode(await get(url), true);
      if (row !== r) return;
      for (const h of $$('h2', part)) { const h3 = document.createElement('h3'); h3.append(...h.childNodes); h.replaceWith(h3); }
      body.replaceChildren(from, part);
      $$('.chart', part).forEach(chart); $$('.diagram', part).forEach(diagram);
      const to = hash && $(hash, part); // Only the text scrolls: scrollIntoView would move the head too.
      if (to) body.scrollTop += to.getBoundingClientRect().top - body.getBoundingClientRect().top;
    } catch {
      if (row !== r) return;
      const sorry = $('#failed').content.cloneNode(true); $('a', sorry).href = url; body.replaceChildren(from, sorry);
    }
  };
  const address = (r, hash = '') => ($('.about', r) ? location.href : $('a', r).href + hash);
  const state = (r) => ({ list: lists.indexOf(list), key: r.dataset.key });
  const open = (r, l, hash) => { list = l; byHistory = false; fill(r, hash); if (!reader.open) shows(reader, opener ?? $('a', r)); };
  document.addEventListener('click', (e) => {
    const a = e.target.closest?.('a[data-open]');
    if (!a || e.button || e.ctrlKey || e.metaKey || e.shiftKey || e.altKey) return; // A new tab or window gets the page itself.
    const l = lists.find((x) => x.ul.contains(a)) ?? lists.find((x) => x.find(a.dataset.open)), r = a.closest('.rows > li') ?? l?.find(a.dataset.open);
    if (!r) return;
    e.preventDefault(); opener = a; list = l;
    history.pushState(state(r), '', address(r, a.hash)); open(r, l, a.hash);
  });
  const step = (by) => () => {
    const here = list.around(row), r = here[here.indexOf(row) + by];
    if (r) { history.replaceState(state(r), '', address(r)); fill(r); }
  };
  prev.addEventListener('click', step(-1)); next.addEventListener('click', step(1));
  shuts(reader, $('#reader-close'));
  reader.addEventListener('close', () => {
    if (reader.open) return; // Back and Forward in quick succession.
    if (!byHistory) history.back(); // Closed by hand, so the entry it added goes too.
    row = null; document.title = name; body.replaceChildren(); opener = null;
  });
  addEventListener('popstate', () => {
    const s = history.state, r = s?.key && lists[s.list]?.find(s.key);
    if (r) open(r, lists[s.list], location.hash); else if (reader.open) { byHistory = true; reader.close(); }
  });
  if (history.state?.key) history.replaceState(null, ''); // Left over from before a reload.
}

// ---- index of Acts ----
const table = $('#table');
if (table) {
  const body = table.tBodies[0], size = +table.dataset.size, heads = $$('thead th', table);
  const cols = heads.map((h) => $('button', h).dataset.col);
  const all = [...body.rows].map((tr) => ({ tr, topics: tr.dataset.t.split(' '), v: [...tr.cells].map((c, i) => (i ? +c.textContent.replace(/\D/g, '') : c.textContent)) }));
  const box = $('#look'), sorts = $$('[data-sort]'), prev = $('#prev'), next = $('#next');
  let topic = '', col = 0, down = false, page = 1;
  const draw = () => {
    const words = box.value.toLowerCase().split(/\s+/).filter(Boolean);
    const hits = all.filter((a) => (!topic || a.topics.includes(topic)) && words.every((w) => a.v[0].toLowerCase().includes(w)));
    hits.sort((a, b) => (col ? a.v[col] - b.v[col] : 0) * (down ? -1 : 1) || a.v[0].localeCompare(b.v[0], 'en') * (!col && down ? -1 : 1));
    const pages = Math.max(1, Math.ceil(hits.length / size));
    page = Math.min(page, pages);
    body.replaceChildren(...hits.slice((page - 1) * size, page * size).map((a) => a.tr));
    heads.forEach((h, i) => (i === col ? h.setAttribute('aria-sort', down ? 'descending' : 'ascending') : h.removeAttribute('aria-sort')));
    table.dataset.show = col ? cols[col] : 'findings';
    for (const b of sorts) b.dataset.sort === cols[col] ? b.setAttribute('aria-current', 'true') : b.removeAttribute('aria-current');
    $('.sort .now').textContent = sorts[col].textContent;
    table.hidden = !hits.length; $('#acts-none').hidden = hits.length > 0;
    prev.disabled = page === 1; next.disabled = page === pages;
    $('#acts-page').textContent = `${page} / ${pages} (${count(hits.length)})`;
  };
  // Numbers start with the largest, names with A.
  const sort = (i, flip) => { down = flip && i === col ? !down : i > 0; col = i; page = 1; draw(); };
  heads.forEach((h, i) => $('button', h).addEventListener('click', () => sort(i, true)));
  sorts.forEach((b, i) => b.addEventListener('click', () => { sort(i); const menu = b.closest('.menu'); menu.open = false; $('summary', menu).focus(); }));
  box.addEventListener('input', () => { page = 1; draw(); });
  choose($$('[data-topic]'), (b) => { topic = b.dataset.topic; page = 1; draw(); });
  const turn = (by) => () => { page += by; draw(); if (table.getBoundingClientRect().top < 0) table.scrollIntoView(); };
  prev.addEventListener('click', turn(-1));
  next.addEventListener('click', turn(1));
  draw();
  table.classList.add('ready');
}
