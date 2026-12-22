// Builds the site, crawls every page in every language, and exits 1 if anything is wrong.
// Usage: node test/run.mjs [--real] [--quick] [--shots DIR]
//   --real   test the live data and translations instead of the sample
//   --quick  in the browser, open only one page of each type per language
import { execFileSync } from 'node:child_process';
import fs from 'node:fs';
import path from 'node:path';
import { fileURLToPath } from 'node:url';
import { createRequire } from 'node:module';
import { launch, freePort } from './chrome.mjs';
import { serve } from './server.mjs';
import { LANGS } from '../templates.mjs';

const HERE = path.dirname(fileURLToPath(import.meta.url)), SITE = path.dirname(HERE), TMP = path.join(HERE, '.tmp');
const real = process.argv.includes('--real'), quick = process.argv.includes('--quick');
const shots = process.argv.includes('--shots') ? path.resolve(process.argv[process.argv.indexOf('--shots') + 1]) : null;
const AXE = fs.readFileSync(createRequire(import.meta.url).resolve('axe-core/axe.min.js'), 'utf8');
const PUBLIC = 'https://singapore-law-lean.pinchen.me';

const problems = new Map();
const fail = (kind, page, detail) => { const k = `${kind}: ${detail}`; problems.set(k, [...(problems.get(k) ?? []), page]); };

// ---- translations: same keys, same {placeholders} -----------------------------------------------
const I18N = path.join(SITE, '../i18n');
const enUi = JSON.parse(fs.readFileSync(path.join(I18N, 'ui.en.json'), 'utf8'));
const holes = (s) => (s.match(/\{\w+\}/g) ?? []).sort().join();
const pending = [];
for (const { code } of LANGS.slice(1)) {
  const file = path.join(I18N, `ui.${code}.json`);
  if (!fs.existsSync(file)) { pending.push(code); continue; }
  const ui = JSON.parse(fs.readFileSync(file, 'utf8'));
  for (const k of Object.keys(enUi)) if (!ui[k]) fail('missing string', `ui.${code}.json`, k); else if (holes(ui[k]) !== holes(enUi[k])) fail('placeholders differ', `ui.${code}.json`, k);
  for (const k of Object.keys(ui)) if (!(k in enUi)) fail('unknown string', `ui.${code}.json`, k);
}

// ---- builds -------------------------------------------------------------------------------------
fs.rmSync(TMP, { recursive: true, force: true });
const build = (name, ...args) => { const out = path.join(TMP, name, 'out'); console.log(execFileSync('node', [path.join(SITE, 'build.mjs'), '--out', out, ...args], { encoding: 'utf8' }).trim()); return out; };
const main = build('main', ...(real ? [] : ['--sample']));

// Stand-in translations, about 40% longer than English, with long words, in each script. They test the layout only.
const FILL = {
  'zh-hans': '法律条文逐字核对结果说明', 'zh-hant': '法律條文逐字核對結果說明',
  ms: 'ketidakseragaman pertanggungjawaban undang-undang berkanun ', ta: 'சட்டப்பிரிவுகளின் சரிபார்ப்புமுடிவுகள் குறிப்புகளுக்கான ',
};
const stretch = (text, code) => {
  const want = Math.ceil(text.length * (code.startsWith('zh') ? 0.6 : 1.4)), marks = (text.match(/\{\w+\}/g) ?? []).join(' ');
  return `${FILL[code].repeat(Math.ceil(want / FILL[code].length)).slice(0, Math.max(want, 4)).trim()}${marks && ` ${marks}`}`;
};
const fake = path.join(TMP, 'i18n');
fs.mkdirSync(fake, { recursive: true });
fs.writeFileSync(path.join(fake, 'ui.en.json'), JSON.stringify(enUi));
const sampleFindings = JSON.parse(fs.readFileSync(path.join(SITE, 'sample/findings.json'), 'utf8'));
for (const { code } of LANGS.slice(1)) {
  fs.writeFileSync(path.join(fake, `ui.${code}.json`), JSON.stringify(Object.fromEntries(Object.entries(enUi).map(([k, v]) => [k, stretch(v, code)]))));
  fs.writeFileSync(path.join(fake, `findings.${code}.json`), JSON.stringify(Object.fromEntries(sampleFindings.map((f) => [f.id, { title: stretch(f.title, code), summary: stretch(f.summary, code), example: stretch(f.example, code), caveat: stretch(f.caveat, code) }]))));
}
// The hero in every language, and a hero with no chart.
const hero = JSON.parse(fs.readFileSync(path.join(SITE, 'sample/hero.json'), 'utf8'));
const spread = (v, k) => { if (Array.isArray(v)) return v.map((x) => spread(x)); if (!v || typeof v !== 'object') return v; if (v.en) return k === 'number' ? v : { en: v.en, ...Object.fromEntries(LANGS.slice(1).map(({ code }) => [code, stretch(v.en, code)])) }; return Object.fromEntries(Object.entries(v).map(([key, x]) => [key, spread(x, key)])); };
fs.writeFileSync(path.join(TMP, 'hero.json'), JSON.stringify(spread(hero)));
fs.writeFileSync(path.join(TMP, 'no-hero.json'), '{}');
const stress = build('stress', '--sample', '--i18n', fake, '--hero', path.join(TMP, 'hero.json'));
const plain = build('plain', '--sample', '--hero', path.join(TMP, 'no-hero.json'));
const nothing = path.join(TMP, 'nothing'); // A copy of the builder with no data folder beside it.
fs.mkdirSync(path.join(nothing, 'i18n'), { recursive: true });
fs.copyFileSync(path.join(I18N, 'ui.en.json'), path.join(nothing, 'i18n/ui.en.json'));
for (const f of ['build.mjs', 'templates.mjs', 'chart.mjs', 'topics.mjs', 'static']) fs.cpSync(path.join(SITE, f), path.join(nothing, 'site', f), { recursive: true });
execFileSync('node', [path.join(nothing, 'site/build.mjs')]);
const empty = path.join(nothing, 'site/out');

// ---- HTML checks on every file ------------------------------------------------------------------
const pagesOf = (root) => fs.readdirSync(root, { recursive: true }).filter((f) => f.endsWith('index.html')).map((f) => `/${f.slice(0, -10)}`).sort();
const langOf = (url) => LANGS.find((l) => l.code !== 'en' && url.startsWith(`/${l.code}/`)) ?? LANGS[0];
const attrs = (html, re) => [...html.matchAll(re)].map((m) => m[1].replace(/&amp;/g, '&'));

function checkHtml(root) {
  const pages = pagesOf(root), ids = new Map(), html = new Map();
  for (const p of pages) { const h = fs.readFileSync(path.join(root, p, 'index.html'), 'utf8'); html.set(p, h); ids.set(p, new Set(attrs(h, /\sid="([^"]+)"/g))); }
  for (const { code } of LANGS) { const p = code === 'en' ? '/404.html' : `/${code}/404.html`; html.set(p, fs.readFileSync(path.join(root, p), 'utf8')); ids.set(p, new Set()); }
  for (const [p, h] of html) {
    const lang = langOf(p), rest = lang.code === 'en' ? p : p.slice(lang.code.length + 1);
    if (!h.includes(`<html lang="${lang.tag}">`)) fail('lang', p, 'wrong or missing lang on <html>');
    const text = h.replace(/<script[\s\S]*?<\/script>/g, '').replace(/data-text="[^"]*"/g, '');
    for (const m of text.match(/\{\w+\}|[>\"/]undefined[<\"/]|\[object Object\]|\bNaN\b/g) ?? []) if (!/<pre class="lean"/.test(h) || m !== '{n}') fail('missing string', p, `found ${m}`);
    if (!/<title[^>]*>[^<]+<\/title>/.test(h) || !/<meta property="og:title" content="[^"]+">/.test(h)) fail('missing string', p, 'title');
    if ((h.match(/<h1/g) ?? []).length !== 1) fail('structure', p, 'needs exactly one h1');
    const all = attrs(h, /\sid="([^"]+)"/g);
    if (new Set(all).size !== all.length) fail('structure', p, 'an id is used twice');
    if (!p.endsWith('404.html')) {
      for (const l of LANGS) {
        const other = (l.code === 'en' ? '' : `/${l.code}`) + rest;
        if (!h.includes(`hreflang="${l.tag}" href="${PUBLIC}${other}"`)) fail('hreflang', p, `no link to ${l.tag}`);
        if (!h.includes(`<li><a href="${other}" lang="${l.tag}"`)) fail('language picker', p, `does not keep the page for ${l.tag}`);
        if (!html.has(other)) fail('broken link', p, other);
      }
    }
    for (const href of new Set(attrs(h, /\s(?:href|src|data-src)="([^"]+)"/g))) {
      if (/^https:/.test(href)) { if (/<(?:script|img|link rel="(?:stylesheet|preload|icon)")[^>]*https:/.test(h)) fail('third party', p, href); continue; }
      const u = new URL(href, `http://x${p}`), target = u.pathname;
      if (target.endsWith('/') ? !html.has(target) : !fs.existsSync(path.join(root, target))) fail('broken link', p, href);
      else if (u.hash && target.endsWith('/') && !ids.get(target).has(u.hash.slice(1))) fail('broken link', p, `${href} has no such place`);
    }
  }
  return pages;
}
const mainPages = checkHtml(main), stressPages = checkHtml(stress);
for (const root of [plain, empty]) checkHtml(root);

// ---- browser ------------------------------------------------------------------------------------
const LAYOUT = `(() => {
  const out = [], w = document.documentElement.clientWidth;
  if (document.documentElement.scrollWidth > w) out.push('page scrolls sideways');
  const name = (e) => e.tagName.toLowerCase() + (e.className && typeof e.className === 'string' ? '.' + e.className.split(' ')[0] : '');
  for (const e of document.querySelectorAll('body *')) {
    if (e.closest('pre, .scroll, .vh, .skip, .off, details:not([open]) > :not(summary)') || !e.getClientRects().length) continue;
    const r = e.getBoundingClientRect();
    if (r.width && (r.right > w + 1 || r.left < -1)) out.push(name(e) + ' leaves the screen');
    if (!e.closest('svg') && getComputedStyle(e).display !== 'inline' && e.scrollWidth > e.clientWidth + 2 && e.clientWidth && !['INPUT', 'SELECT'].includes(e.tagName)) out.push(name(e) + ' text overflows its box');
  }
  const keys = [...document.querySelectorAll('.plot g:not(.off) .key')].map((t) => t.getBoundingClientRect());
  keys.forEach((a, i) => keys.slice(i + 1).forEach((b) => { if (a.left < b.right && b.left < a.right && a.top < b.bottom && b.top < a.bottom) out.push('chart labels overlap'); }));
  return [...new Set(out)];
})()`;
const axeRun = (rules) => `axe.run(document, ${rules ? `{runOnly:{type:'rule',values:${JSON.stringify(rules)}}}` : "{runOnly:['wcag2a','wcag2aa','wcag21a','wcag21aa','wcag22aa','best-practice']}"}).then((r) => r.violations.map((v) => v.id + ' at ' + v.nodes.slice(0, 2).map((n) => n.target.join(' ')).join(' | ')))`;
// The biggest shift is measured from the first paint, at phone width.
const SHIFT = `new Promise((r) => { let s = 0; const o = new PerformanceObserver((l) => { for (const e of l.getEntries()) if (!e.hadRecentInput) s += e.value; }); o.observe({ type: 'layout-shift', buffered: true }); setTimeout(() => r(s), 30); })`;

async function visit(t, origin, url, label) {
  const page = label + url;
  await t.scheme('light');
  await t.size(360, 800);
  await t.go(origin + url);
  const shift = await t.run(SHIFT);
  if (shift > 0.01) fail('layout shift', page, `more than 0.01 (${shift.toFixed(3)})`);
  for (const x of await t.run(LAYOUT)) fail('overflow at 360', page, x);
  await t.run(AXE);
  for (const x of await t.run(axeRun())) fail('accessibility', page, x);
  await t.size(1280, 900);
  for (const x of await t.run(LAYOUT)) fail('overflow at 1280', page, x);
  await t.scheme('dark');
  for (const x of await t.run(axeRun(['color-contrast']))) fail('accessibility, dark', page, x);
  for (const x of t.errors) fail('console', page, x);
  for (const x of t.requests) if (!x.startsWith(origin) && !x.startsWith('data:')) fail('third party', page, x);
}

// Uses the home page as a reader would. Each step returns true when it worked.
const JOURNEY = {
  'chart: slider changes the readouts': `(() => { const s = document.querySelector('#slider'), d = () => document.querySelector('.readouts').textContent, a = d(); s.value = 2; s.dispatchEvent(new Event('input')); return d() !== a && s.getAttribute('aria-valuetext').length > 5; })()`,
  'chart: a scenario tab changes the drawing': `(() => { const b = document.querySelectorAll('[data-scenario]')[1]; b.click(); return b.getAttribute('aria-pressed') === 'true' && document.querySelectorAll('.plot g.off').length === 2 && !document.querySelector('[data-layer="1"]').matches('.off'); })()`,
  'findings: 12 rows, then all of them': `(() => { const n = () => [...document.querySelectorAll('#rows > li')].filter((r) => !r.hidden).length, a = n(); document.querySelector('#more').click(); return a === 12 && n() === document.querySelectorAll('#rows > li').length; })()`,
  'findings: kind filter': `(() => { const b = document.querySelector('button[data-kind=gap]'); b.click(); const n = [...document.querySelectorAll('#rows > li')].filter((r) => !r.hidden); return n.length === +b.querySelector('span:last-child').textContent && n.every((r) => r.dataset.kind === 'gap'); })()`,
  'findings: search with no result says so': `(() => { const i = document.querySelector('#find'); i.value = 'zzzz'; i.dispatchEvent(new Event('input')); const ok = !document.querySelector('#rows-none').hidden; i.value = ''; i.dispatchEvent(new Event('input')); document.querySelector('button[data-kind=""]').click(); return ok && document.querySelector('#rows-none').hidden; })()`,
  'findings: an opened row loads its details': `new Promise((r) => { const d = document.querySelector('#rows details'); d.open = true; setTimeout(() => r(!!d.querySelector('.detail blockquote')), 600); })`,
  'acts: 20 rows on a page, and paging moves on': `(() => { const f = () => document.querySelector('#table tbody a').textContent, a = f(), n = document.querySelectorAll('#table tbody tr').length; document.querySelector('#next').click(); const b = f(); document.querySelector('#prev').click(); return n === 20 && a !== b && f() === a; })()`,
  'acts: sorting by broken references puts the most first': `(() => { document.querySelector('[data-col=broken]').click(); const v = [...document.querySelectorAll('#table tbody tr')].map((r) => +r.cells[3].textContent); return v[0] > 0 && v.every((x, i) => !i || x <= v[i - 1]); })()`,
  'acts: search and topic filter': `(() => { const i = document.querySelector('#look'); i.value = 'umbrella tax'; i.dispatchEvent(new Event('input')); const n = document.querySelectorAll('#table tbody tr').length; i.value = ''; i.dispatchEvent(new Event('input')); document.querySelector('[data-topic=tax]').click(); return n === 2 && [...document.querySelectorAll('#table tbody tr')].every((r) => r.dataset.t.includes('tax')); })()`,
  'language: the picker keeps the place on the page': `(() => { location.hash = 'acts'; const a = document.querySelector('.lang a[hreflang=ta]'); a.addEventListener('click', (e) => e.preventDefault()); a.click(); return a.getAttribute('href').endsWith('/ta/#acts') || a.href.endsWith('/ta/#acts'); })()`,
};

let chrome, servers = [], visited = 0;
const cleanup = async () => {
  if (chrome) {
    const c = chrome; chrome = null;
    const pid = await c.close();
    let alive = true;
    try { process.kill(pid, 0); } catch { alive = false; }
    console.log(alive ? `Chrome ${pid} is STILL RUNNING` : `Chrome ${pid} has exited`);
    if (alive) process.exitCode = 1;
  }
  for (const s of servers.splice(0)) await s.close();
};
for (const s of ['SIGINT', 'SIGTERM']) process.on(s, async () => { await cleanup(); process.exit(130); });

const started = Date.now();
try {
  const a = await serve(main, await freePort()); servers.push(a);
  const b = await serve(stress, await freePort()); servers.push(b);
  const c = await serve(plain, await freePort()); servers.push(c);
  const d = await serve(empty, await freePort()); servers.push(d);
  chrome = await launch();

  // Stress build: every home, finding and 404 page type, and a few Acts, in the four long languages.
  const firstOf = (list) => { const seen = {}; return list.filter((p) => { const k = langOf(p).code + (p.match(/(findings|acts)\//)?.[1] ?? 'home'); seen[k] = (seen[k] ?? 0) + 1; return seen[k] <= 3; }); };
  const queue = [
    ...(quick ? firstOf(mainPages) : mainPages).map((p) => [a.origin, p, '']),
    ...firstOf(stressPages).filter((p) => langOf(p).code !== 'en').map((p) => [b.origin, p, 'stress']),
    [c.origin, '/', 'no hero'], [c.origin, '/ta/', 'no hero'], [d.origin, '/', 'no data'], [d.origin, '/ms/', 'no data'],
  ];
  const total = queue.length;
  await Promise.all(Array.from({ length: 6 }, async () => {
    const t = await chrome.tab();
    for (let job; (job = queue.shift());) {
      try { await visit(t, ...job); } catch (e) { fail('crash', job[2] + job[1], e.message); }
      if (++visited % 500 === 0) console.log(`${visited} of ${total} pages opened`);
    }
  }));

  const t = await chrome.tab();
  if (!real) {
    await t.scheme('light'); await t.size(1280);
    await t.go(`${a.origin}/`);
    for (const [name, code] of Object.entries(JOURNEY)) if (!(await t.run(code))) fail('journey', '/', name);
    await t.run(AXE);
    for (const x of await t.run(axeRun())) fail('accessibility', '/ with a row open', x);
    for (const x of t.errors) fail('console', '/ journey', x);
    // Without JavaScript every Act and finding must still be there, and the script-only controls must not.
    await t.send('Emulation.setScriptExecutionDisabled', { value: true });
    await t.go(`${a.origin}/`);
    const { root } = await t.send('DOM.getDocument', { depth: 0 });
    const boxes = async (sel) => { const { nodeIds } = await t.send('DOM.querySelectorAll', { nodeId: root.nodeId, selector: sel }); let n = 0; for (const nodeId of nodeIds) n += await t.send('DOM.getBoxModel', { nodeId }).then(() => 1, () => 0); return [n, nodeIds.length]; };
    const [seen, rows] = await boxes('#table tbody tr');
    if (seen !== rows || rows !== mainPages.filter((p) => p.startsWith('/acts/')).length) fail('no JavaScript', '/', `only ${seen} Acts are visible`);
    const [shown, every] = await boxes('#rows > li');
    if (shown !== every || !every) fail('no JavaScript', '/', `only ${shown} findings are visible`);
    if ((await boxes('.js'))[0]) fail('no JavaScript', '/', 'controls that need JavaScript are visible');
    await t.send('Emulation.setScriptExecutionDisabled', { value: false });
  }

  if (shots) {
    fs.mkdirSync(shots, { recursive: true });
    const finding = mainPages.find((p) => p.startsWith('/findings/')), act = mainPages.find((p) => p.startsWith('/acts/kite-string')) ?? mainPages.find((p) => p.startsWith('/acts/'));
    for (const [name, origin, url] of [['home', a.origin, '/'], ['finding', a.origin, finding], ['act', a.origin, act], ['plain', c.origin, '/'], ['empty', d.origin, '/'], ['stress-ta', b.origin, '/ta/'], ['stress-ms', b.origin, '/ms/'], ['stress-zh', b.origin, '/zh-hans/']]) {
      if (!url) continue;
      for (const [size, w, h] of [['phone', 390, 844], ['desktop', 1440, 960]]) for (const scheme of name.startsWith('stress') ? ['light'] : ['light', 'dark']) {
        await t.scheme(scheme); await t.size(w, h); await t.go(origin + url);
        await t.shot(path.join(shots, `${name}-${size}-${scheme}.png`));
        await t.shot(path.join(shots, `${name}-${size}-${scheme}-full.png`), true);
      }
    }
  }
} catch (e) {
  fail('tester', '-', e.stack);
} finally {
  await cleanup();
  fs.rmSync(TMP, { recursive: true, force: true });
}

console.log(`${mainPages.length + stressPages.length} HTML files checked, ${visited} pages opened at 360 and 1280 px in ${Math.round((Date.now() - started) / 1000)} s`);
if (pending.length) console.log(`Not translated yet, shown in English: ${pending.join(', ')}`);
for (const [k, pages] of [...problems].slice(0, 60)) console.log(`FAIL ${k}\n     ${pages.length} page(s), such as ${pages[0]}`);
console.log(problems.size ? `FAILED: ${problems.size} kinds of problem` : 'PASSED');
if (problems.size) process.exitCode = 1;
