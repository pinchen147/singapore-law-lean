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
import { LANGS, esc } from '../templates.mjs';
import { chartCard, format } from '../chart.mjs';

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
// The older hero.json, one slide with no list around it.
fs.writeFileSync(path.join(TMP, 'one-hero.json'), JSON.stringify(hero.slides[0]));
const single = fs.readFileSync(path.join(build('single', '--sample', '--hero', path.join(TMP, 'one-hero.json')), 'index.html'), 'utf8');
if (!single.includes('class="slide on"') || !single.includes('class="card chart') || single.includes('class="jump"')) fail('hero', 'single', 'the older hero.json shape does not work');
const nothing = path.join(TMP, 'nothing'); // A copy of the builder with no data folder beside it.
fs.mkdirSync(path.join(nothing, 'i18n'), { recursive: true });
fs.copyFileSync(path.join(I18N, 'ui.en.json'), path.join(nothing, 'i18n/ui.en.json'));
for (const f of ['build.mjs', 'templates.mjs', 'chart.mjs', 'diagram.mjs', 'ink.mjs', 'scenes.mjs', 'stage.mjs', 'start.mjs', 'topics.mjs', 'static']) fs.cpSync(path.join(SITE, f), path.join(nothing, 'site', f), { recursive: true });
execFileSync('node', [path.join(nothing, 'site/build.mjs')]);
const empty = path.join(nothing, 'site/out');

// ---- the numbers behind the hero: data/hero.json must be what Lean calculates ----------------------
if (real) try { console.log(execFileSync('node', [path.join(SITE, 'hero.mjs'), '--check'], { encoding: 'utf8', stdio: ['ignore', 'pipe', 'pipe'] }).trim()); } catch (e) { fail('Lean', 'data/hero.json', (e.stdout?.trim() || e.stderr?.trim().split('\n').find((l) => /Error/.test(l)) || e.message).slice(0, 200)); }
// What each slide must show in one language for every state its controls can reach, in the order of the controls.
const heroData = real ? JSON.parse(fs.readFileSync(path.join(SITE, '../data/hero.json'), 'utf8')) : hero;
const expectedIn = (code) => heroData.slides.map((s) => {
  const file = path.join(I18N, `ui.${code}.json`), own = fs.existsSync(file) ? JSON.parse(fs.readFileSync(file, 'utf8')) : {};
  const say = (k, vars = {}) => (own[k] || enUi[k]).replace(/\{(\w+)\}/g, (_, v) => vars[v]);
  const term = (m) => (m === 0 ? say('diagram.none') : m % 12 || m === 12 ? say(m === 1 ? 'diagram.month' : 'diagram.months', { n: m }) : say(m === 12 ? 'diagram.year' : 'diagram.years', { n: m / 12 }));
  const said = (v) => v[code] ?? v.en;
  if (s.chart) return { finding: s.finding, own: s.chart.scenarios.map((c) => c.drop && format(c.points[c.drop[1]][0])), chart: s.chart.scenarios.map((c) => c.points.map((p) => s.chart.readouts.map((r) => format(p[r.column], r)))), strip: s.chart.strip && s.chart.scenarios.map((c) => c.points.map((p) => p[s.chart.strip.column])) };
  if (!s.diagram) return { finding: s.finding };
  const d = s.diagram, all = Object.entries(d.states);
  if (!all.some(([, x]) => x.bad) || all.every(([, x]) => x.bad)) fail('diagram', s.finding, 'has only one side');
  if (d.states[d.stepper ? d.stepper.start : d.choices.map((c) => c.start).join()].bad) fail('diagram', s.finding, 'does not start on the safe side');
  const wanted = d.stepper ? d.stepper.max - (d.stepper.min ?? 0) + 1 : d.choices.reduce((n, c) => n * c.options.length, 1);
  const states = Object.fromEntries(all.filter(([k]) => !d.stepper || (+k >= (d.stepper.min ?? 0) && +k <= d.stepper.max)).map(([k, x]) => [k, { bad: x.bad, verdict: said(d.verdicts?.[k] ?? (x.bad ? d.bad : d.safe)), jail: term(x.jail), fine: x.fine ? say('diagram.upto', { amount: format(x.fine, { prefix: 'S$' }) }) : say('diagram.none'), share: x.jail / Math.max(...all.map(([, y]) => y.jail)) }]));
  if (Object.keys(states).length !== wanted) fail('diagram', s.finding, `has ${Object.keys(states).length} outcomes for ${wanted} settings`);
  return { finding: s.finding, states };
});
const expected = { '': expectedIn('en'), 'ta/': expectedIn('ta') };
// What the panel under each drawing must say, worked out here from hero.json: two labels, two amounts, and the fines or days.
const PAIRS = { 'B12-01': ['real,child', 'candy,child'], 'B15-02': ['buyer', 'child'], 'B27-03': ['3', '4'], 'B09-01': ['30', '31'] };
const NAMES = { 'B12-01': 'candy', 'B01-01': 'payday', 'B15-02': 'kidney', 'B27-03': 'letters', 'B23-04': 'factory', 'B09-01': 'eggs' };
const panelWants = (s, code) => {
  const own = JSON.parse(fs.readFileSync(path.join(I18N, `ui.${code}.json`), 'utf8')), name = NAMES[s.finding], money = (n) => `S$${n.toLocaleString('en-SG')}`;
  const say = (k, v = {}) => own[k].replace(/\{(\w+)\}/g, (_, x) => v[x]), count = (n) => say(`scene.${name}.n`, { n: n.toLocaleString('en-SG') });
  if (s.chart) {
    const { points, drop } = s.chart.scenarios[0], kept = name === 'payday' ? 2 : 1;
    return { name, two: drop.map((k) => [count(points[k][0]), money(points[k][kept])]), why: say(`scene.${name}.why`), note: say(`scene.${name}.note`), days: name === 'payday' ? points.filter((q) => q[0] <= 72).map((q) => [count(q[0]), money(q[2]), q[2], money(q[1]), q[0]]) : null, drop: drop[1], best: points[drop[0]][kept] };
  }
  const d = s.diagram, two = PAIRS[s.finding].map((k) => d.states[k]), said = (v) => v[code] ?? v.en;
  if (two[0].bad || !two[1].bad || two[0].jail >= two[1].jail) fail('scene', s.finding, 'the two sides are the wrong way round');
  if (d.stepper && Object.entries(d.states).some(([k, x]) => x.bad !== +k >= +PAIRS[s.finding][1])) fail('scene', s.finding, 'the line is not where the drawing puts it');
  const jail = (m) => (!m ? say('scene.nojail') : m % 12 || m === 12 ? say(m === 1 ? 'diagram.month' : 'diagram.months', { n: m }) : say(m === 12 ? 'diagram.year' : 'diagram.years', { n: m / 12 }));
  const label = (k) => (d.stepper ? count(+k) : said(d.choices[0].options.find((o) => o.value === k.split(',')[0]).label));
  return { name, two: PAIRS[s.finding].map((k, i) => [label(k), jail(two[i].jail)]), why: say(`scene.${name}.why`), note: say(`scene.${name}.note`, { real: money(two[0].fine), candy: money(two[1].fine) }) };
};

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
    const text = h.replace(/<script[\s\S]*?<\/script>/g, '').replace(/<template[\s\S]*?<\/template>/g, '');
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
// Charts with awkward shapes, each on a page of its own in the "plain" build.
const awkward = (() => {
  const en = (s) => ({ en: s }), xs = Array.from({ length: 21 }, (_, i) => i * 50);
  const make = (ys, more = {}, prefix = 'S$') => ({ title: en('Test'), plot: 1, readouts: [{ label: en('Input'), column: 0, prefix }, { label: en('Result'), column: 1, prefix, signed: true }], scenarios: [{ label: en('One'), points: xs.map((x, i) => [x, ys(i, x)]), ...more }] });
  const step = (at, by, slope = 10) => make((i) => i * slope + (i > at ? by : 0), { drop: [at, at + 1], marks: [{ point: at, label: en('Limit') }] });
  const long = make((i) => i, { marks: [{ point: 9, label: en('First long name') }, { point: 10, label: en('Second long name') }, { point: 11, label: en('Third long name') }] });
  const big = make((i) => i * 1e6 - (i > 10 ? 7654321.5 : 0), { drop: [10, 11], marks: [{ point: 10, label: { en: 'Limit', ta: FILL.ta.slice(0, 14) } }] });
  big.scenarios[0].points = big.scenarios[0].points.map(([x, y]) => [x * 1e5, y]);
  return { 'small-drop': step(10, -1), 'left-edge': step(0, -150), 'right-edge': step(19, -150), upward: step(10, 150), 'upward-left': step(0, 150), 'upward-right': step(19, 150), falling: step(10, -150, -10), 'all-negative': make((i) => -500 - i, { drop: [4, 5] }), flat: make(() => 0), 'three-names': long, 'big-numbers': big, decimals: make((i) => i / 100, { drop: [10, 11] }, '') };
})();
const chartPages = Object.entries(awkward).map(([name, chart]) => {
  const words = { t: (k) => esc(enUi[k]), raw: (k, v = {}) => enUi[k].replace(/\{(\w+)\}/g, (_, x) => v[x]), la: () => '', esc, pick: (v) => ({ text: (name === 'big-numbers' && v?.ta) || (v?.en ?? v ?? ''), attr: '' }) };
  const home = fs.readFileSync(path.join(plain, 'index.html'), 'utf8'), dir = path.join(plain, 'test-chart', name);
  fs.mkdirSync(dir, { recursive: true });
  fs.writeFileSync(path.join(dir, 'index.html'), home.replace(/<main[\s\S]*<\/main>/, () => `<main id="main"><div class="wrap"><h1>${name}</h1>${chartCard(chart, words)}</div></main>`));
  return `/test-chart/${name}/`;
});

// A page we only saw in a search result must not be linked, and every newer Act must be named with its status.
{
  const starts = JSON.parse(fs.readFileSync(path.join(SITE, real ? '../data/commencement.json' : 'sample/commencement.json'), 'utf8'));
  const SAY = { 'in force': /In force since \d/, 'partly in force': /Partly in force/, 'not in force': /Not started/, unknown: /No start notice found/ };
  // Findings scored below 3, or dropped, have no page. They must still be on record in findings/.
  const kept = path.join(SITE, '../findings'), record = !real ? [] : fs.readdirSync(kept).filter((f) => f.endsWith('.verified.json')).flatMap((f) => JSON.parse(fs.readFileSync(path.join(kept, f), 'utf8')));
  const unpublished = new Set(record.filter((f) => f.verdict === 'killed' || (f.wow || 0) < 3).map((f) => f.id));
  for (const [act, x] of Object.entries(starts)) for (const id of x.findings) {
    const p = `/findings/${id.toLowerCase()}/`, file = path.join(main, p, 'index.html');
    if (!fs.existsSync(file)) { if (!unpublished.has(id)) fail('start date', p, 'names a finding that does not exist'); continue; }
    const h = fs.readFileSync(file, 'utf8');
    if (!SAY[x.status].test(h)) fail('start date', p, `does not show "${x.status}"`);
    if (x.source_kind === 'official' ? !h.includes(`href="${esc(x.source)}"`) : x.source && h.includes(`href="${esc(x.source)}"`)) fail('start date', p, x.source_kind === 'official' ? `no source link for ${act}` : `links ${x.source}, which nobody opened`);
    if (x.source && x.source_kind !== 'official' && !h.includes('We saw this in a search result but did not open the official page.')) fail('start date', p, 'does not say the source was not opened');
  }
}
// The numbers on the home page, counted again from the data and the Lean files. Faults and other missing targets never share a total.
{
  const at = path.join(SITE, real ? '..' : 'sample'), rows = JSON.parse(fs.readFileSync(path.join(at, real ? 'data/acts.json' : 'acts.json'), 'utf8'));
  const cases = fs.readdirSync(path.join(at, 'cases')).filter((f) => f.endsWith('.lean'));
  const proved = cases.flatMap((f) => fs.readFileSync(path.join(at, 'cases', f), 'utf8').match(/^#print axioms /gm) ?? []).length;
  const sum = (k) => rows.reduce((n, a) => n + (Array.isArray(a[k]) ? a[k].length : a[k]), 0), n = (x) => x.toLocaleString('en-SG');
  const h = fs.readFileSync(path.join(main, 'index.html'), 'utf8'), refs = h.slice(h.indexOf('id="references"'), h.indexOf('id="coverage"'));
  const theorems = +(/<strong>([\d,]+)<\/strong> <span>Lean theorems/.exec(h)?.[1] ?? '0').replace(/,/g, '');
  if (Math.abs(theorems - proved) > proved * 0.05 || !theorems) fail('totals', '/', `${theorems} theorems shown, ${proved} have a #print axioms line`);
  if (!refs.includes(`${n(sum('broken'))} of ${n(sum('refs'))} references are broken, in ${n(rows.filter((a) => a.broken.length).length)} Acts`)) fail('totals', '/', 'wrong count of faults');
  for (const k of ['explained', 'outside', 'unclear']) if (!refs.includes(n(sum(k)))) fail('totals', '/', `no count of ${k}`);
  // The home page lists the faults and nothing else. The explained ones are on a page of their own, and the two are never added.
  const all = fs.readFileSync(path.join(main, 'references/index.html'), 'utf8'), rest = all.slice(all.indexOf('id="rest"')), items = (x) => (x.match(/<li data-kind=/g) ?? []).length;
  if (items(refs) !== sum('broken') || refs.includes('class="tag">')) fail('totals', '/', 'the list of faults is not the faults');
  if (items(rest) !== sum('explained') || rest.includes('class="tag red"')) fail('totals', '/references/', 'the list of explained references is wrong');
  if (refs.includes(`>${n(sum('broken') + sum('explained'))}<`)) fail('totals', '/', 'faults and explained targets are added together');
  // Every Lean file that a page links to must exist under that name.
  for (const p of fs.readdirSync(path.join(main, 'findings'))) for (const m of fs.readFileSync(path.join(main, 'findings', p, 'index.html'), 'utf8').matchAll(/blob\/main\/cases\/(\w+\.lean)/g)) if (real && !cases.includes(m[1])) fail('broken link', `/findings/${p}/`, `cases/${m[1]} is not in the repository`);
  // The look lives in one file.
  for (const f of ['style.css', 'app.js', 'stage.css', 'stage.js']) if (/#[0-9a-f]{3,8}\b(?!")|border-radius:[^;}]*\dpx/i.test(fs.readFileSync(path.join(SITE, 'static', f), 'utf8').replace(/\/\*[\s\S]*?\*\//g, '').replace(/#[a-z][\w-]*/gi, ''))) fail('theme', f, 'has a colour or radius of its own');
}
const mainPages = checkHtml(main), stressPages = checkHtml(stress);
for (const root of [empty]) checkHtml(root);

// ---- browser ------------------------------------------------------------------------------------
const LAYOUT = `(() => {
  const out = [], w = document.documentElement.clientWidth;
  if (document.documentElement.scrollWidth > w) out.push('page scrolls sideways');
  const name = (e) => e.tagName.toLowerCase() + (e.className && typeof e.className === 'string' ? '.' + e.className.split(' ')[0] : '');
  for (const e of document.querySelectorAll('body *')) {
    if (e.closest('pre, .scroll, .vh, .skip, .off, details:not([open]) > :not(summary), .jump, .sections, .stroke, .world, .bill') || !e.getClientRects().length) continue;
    const r = e.getBoundingClientRect();
    if (r.width && (r.right > w + 1 || r.left < -1)) out.push(name(e) + ' leaves the screen');
    if (!e.closest('svg') && getComputedStyle(e).display !== 'inline' && e.scrollWidth > e.clientWidth + 2 && e.clientWidth && !e.querySelector('.stage') && !e.matches('.stage, .scene') && !['INPUT', 'SELECT'].includes(e.tagName)) out.push(name(e) + ' text overflows its box');
  }
  return [...new Set(out)];
})()`;
// Chart text must not touch other chart text, the data, or the slider's dot, in any scenario at any slider position.
const CHART = `(() => {
  const out = new Set();
  const hit = (a, b, gap = 0) => a.left < b.right + gap && b.left < a.right + gap && a.top < b.bottom + gap && b.top < a.bottom + gap;
  for (const card of document.querySelectorAll('.chart')) {
  const slider = card.querySelector('input'), tabs = [...card.querySelectorAll('[data-scenario]')], frame = card.getBoundingClientRect();
  const move = (v) => { slider.value = v; slider.dispatchEvent(new Event('input')); };
  for (const tab of tabs.length ? tabs : [null]) {
    tab?.click();
    const keep = slider.value, texts = [...card.querySelectorAll('.plot text, .scale text')].filter((t) => !t.closest('.off')).map((t) => ({ t: t.textContent, r: t.getBoundingClientRect() }));
    texts.forEach((a, i) => { if (a.r.left < frame.left || a.r.right > frame.right) out.add('chart text leaves the card: ' + a.t); texts.slice(i + 1).forEach((b) => { if (hit(a.r, b.r, 1)) out.add('chart text overlaps: ' + a.t + ' / ' + b.t); }); });
    const near = (r, what) => { for (const x of texts) if (hit(x.r, r)) out.add('chart text touches ' + what + ': ' + x.t); };
    for (const l of card.querySelectorAll('g:not(.off) .line')) {
      const m = l.getScreenCTM(), n = l.getTotalLength();
      for (let i = 0; i <= 400; i++) { const p = l.getPointAtLength((n * i) / 400).matrixTransform(m); near({ left: p.x - 1.5, right: p.x + 1.5, top: p.y - 1.5, bottom: p.y + 1.5 }, 'the line'); }
    }
    for (const e of card.querySelectorAll('g:not(.off) :is(.drop, .end, .guide)')) near(e.getBoundingClientRect(), 'a point, drop or guide');
    for (let v = 0; v <= +slider.max; v++) { move(v); near(card.querySelector('.dot').getBoundingClientRect(), 'the dot'); near(card.querySelector('.cursor').getBoundingClientRect(), 'the cursor'); }
    move(keep);
  }
  }
  return [...out];
})()`;
// The hero must be equally tall on every slide, with its controls in the same place.
const HEIGHT = `(() => {
  const hero = document.querySelector('#hero'); if (!hero) return [];
  const seen = new Set();
  for (const d of hero.querySelectorAll('.jump button')) { d.click(); const r = hero.getBoundingClientRect(), c = hero.querySelector('.six').getBoundingClientRect(); seen.add([r.height, c.top - r.top, c.height].map(Math.round).join()); }
  hero.querySelector('.jump button').click();
  return seen.size > 1 ? ['the hero changes height between slides: ' + [...seen].join(' / ')] : [];
})()`;
// Every page is signed, and every finding on the home page names an Act and a place in it.
const SOURCES = `(() => {
  const bad = [], by = document.querySelector('footer p:last-child a'), look = by && getComputedStyle(by);
  if (by) { const r = document.createRange(); r.selectNodeContents(by.closest('p')); const b = r.getBoundingClientRect(), page = document.body.getBoundingClientRect(), off = (b.left + b.right - page.left - page.right) / 2; if (Math.abs(off) > 2) bad.push('the signature is ' + Math.round(off) + ' px off centre'); }
  if (by?.href !== 'https://pinchen.me/' || by.textContent !== 'Pin Chen' || !look.textDecorationLine.includes('underline') || look.color !== getComputedStyle(document.body).color || by.closest('p').textContent.includes('©')) bad.push('the signature is missing or not a plain underlined link');
  if (!document.querySelector('.home')) return bad;
  const named = /\\b(Act|Code|Charter|Constitution|Ordinance)\\b.*(\\d|Schedule)/;
  for (const x of document.querySelectorAll('#rows > li, .slide')) { const s = x.querySelector('.from'); if (!named.test(s?.textContent ?? '')) bad.push('no Act and section: ' + x.textContent.trim().slice(0, 60)); else if (s.scrollWidth > s.clientWidth + 1 && s.clientWidth) bad.push('a source is cut short: ' + s.textContent); }
  for (const a of document.querySelectorAll('.slide .from a')) if (!a.href.endsWith('#words')) bad.push('a source does not lead to the words');
  return bad;
})()`;
// The outline of the chosen item, and the focus ring, keep clear of the words and the symbol inside it. No plain dot or box stands in for a symbol.
const ROOM = `(() => {
  const bad = [], all = [...document.querySelectorAll('.jump button')], real = !!document.querySelector('.stage');
  for (const b of all) {
    b.click(); b.scrollIntoView({ block: 'nearest', inline: 'nearest' });
    const o = b.getBoundingClientRect(), row = b.parentNode.getBoundingClientRect(), clear = (r, what) => { const room = Math.min(r.left - o.left, o.right - r.right, r.top - o.top, o.bottom - r.bottom); if (room < 7) bad.push('the outline is ' + Math.round(room) + ' px from ' + what); };
    const walk = document.createTreeWalker(b.querySelector('.words'), NodeFilter.SHOW_TEXT); for (let n; (n = walk.nextNode());) { const range = document.createRange(); range.selectNodeContents(n); for (const r of range.getClientRects()) if (r.width) clear(r, n.textContent); }
    if (real) { const m = b.querySelector('.mini'), r = m.getBoundingClientRect(); clear(r, 'the symbol'); if (r.height < 44 || r.height > 56 || m.querySelectorAll('path').length < 6) bad.push('a symbol is missing, plain or the wrong size'); }
    if (o.left < row.left - 1 || o.right > row.right + 1) bad.push('the chosen item is cut off: ' + b.textContent);
    if (getComputedStyle(b).borderTopColor === 'rgba(0, 0, 0, 0)') bad.push('the chosen item has no outline');
  }
  all[0]?.click(); return bad;
})()`;
const CONTRAST = "axe.run('.slides', {runOnly:{type:'rule',values:['color-contrast']}}).then((r) => r.violations.flatMap((v) => v.nodes.map((n) => n.target.join(' '))))";
const slidesCheck = async (t, page, note) => {
  for (const x of await t.run(HEIGHT)) fail(`hero height${note}`, page, x);
  const n = await t.run("document.querySelectorAll('.jump button').length");
  for (let i = 1; i < n; i++) { await t.run(`document.querySelectorAll('.jump button')[${i}].click(); new Promise((r) => setTimeout(r, 450))`); for (const x of await t.run(CONTRAST)) fail(`contrast on slide ${i + 1}${note}`, page, x); }
  if (n) await t.run("document.querySelector('.jump button').click(); new Promise((r) => setTimeout(r, 450))");
};
const axeRun = () => `axe.run(document, {runOnly:['wcag2a','wcag2aa','wcag21a','wcag21aa','wcag22aa','best-practice']}).then((r) => r.violations.map((v) => v.id + ' at ' + v.nodes.slice(0, 2).map((n) => n.target.join(' ')).join(' | ')))`;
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
  for (const x of await t.run(SOURCES)) fail('source or signature', page, x);
  for (const x of await t.run(ROOM)) fail('tiles at 360', page, x);
  // The bars that replace a diagram without JavaScript, shown for a moment.
  for (const x of await t.run(`(() => { const all = document.querySelectorAll('.nojs'); if (!all.length) return []; const set = (n, v) => { for (const e of all) { e.classList.toggle('nojs', !v); e.previousElementSibling.hidden = v; } }; set(0, true); const out = ${LAYOUT}; set(0, false); return out; })()`)) fail('overflow at 360 without JavaScript', page, x);
  for (const x of await t.run(CHART)) fail('chart at 360', page, x);
  await t.run(AXE);
  for (const x of await t.run(axeRun())) fail('accessibility', page, x);
  await slidesCheck(t, page, ' at 360');
  await t.size(1280, 900);
  for (const x of await t.run(CHART)) fail('chart at 1280', page, x);
  for (const x of await t.run(LAYOUT)) fail('overflow at 1280', page, x);
  for (const x of await t.run(ROOM)) fail('tiles at 1280', page, x);
  await slidesCheck(t, page, ' at 1280');
  for (const x of t.errors) fail('console', page, x);
  for (const x of t.requests) if (!x.startsWith(origin) && !x.startsWith('data:')) fail('third party', page, x);
}

// Uses the home page as a reader would. Each step returns true when it worked.
const JOURNEY = {
  'chart: slider changes the readouts': `(() => { if (document.querySelector('.on .stage')) return true; const s = document.querySelector('.on .slider input'), d = () => document.querySelector('.on .readouts').textContent, a = d(); s.value = 2; s.dispatchEvent(new Event('input')); return d() !== a && s.getAttribute('aria-valuetext').length > 5; })()`,
  'findings: 12 rows, then all of them': `(() => { const n = () => [...document.querySelectorAll('#rows > li')].filter((r) => !r.hidden).length, a = n(); document.querySelector('.list [data-more]').click(); return a === 12 && n() === document.querySelectorAll('#rows > li').length; })()`,
  'findings: kind filter': `(() => { const b = document.querySelector('button[data-kind=gap]'); document.querySelector('[data-more]').click(); b.click(); const n = [...document.querySelectorAll('#rows > li')].filter((r) => !r.hidden); return n.length === Math.min(12, +b.querySelector('span:last-child').textContent) && n.every((r) => r.dataset.kind === 'gap'); })()`,
  'findings: search with no result says so': `(() => { const i = document.querySelector('#find'); i.value = 'zzzz'; i.dispatchEvent(new Event('input')); const ok = !document.querySelector('[data-none]').hidden; i.value = ''; i.dispatchEvent(new Event('input')); document.querySelector('button[data-kind=""]').click(); return ok && document.querySelector('[data-none]').hidden; })()`,
  'references: faults first, and another group is fetched': `new Promise((r) => { const list = document.querySelector('#references .list'), shown = () => [...list.querySelectorAll('li')].filter((x) => !x.hidden), b = list.querySelectorAll('.chips button')[1], first = shown().every((x) => x.dataset.kind === 'fault' && x.querySelector('.tag.red')); b.click(); setTimeout(() => { const now = shown(); r(first && now.length === Math.min(12, +b.querySelector('span:last-child').textContent.replace(/\\D/g, '')) && now.every((x) => x.dataset.kind === b.dataset.kind && !x.querySelector('.tag.red'))); }, 700); })`,
  'sections: the row of names stays at the top and marks the section': `new Promise((r) => { document.querySelector('#coverage').scrollIntoView(); setTimeout(() => { const s = document.querySelector('.top .sections'), a = s.querySelector('[aria-current]'); r(Math.abs(document.querySelector('.top').getBoundingClientRect().top) < 1 && a?.hash === '#coverage'); }, 300); })`,
  'acts: 12 rows on a page, and paging moves on': `(() => { const f = () => document.querySelector('#table tbody a').textContent, a = f(), n = document.querySelectorAll('#table tbody tr').length; document.querySelector('#next').click(); const b = f(); document.querySelector('#prev').click(); return n === 12 && a !== b && f() === a; })()`,
  'acts: sorting by findings puts the most first': `(() => { document.querySelector('[data-col=findings]').click(); const v = [...document.querySelectorAll('#table tbody tr')].map((r) => +r.cells[3].textContent); return v[0] > 0 && v.every((x, i) => !i || x <= v[i - 1]); })()`,
  'acts: search and topic filter': `(() => { const i = document.querySelector('#look'); i.value = 'umbrella tax'; i.dispatchEvent(new Event('input')); const n = document.querySelectorAll('#table tbody tr').length; i.value = ''; i.dispatchEvent(new Event('input')); document.querySelector('[data-topic=tax]').click(); return n === 2 && [...document.querySelectorAll('#table tbody tr')].every((r) => r.dataset.t.includes('tax')); })()`,
};

// The rotating hero. `at` gives the current slide; the wait between slides is shortened by quick().
const TOUR = `(async () => {
  const bad = [], hero = document.querySelector('#hero'), $ = (q) => hero.querySelector(q), dots = [...hero.querySelectorAll('.jump button')];
  const at = () => [...hero.querySelectorAll('.slide')].findIndex((s) => s.classList.contains('on')), wait = (ms) => new Promise((r) => setTimeout(r, ms));
  const check = (ok, what) => { if (!ok) bad.push(what); };
  const box = $('.slides'), enter = () => box.dispatchEvent(new PointerEvent('pointerenter', { pointerType: 'mouse' })), leave = () => box.dispatchEvent(new PointerEvent('pointerleave', { pointerType: 'mouse' }));
  const status = () => document.querySelector('#hero-status').textContent; check(!$('#hero-play'), 'there is a pause button');
  const moves = async () => { const a = at(); await wait(330); return at() !== a; };
  const restart = async () => { hero.dataset.hold = '1'; dots[at()].click(); leave(); await wait(60); hero.dataset.hold = '900'; };
  await wait(8500); check(at() === 0, 'moved on too early');
  await wait(2200); check(at() === 1, 'did not move on after 10 seconds');
  check(status() === '', 'an automatic change was announced');
  check(dots.filter((d) => d.getAttribute('aria-current')).length === 1 && dots[1].getAttribute('aria-current') === 'true', 'the current tile is not marked');
  check(+hero.dataset.hold >= 2 * hero.dataset.every, 'a chosen result does not stay longer');
  hero.dataset.every = '200'; await restart(); check(await moves(), 'does not go on by itself');
  enter(); check(!(await moves()), 'does not pause on hover'); leave(); check(await moves(), 'does not go on after hover');
  Object.defineProperty(document, 'hidden', { value: true, configurable: true }); document.dispatchEvent(new Event('visibilitychange'));
  check(!(await moves()), 'does not pause in a hidden tab');
  delete document.hidden; document.dispatchEvent(new Event('visibilitychange')); check(await moves(), 'does not go on in a visible tab');
  const uses = {
    'a name': () => dots[2].click(),
    'the slider': () => { const s = $('.slider input'); s.value = 3; s.dispatchEvent(new Event('input', { bubbles: true })); },
  };
  for (const [name, use] of Object.entries(uses)) { await restart(); use(); leave(); check(!(await moves()), 'does not stay longer after ' + name); await wait(700); check(await moves(), 'does not go on again after ' + name); }
  hero.dataset.hold = '30000';
  dots[3].click(); check(at() === 3 && status() === dots[3].textContent, 'a name does not open and announce its slide');
  const swipe = (dx, dy, target = $('.on .headline')) => { const T = (x, y) => new Touch({ identifier: 1, target, clientX: x, clientY: y }); target.dispatchEvent(new TouchEvent('touchstart', { bubbles: true, touches: [T(200, 200)], changedTouches: [T(200, 200)] })); target.dispatchEvent(new TouchEvent('touchend', { bubbles: true, changedTouches: [T(200 + dx, 200 + dy)] })); };
  swipe(-90, 5); check(at() === 0, 'a swipe left does not open the next slide');
  swipe(90, 5); check(at() === 3, 'a swipe right does not open the previous slide');
  swipe(-60, 200); check(at() === 3, 'scrolling down changes the slide');
  for (const b of hero.querySelectorAll('.jump button')) { const r = b.getBoundingClientRect(); check(r.width >= 30 && r.height >= 44, 'a control is too small to tap'); check(b.textContent.trim() || b.closest('[aria-hidden]'), 'a control has no name'); }
  return bad;
})()`;
// Moves every control of one card through every setting, as a reader would, and compares what the page shows with Lean.
const DRIVE = (want, sel) => `(async () => {
  const want = ${JSON.stringify(want)}, bad = new Set(), root = document.querySelector(${JSON.stringify(sel)}), card = root?.querySelector('.chart, .diagram');
  if (!card) return ['the card is missing'];
  const check = (ok, what) => { if (!ok) bad.add(what); }, same = (a, b) => JSON.stringify(a) === JSON.stringify(b);
  const box = document.querySelector('.slides') ?? card, tall = box.getBoundingClientRect().height;
  const still = () => check(Math.abs(box.getBoundingClientRect().height - tall) < 1, 'the height changes while a control is used');
  // The point a finger would touch must belong to the control.
  const press = (el) => { el.scrollIntoView({ block: 'center' }); const r = el.getBoundingClientRect(), hit = document.elementFromPoint(r.left + r.width / 2, r.top + r.height / 2); check(el === hit || el.contains(hit) || hit?.closest('label') === el || !!hit?.closest('.moves'), 'something covers a control'); check(r.height >= 36 && r.width >= 36, 'a control is too small'); el.click(); };
  if (want.chart) {
    const s = card.querySelector('.slider input'), tabs = card.querySelectorAll('[data-scenario]');
    want.chart.forEach((points, k) => {
      if (tabs.length) press(tabs[k]);
      // The amount above the drop must be named by its own point, never by the one before it.
      const key = [...card.querySelectorAll('.plot g:not(.off) .key')].map((x) => x.textContent).find((x) => /[−+]/.test(x)) ?? '', name = key.split(/[−+]/)[0];
      if (want.own[k] && /\\d/.test(name)) check(name.includes(want.own[k]), 'the drop is labelled ' + key + ' but happens at ' + want.own[k]);
      check(+s.max === points.length - 1, 'the slider has the wrong length');
      points.forEach((cells, v) => {
        s.value = v; s.dispatchEvent(new Event('input', { bubbles: true }));
        check(same([...card.querySelectorAll('.readouts dd')].map((d) => d.textContent), cells), 'tab ' + k + ', position ' + v + ' does not show ' + cells.join(' | '));
        check(cells.every((c) => s.getAttribute('aria-valuetext').includes(c)), 'the slider does not announce ' + cells.join(' | '));
        if (want.strip) check(card.querySelectorAll('.strip .lost').length === want.strip[k][v] && card.querySelector('.strip strong').textContent === String(want.strip[k][v]), 'the strip is wrong at ' + cells[0]);
      });
      still();
    });
    return [...bad];
  }
  const status = card.querySelector('[role=status]'), shown = (n) => [...card.querySelectorAll('[data-stack=' + n + '] > *')].filter((x) => getComputedStyle(x).visibility === 'visible').map((x) => x.textContent).join();
  check(status.textContent === '', 'something is announced before the reader does anything');
  const compare = (key) => {
    const w = want.states[key], got = { verdict: shown('verdict'), jail: shown('jail') };
    if (card.querySelector('[data-stack=fine]')) got.fine = shown('fine');
    if (!w) return bad.add('no outcome for ' + key);
    check(card.classList.contains('bad') === w.bad, key + ': wrong side of the line');
    check(Math.abs(parseFloat(card.querySelector('.term .fill').getAttribute('width')) - w.share * 100) < .01, key + ': wrong bar');
    for (const n in got) check(got[n] === w[n], key + ': shows ' + got[n] + ' for ' + w[n]);
    check(Object.values(got).every((x) => x && status.textContent.includes(x)), key + ': is not announced');
    still();
  };
  const radios = [...card.querySelectorAll('input')];
  if (radios.length) {
    const sets = [...card.querySelectorAll('fieldset')].map((f) => [...f.querySelectorAll('input')]), seen = new Set();
    // Every combination, ending with every first option so that the last choice is always a real change.
    const walk = (i) => { if (i === sets.length) { const key = radios.filter((r) => r.checked).map((r) => r.value).join(); if (status.textContent) { seen.add(key); compare(key); } return; } for (const r of [...sets[i]].reverse()) { press(r.closest('label')); walk(i + 1); } };
    walk(0); walk(0);
    check(seen.size === Object.keys(want.states).length, 'only ' + seen.size + ' settings can be reached');
    const m = card.querySelector('.moves');
    if (m) for (const r of radios) { r.click(); await new Promise((d) => setTimeout(d, 350)); const a = m.getBoundingClientRect(), b = r.closest('label').getBoundingClientRect(); check(Math.abs(a.left + a.width / 2 - b.left - b.width / 2) < 3, 'the kidney is not on ' + r.value); }
  } else {
    const [less, more] = card.querySelectorAll('[data-by]'), keys = Object.keys(want.states).map(Number).sort((a, b) => a - b), n = () => +card.querySelector('[data-count]').textContent;
    for (let i = 0; i < 100 && n() > keys[0]; i++) press(less);
    press(less); check(n() === keys[0] && less.getAttribute('aria-disabled') === 'true', 'goes below its lowest number');
    for (const k of keys) { if (k > keys[0]) { press(more); compare(String(k)); } check(n() === k && card.querySelectorAll('.it.in').length === k, 'shows the wrong number of items at ' + k); }
    press(more); check(n() === keys.at(-1) && more.getAttribute('aria-disabled') === 'true', 'goes above its highest number');
    press(less); press(less); compare(String(keys.at(-1) - 2));
  }
  return [...bad];
})()`;
// The panel under a drawing: everything is there without a click, and the day slider agrees with Lean on every day.
const STAGE = (want) => `(async () => {
  const want = ${JSON.stringify(want)}, bad = new Set(), card = document.querySelector('.slide.on .stage'), check = (ok, what) => { if (!ok) bad.add(what); };
  const $ = (q) => card.querySelector(q), $$ = (q) => [...card.querySelectorAll(q)], text = (x) => x.textContent.replace(/\\u2060/g, '').replace(/\\s+/g, ' ').trim();
  for (const a of card.getAnimations({ subtree: true })) a.finish(); // Measured at rest.
  check(card.dataset.scene === want.name, 'the wrong drawing');
  const two = () => $$('.side').map((x) => [text(x.querySelector('.name')), text(x.querySelector('strong'))]);
  check(JSON.stringify(two()) === JSON.stringify(want.two), 'shows ' + JSON.stringify(two()) + ' for ' + JSON.stringify(want.two));
  check(text($('.why > p')) === want.why, 'the sentence is wrong'); check(text($('.note')) === want.note, 'the condition reads: ' + text($('.note')));
  const count = { payday: [7, 7], kidney: [1, 10], letters: [3, 4], eggs: [30, 31] }[want.name], drawn = { payday: '.heap rect', kidney: 'path:not(.ground)', letters: 'g', eggs: 'ellipse' }[want.name];
  if (count) check($$('.side').map((x) => x.querySelectorAll('svg ' + drawn).length).join() === count.join(), 'the small pictures show the wrong number');
  check(!$('.quiz, fieldset, [data-guess]'), 'asks a question');
  check(!/\\d/.test($('.world')?.textContent ?? ''), 'a number is written in the drawing');
  const red = getComputedStyle($$('.side strong')[1]).color; check(red !== getComputedStyle($$('.side strong')[0]).color, 'the surprising number is not marked');
  const scene = $('.scene').getBoundingClientRect(), box = card.getBoundingClientRect();
  if (innerWidth >= 1200 && document.documentElement.lang === 'en-SG') check(box.height <= 560, 'is ' + Math.round(box.height) + ' px tall');
  const fits = (key) => {
    for (const x of $$('.board p, .board .name, .board strong, .label')) { const r = x.getBoundingClientRect(); check(r.left >= box.left && r.right <= box.right + 1, key + ' runs out of the frame: ' + text(x).slice(0, 40)); }
    const s = $$('.side').map((x) => x.getBoundingClientRect()), w = [...$$('.side strong'), ...$$('.side .name')].map((x) => x.getBoundingClientRect());
    check(w[0].right <= s[1].left + 1 && w[2].right <= s[1].left + 1, key + ': the two sides touch');
    const y = $('.why').getBoundingClientRect(); check(y.top >= s[1].bottom - 1 || Math.max(w[1].right, w[3].right) <= y.left + 1, key + ': the numbers touch the sentence');
  };
  fits('at first');
  // The bite sticks out of a banknote on purpose, so only the day written on it is measured.
  check($$('.bill').every((x) => { const r = document.createRange(); r.selectNodeContents(x); const a = r.getBoundingClientRect(), b = x.getBoundingClientRect(); return a.left >= b.left && a.right <= b.right && a.top >= b.top && a.bottom <= b.bottom; }), 'a day does not fit on its banknote');
  if (innerWidth >= 1200) {
    scrollTo(0, 0); await new Promise((r) => requestAnimationFrame(r));
    const at = (q) => document.querySelector(q).getBoundingClientRect(), row = [...document.querySelectorAll('.jump button')].map((x) => Math.round(x.getBoundingClientRect().top));
    check(document.querySelectorAll('.jump').length === 1 && !document.querySelector('.dots') && new Set(row).size === 1, 'the names are not one row');
    for (const q of ['h1', '.how', '.totals', '.on .headline', '.on .scene']) check(at(q).top >= at('.top').bottom - 1 && at(q).bottom <= 900, q + ' is not on the first screen: ends at ' + Math.round(at(q).bottom));
    const all = [...document.querySelectorAll('.stage')].map((x) => x.getBoundingClientRect().height); check(Math.max(...all) - Math.min(...all) <= 48, 'the scenes differ in height: ' + all.map(Math.round)); check(at('.jump').top - Math.max(...[...document.querySelectorAll('.stage')].map((x) => x.getBoundingClientRect().bottom)) <= 90, 'a gap above the names');
  }
  for (const x of $$('.label')) { const scene = $('.scene').getBoundingClientRect(), r = x.getBoundingClientRect(), u = scene.height / 600, i = x.matches('.l1') ? 608 : 352, mid = scene.left + scene.width / 2 + (i - 480) * u; check(r.left >= mid - 112 * u && r.right <= mid + 112 * u && r.top >= scene.top + 416 * u && r.bottom <= scene.top + 488 * u, 'a tag is too small for "' + text(x) + '"'); }
  if (want.days) {
    const slider = $('input'), [less, more] = $$('[data-by]'), live = () => two()[1], tall = box.height, cut = () => parseFloat($$('.heap')[1].style.clipPath.slice(6));
    check([...$$('button'), slider].every((x) => { const r = x.getBoundingClientRect(); return r.width >= 40 && r.height >= 40; }), 'a control is too small');
    const at = (v, how) => {
      const [day, kept, amount, tax, n] = want.days[v]; check(live()[0] === day && live()[1] === kept, how + ' day ' + day + ' shows ' + live());
      check(two()[0].join() === want.two[0].join(), 'the 60th day changes'); check(Math.abs(cut() - (100 - amount / 700)) < .02, day + ': the pile is ' + cut());
      check((getComputedStyle($$('.side strong')[1]).color === red) === (v >= want.drop && amount < want.best), day + ': the colour is wrong'); check(text({ textContent: slider.getAttribute('aria-valuetext') }).includes(kept), day + ' is not announced');
      const all = $$('.bill'), taxed = card.classList.contains('taxed');
      check(all.length === 72 && all.every((x, i) => text(x) === String(i + 1) && x.classList.contains('in') === i < n), day + ': the calendar shows the wrong days');
      check(taxed === (n > 60) && taxed === (tax !== want.days[0][3]), day + ': the notes are bitten on the wrong days');
      check(text($('.cal-days')) === day && text($('.cal-tax strong')) === tax, day + ': the top of the calendar shows ' + text($('.cal-top')));
      check($('.cal').getBoundingClientRect().bottom <= $('.turns').getBoundingClientRect().top + 1 && $('.cal-top').scrollWidth <= $('.cal-top').clientWidth, day + ': the calendar does not fit');
      check(Math.abs(card.getBoundingClientRect().height - tall) < 1, 'the height changes'); 
    };

    for (const v of want.days.keys()) { slider.value = v; slider.dispatchEvent(new Event('input', { bubbles: true })); await new Promise((r) => setTimeout(r, 210)); at(v, 'slider'); }
    fits('on the last day'); more.click(); at(want.days.length - 1, 'past the end'); check(more.getAttribute('aria-disabled') === 'true', 'the end is not marked');
    less.click(); await new Promise((r) => setTimeout(r, 210)); at(want.days.length - 2, 'button'); check($('[role=status]').textContent.includes(want.days.at(-2)[1]), 'the button is not announced');
  }
  return [...bad];
})()`;
const drive = async (t, origin) => {
  const key = async (k, code) => { for (const type of ['keyDown', 'keyUp']) await t.send('Input.dispatchKeyEvent', { type, key: k, code: k === ' ' ? 'Space' : k, windowsVirtualKeyCode: code, ...(k === ' ' && type === 'keyDown' ? { text: ' ' } : {}) }); };
  for (const [size, scheme] of [[360, 'light'], [1280, 'light']]) for (const lang of ['', 'ta/']) {
    await t.scheme(scheme, 'no-preference'); await t.size(size, 900);
    for (const [i, want] of expected[lang].entries()) {
      if (!want.chart && !want.states) continue;
      const page = `/${lang} slide ${i + 1} (${want.finding}) at ${size}`;
      await t.go(`${origin}/${lang}`);
      await t.run(`document.querySelectorAll('.jump button')[${i}].click(); new Promise((r) => setTimeout(r, 450))`);
      if (!(await t.run("document.querySelector('#hero').classList.contains('playing')"))) fail('diagram', page, 'could not start the rotation');
      const scene = await t.run("!!document.querySelector('.slide.on .stage')"), still = scene && !want.chart?.[0].at(20)?.[0].match(/^60$/);
      if (real && !scene) fail('scene', page, 'has no drawing');
      // Keyboard first: one key from the starting position must cross the line.
      if (!still) {
      const now = "(document.querySelector('.on .board') ?? document.querySelector('.on .readouts')).innerText", before = await t.run(now);
      await t.send('Page.bringToFront');
      await t.run("(document.querySelector('.on .stage input') ?? document.querySelector('.on .slider input') ?? document.querySelector('.on .add') ?? document.querySelector('.on input')).focus()");
      await (await t.run("document.activeElement.tagName === 'BUTTON'") ? key(' ', 32) : key('ArrowRight', 39));
      if ((await t.run(now)) === before) fail('diagram', page, 'one key press changes nothing');
      }
      await t.go(`${origin}/${lang}`);
      await t.run(`document.querySelectorAll('.jump button')[${i}].click(); new Promise((r) => setTimeout(r, 450))`);
      for (const x of await t.run(scene ? STAGE(panelWants(heroData.slides[i], langOf(`/${lang}`).code)) : DRIVE(want, '.slide.on'))) fail(scene ? 'scene' : 'diagram', page, x);
      await t.run(AXE);
      for (const x of await t.run(CONTRAST)) fail('contrast after the flip', page, x);
      await t.go(`${origin}/${lang}findings/${want.finding.toLowerCase()}/`);
      for (const x of await t.run(DRIVE(want, '.detail'))) fail('diagram', `${page}, own page`, x);
    }
    for (const x of t.errors) fail('console', `/${lang} diagrams`, x);
  }
};
// "What is Lean?" in every language: three ways to close it, and the reader is back where they were. Then the language menu by keyboard.
const popup = async (t, origin) => {
  const click = async (x, y) => { for (const type of ['mousePressed', 'mouseReleased']) await t.send('Input.dispatchMouseEvent', { type, x, y, button: 'left', clickCount: 1 }); };
  const key = async (k, code, text) => { for (const type of ['keyDown', 'keyUp']) await t.send('Input.dispatchKeyEvent', { type, key: k, code: k, windowsVirtualKeyCode: code, ...(text && type === 'keyDown' ? { text } : {}) }); };
  const centre = (sel) => t.run(`(() => { const r = document.querySelector('${sel}').getBoundingClientRect(); return [r.left + r.width / 2, r.top + r.height / 2]; })()`);
  await t.scheme('light');
  for (const [w, h] of [[390, 844], [1440, 900]]) for (const { code } of LANGS) {
    const page = `/${code === 'en' ? '' : `${code}/`}`, at = `${page} at ${w}`, bad = (x) => fail('popup', at, x);
    await t.size(w, h); await t.go(origin + page); await t.send('Page.bringToFront');
    if (await t.run("document.querySelector('#lean').open")) bad('opens by itself');
    await t.run('scrollTo(0, 24)');
    for (const how of ['outside', 'x', 'Escape']) {
      await click(...(await centre('#what')));
      if (!(await t.run("document.querySelector('#lean').open"))) { bad('does not open'); continue; }
      const box = await t.run("(() => { const r = document.querySelector('#lean').getBoundingClientRect(), b = document.querySelector('#lean .body'); return [r.top, innerHeight - r.bottom, b.scrollHeight - b.clientHeight]; })()");
      if (box[0] < 20 || box[1] < 20) bad('leaves no strip of the page to tap');
      if (w > 1000 && box[2] > 1) bad('needs scrolling on a desktop screen');
      await t.send('Input.dispatchMouseEvent', { type: 'mouseWheel', x: 5, y: 5, deltaX: 0, deltaY: 300 });
      if (how === 'x') {
        await click(...(await centre('#lean h2'))); await t.run("document.querySelector('#lean .body').scrollTo(0, 9999)");
        if (!(await t.run("document.querySelector('#lean').open"))) bad('a click inside closes it');
        await click(...(await centre('#lean .x')));
      } else if (how === 'outside') await click(w / 2, 8); else await key('Escape', 27);
      const after = await t.run("[document.querySelector('#lean').open, document.activeElement.id, scrollY]");
      if (after[0]) { bad(`${how} does not close it`); await t.run("document.querySelector('#lean').close()"); }
      if (how !== 'Escape' && (await t.run("document.activeElement.matches(':focus-visible') && getComputedStyle(document.activeElement).outlineStyle !== 'none'"))) bad(`${how}: the focus ring is shown to a mouse user`);
      if (after[1] !== 'what') bad(`${how}: the focus is not back on the button`);
      if (after[2] !== 24) bad(`${how}: the page moved to ${after[2]}`);
    }
    await click(...(await centre('#what')));
    // One claim and its verdict. The proof stands beside it, word for word as in cases/Explainer.lean, and nothing leads away.
    const still = await t.run("(() => { const d = document.querySelector('#lean'), n = (q) => d.querySelectorAll(q).length; return [n('button'), n('.claim'), n('.verdict'), n('.body a'), d.querySelector('.lean')?.textContent].join('|'); })()");
    const checked = fs.readFileSync(path.join(SITE, '../cases/Explainer.lean'), 'utf8').match(/^theorem no_biggest_number[\s\S]*?(?=\n\n)/m)[0];
    if (still !== `1|1|1|0|${checked}`) bad(`the example shows ${still}`);
    if (w > 1000 && (await t.run("(() => { const b = document.querySelector('#lean .body'); return b.scrollHeight - b.clientHeight; })()")) > 1) bad('the proof needs scrolling on a desktop screen');
    await t.run(AXE); for (const x of await t.run(axeRun())) fail('accessibility', `${at}, popup open`, x);
    for (const x of await t.run(LAYOUT)) fail('overflow', `${at}, popup open`, x);
    await key('Escape', 27);
    // The menu: opens with the down arrow on the current language, moves, wraps, finds a letter, and Escape puts the focus back.
    const menu = await t.run(`(() => { const m = document.querySelector('.lang'), s = m.querySelector('summary'), a = [...m.querySelectorAll('a')], out = [], on = () => a.indexOf(document.activeElement), k = (key) => document.activeElement.dispatchEvent(new KeyboardEvent('keydown', { key, bubbles: true, cancelable: true })); s.focus(); k('ArrowDown'); out.push(m.open, a[on()]?.ariaCurrent === 'true'); k('Home'); out.push(on() === 0); k('ArrowUp'); out.push(on() === a.length - 1); k('ArrowDown'); out.push(on() === 0); k('End'); out.push(on() === a.length - 1); k('b'); out.push(a[on()].textContent.startsWith('B')); const r = m.querySelector('ul').getBoundingClientRect(); out.push(r.left >= 0 && r.right <= innerWidth); k('Escape'); out.push(!m.open && document.activeElement === s); return out; })()`);
    if (menu.includes(false)) fail('menu', at, `step ${menu.indexOf(false)} fails`);
  }
};
// A finding opens over the page, from its row, from the source line and from "See the law and the proof", and every way of closing leaves the page as it was.
const reading = async (t, origin) => {
  const mouse = async (x, y) => { for (const type of ['mousePressed', 'mouseReleased']) await t.send('Input.dispatchMouseEvent', { type, x, y, button: 'left', clickCount: 1 }); };
  const key = async (k, code, text) => { for (const type of ['keyDown', 'keyUp']) await t.send('Input.dispatchKeyEvent', { type, key: k, code: k, windowsVirtualKeyCode: code, ...(text && type === 'keyDown' ? { text } : {}) }); };
  const settle = "new Promise((r) => requestAnimationFrame(() => requestAnimationFrame(r)))";
  const wait = async (what) => { for (let i = 0; i < 60; i++) { if (await t.run(what)) return true; await t.run('new Promise((r) => setTimeout(r, 50))'); } return false; };
  const middle = (sel) => t.run(`(() => { const e = ${sel}; const r = e.getClientRects()[0]; return [r.left + Math.min(r.width / 2, 60), r.top + r.height / 2]; })()`);
  const open = "document.querySelector('#reader').open", loaded = "!!document.querySelector('#reader .detail')";
  const ring = "(() => { const s = getComputedStyle(document.activeElement); return s.outlineStyle !== 'none' && parseFloat(s.outlineWidth) > 0 && document.activeElement.matches(':focus-visible'); })()";
  const kept = "JSON.stringify([scrollY, location.pathname + location.hash, document.querySelector('#rows').closest('.list').querySelector('[aria-pressed=true]').dataset.kind, document.querySelector('#find').value, Math.round(document.querySelector('.brand').getBoundingClientRect().left), document.title])";
  await t.scheme('light');
  for (const [w, h] of [[1440, 900], [390, 844]]) for (const { code } of LANGS) {
    const page = `/${code === 'en' ? '' : `${code}/`}`, at = `${page} at ${w}`, bad = (x) => fail('reader', at, x);
    await t.size(w, h); await t.go(origin + page); await t.send('Page.bringToFront');
    // Under a filter and a search, from a row in the middle of the list.
    await t.run("(() => { const l = document.querySelector('#rows').closest('.list'), f = l.querySelector('#find'); l.querySelectorAll('.chips button')[1].click(); f.value = 'act'; f.dispatchEvent(new Event('input')); })()");
    const passed = await t.run("[...document.querySelectorAll('#rows > li:not([hidden]) > a')].map((a) => a.getAttribute('href'))");
    if (passed.length < 2) { bad('the filter leaves too little to test'); continue; }
    const n = Math.min(2, passed.length - 1), row = `document.querySelector('#rows a[href="${passed[n]}"]')`;
    await t.run(`${row}.scrollIntoView({ block: 'center', behavior: 'instant' }); ${settle}`);
    const before = await t.run(kept);
    for (const how of ['x', 'outside', 'Escape', 'Back']) {
      if (how === 'Escape') { await t.run(`${row}.focus({ preventScroll: true })`); await key('Enter', 13, '\r'); } else await mouse(...(await middle(row)));
      if (!(await wait(loaded))) { bad(`${how}: does not open or load`); continue; }
      const got = await t.run(`(() => { const r = document.querySelector('#reader'), b = r.querySelector('.body'), head = r.querySelector('header'), top = head.getBoundingClientRect().top, y = scrollY, out = [];
        const box = r.getBoundingClientRect(), parts = [...r.querySelectorAll('.detail > *')].map((x) => Math.round(x.getBoundingClientRect().left));
        if (location.pathname !== ${JSON.stringify(passed[n])}) out.push('the address is ' + location.pathname);
        if (r.querySelector('h2').textContent !== ${row}.querySelector('strong').textContent) out.push('shows another title');
        if (!r.querySelector('.detail blockquote') || !b.querySelector('.from').textContent.trim()) out.push('the words or their source are missing');
        if (new Set(parts).size > 1) out.push('more than one column');
        if (b.scrollHeight <= b.clientHeight) out.push('does not scroll');
        b.scrollTop = 400; if (Math.abs(b.scrollTop - 400) > 1 && b.scrollTop + b.clientHeight < b.scrollHeight - 1) out.push('does not scroll freely');
        if (head.getBoundingClientRect().top !== top || scrollY !== y) out.push('the head or the page moves with the text');
        if (r.scrollWidth > r.clientWidth + 1 || b.scrollWidth > b.clientWidth + 1) out.push('runs out sideways');
        if (innerWidth > 1000 ? box.height > innerHeight * .92 + 1 || Math.abs(box.width - 1054) > 2 : box.width < innerWidth - 15 || Math.round(box.height) !== innerHeight) out.push('has the wrong size: ' + Math.round(box.width) + ' x ' + Math.round(box.height));
        const x = r.querySelector('#reader-close').getBoundingClientRect(), k = r.querySelector('#reader-kind').getBoundingClientRect(); if (Math.abs((x.top + x.bottom) / 2 - (k.top + k.bottom) / 2) > 6) out.push('the X is not on the first line');
        const ids = [...document.querySelectorAll('[id]')].map((e) => e.id); if (new Set(ids).size !== ids.length) out.push('an id is used twice'); return out; })()`);
      for (const x of got) bad(`${how}: ${x}`);
      await t.send('Input.dispatchMouseEvent', { type: 'mouseWheel', x: 4, y: h - 6, deltaX: 0, deltaY: 300 });
      if (how === 'x') await mouse(...(await middle("document.querySelector('#reader-close')")));
      else if (how === 'outside') { if (w > 1000) await mouse(20, h / 2); else await t.run("document.querySelector('#reader').close()"); }
      else if (how === 'Escape') await key('Escape', 27); else await t.run('history.back()');
      if (!(await wait(`!${open} && location.pathname === ${JSON.stringify(page)}`))) { bad(`${how}: does not close, or keeps the address`); await t.go(origin + page); break; }
      await t.run(settle);
      const after = await t.run(kept);
      if (after !== before) bad(`${how}: the page changed from ${before} to ${after}`);
      if (!(await t.run(`document.activeElement === ${row}`))) bad(`${how}: the focus is not back on the row`);
      if ((await t.run(ring)) !== (how === 'Escape')) bad(`${how}: the focus ring is ${how === 'Escape' ? 'missing' : 'shown to a mouse user'}`);
    }
    // Previous and Next follow the filter and keep one step in the history. Forward opens it again.
    await t.run(`document.querySelector('#rows a[href="${passed[0]}"]').click()`); await wait(loaded);
    if ((await t.run("document.querySelector('#reader-prev').getAttribute('aria-disabled')")) !== 'true') bad('Previous works on the first finding');
    for (const url of passed.slice(1, 4)) { await t.run("document.querySelector('#reader-next').click()"); if (!(await wait(`${loaded} && location.pathname === ${JSON.stringify(url)}`))) bad(`Next does not lead to ${url}`); }
    if ((await t.run("document.querySelector('#reader .body').scrollTop")) !== 0) bad('the next finding does not start at the top');
    await t.run(AXE); for (const x of await t.run(axeRun())) fail('accessibility', `${at}, reader open`, x);
    for (const x of await t.run(LAYOUT)) fail('overflow', `${at}, reader open`, x);
    await t.run('history.back()'); if (!(await wait(`!${open} && location.pathname === ${JSON.stringify(page)}`))) bad('one step back does not close it after Next');
    await t.run('history.forward()'); if (!(await wait(`${open} && ${loaded}`))) bad('Forward does not open it again');
    await t.run('history.back()'); await wait(`!${open}`);
    // The large findings: both links, for each of them.
    const count = await t.run("document.querySelectorAll('.slide').length");
    for (let i = 0; i < count; i++) for (const q of ['.from a', '.go']) {
      const link = `document.querySelectorAll('.slide')[${i}].querySelector('${q}')`;
      if (!(await t.run(`!!${link}`))) continue;
      await t.run(`document.querySelectorAll('.jump button')[${i}]?.click(); scrollTo({ top: 0, behavior: 'instant' }); ${link}.scrollIntoView({ block: 'nearest', behavior: 'instant' }); new Promise((r) => setTimeout(r, 450))`);
      const where = await t.run(`${link}.pathname`); await mouse(...(await middle(link)));
      if (!(await wait(`${loaded} && location.pathname === ${JSON.stringify(where)}`))) { bad(`finding ${i + 1}, ${q}: does not open`); await t.go(origin + page); continue; }
      if (q === '.from a' && !(await t.run("(() => { const b = document.querySelector('#reader .body').getBoundingClientRect(), r = document.querySelector('#reader header').getBoundingClientRect().top < 0 ? { top: -1 } : document.querySelector('#reader #words blockquote').getBoundingClientRect(); return r.top >= b.top - 1 && r.top < b.bottom - 40; })()"))) bad(`finding ${i + 1}: the source line does not open at the exact words`);
      await mouse(...(await middle("document.querySelector('#reader-close')")));
      if (!(await wait(`!${open} && location.pathname === ${JSON.stringify(page)}`))) bad(`finding ${i + 1}, ${q}: does not close`);
      if (await t.run(ring)) bad(`finding ${i + 1}, ${q}: the focus ring is shown to a mouse user`);
    }
    // With Ctrl or Cmd, and with the middle button, it is an ordinary link.
    if (!(await t.run(`(() => { let free = 0; const f = (e) => { if (!e.defaultPrevented) free++; e.preventDefault(); }; addEventListener('click', f); for (const x of [{ ctrlKey: true }, { metaKey: true }, { button: 1 }]) ${row}.dispatchEvent(new MouseEvent('click', { bubbles: true, cancelable: true, ...x })); removeEventListener('click', f); return free === 3 && !${open}; })()`))) bad('a click for a new tab opens the box');
    // A reference.
    if (await t.run("!!document.querySelector('#refs .row')")) {
      await t.run("document.querySelector('#refs .row').click()");
      if (!(await wait(`${open} && !!document.querySelector('#reader blockquote')`))) bad('a reference does not open');
      await t.run('history.back()'); if (!(await wait(`!${open}`))) bad('Back does not close a reference');
    }
    await t.go(origin + passed[n]);
    if (!(await t.run("!document.querySelector('dialog[open]') && !!document.querySelector('.reading h1') && !!document.querySelector('#words blockquote')"))) bad('the address does not show the full page');
    for (const x of t.errors) fail('console', `${at}, reader`, x);
  }
};
// Changing the language shows the same part of the page and the same example, whatever section the address still names.
const samePlace = async (t, origin) => {
  const where = `(() => { const top = (q) => Math.round(document.querySelector(q).getBoundingClientRect().top); return { y: Math.round(scrollY), findings: top('#findings'), coverage: top('#coverage'), slide: [...document.querySelectorAll('.slide')].findIndex((x) => x.classList.contains('on')), hash: location.hash }; })()`;
  const to = (id, by) => `document.querySelector('#${id}').scrollIntoView({ behavior: 'instant' }); scrollBy({ top: ${by}, behavior: 'instant' })`;
  for (const [w, h] of [[1440, 900], [390, 844]]) for (const [spot, go] of [['the top', "scrollTo({ top: 0, behavior: 'instant' })"], ['findings', to('findings', 200)], ['coverage', to('coverage', 120)]]) {
    await t.size(w, h); await t.go(`${origin}/`);
    await t.run(`location.hash = 'findings'; document.querySelectorAll('.jump button')[1].click(); new Promise((r) => setTimeout(r, 700))`);
    await t.run(`${go}; new Promise((r) => setTimeout(r, 200))`);
    const a = await t.run(where);
    await t.run("document.querySelector('.lang summary').click(); document.querySelector('.lang a[hreflang=ta]').click()").catch(() => {});
    for (let i = 0; i < 40 && !(await t.run("document.documentElement.lang.startsWith('ta') && document.readyState === 'complete'").catch(() => false)); i++) await new Promise((r) => setTimeout(r, 100));
    await t.run('document.fonts.ready.then(() => new Promise((r) => setTimeout(r, 200)))');
    const b = await t.run(where), off = spot === 'the top' ? b.y : Math.abs(b[spot] - a[spot]);
    if (off > 3 || b.slide !== a.slide || b.hash) fail('language', `/ at ${w}`, `does not keep the place at ${spot}: ${JSON.stringify([a, b])}`);
  }
};
// Opening the popup hides the page's scrollbar. With one that takes up room, nothing on the page may move.
const steady = async (t, origin) => {
  await t.scheme('light');
  for (const w of [1000, 1440]) for (const lang of ['', 'ta/']) {
    await t.size(w, 900); await t.go(`${origin}/${lang}`);
    const moved = await t.run(`(async () => {
      const s = new CSSStyleSheet(); s.replaceSync('::-webkit-scrollbar{width:17px;background:#ccc}'); document.adoptedStyleSheets = [s];
      const d = document.querySelector('#lean'), frame = () => new Promise((r) => requestAnimationFrame(() => requestAnimationFrame(r))), all = [...document.querySelectorAll('.top *, h1, .headline, .jump button, .scene')];
      const at = () => all.map((x) => { const r = x.getBoundingClientRect(); return [r.left, r.top, r.width].map(Math.round).join(); });
      await frame(); const bar = innerWidth - document.body.getBoundingClientRect().width, a = at(); // The root's own width includes the kept strip.
      document.querySelector('#what').click(); await frame(); const b = at(); d.close(); await frame(); const c = at();
      return [bar, all.filter((_, i) => a[i] !== b[i] || a[i] !== c[i]).map((x) => x.className || x.tagName).slice(0, 5)]; })()`);
    if (moved[0] < 10) fail('popup', `/${lang} at ${w}`, `the test has no scrollbar to hide (${moved[0]} px)`);
    if (moved[1].length) fail('popup', `/${lang} at ${w}`, `opening it moves ${moved[1]}`);
  }
};
// Each drawing in every language, and its moment: once when it comes into view, again on a click, never with reduced motion.
const scenes = async (t, origin) => {
  const RUNS = "document.getAnimations().filter((a) => a.effect.target.closest('.world, .cal') && a.playState === 'running')", wait = (ms) => t.run(`new Promise((r) => setTimeout(r, ${ms}))`);
  const pick = (i) => t.run(`document.querySelectorAll('.jump button')[${i}].click(); document.querySelector('.on .scene').scrollIntoView({ block: 'center' })`);
  for (const [w, h] of [[390, 844], [1440, 900]]) {
    await t.size(w, h); await t.scheme('light', 'reduce');
    for (const { code } of LANGS) {
      await t.go(`${origin}/${code === 'en' ? '' : `${code}/`}`);
      for (const [i, s] of heroData.slides.entries()) {
        await pick(i); await wait(120);
        for (const x of await t.run(STAGE(panelWants(s, code)))) fail('scene', `/${code} ${s.finding} at ${w}`, x);
        await t.run("document.querySelector('.on .scene').click()"); if (await t.run(`${RUNS}.length`)) fail('scene', `/${code} ${s.finding} at ${w}`, 'moves with reduced motion');
      }
    }
    await t.scheme('light', 'no-preference'); await t.go(`${origin}/`);
    for (const [i, s] of heroData.slides.entries()) {
      const bad = (x) => fail('scene', `/ ${s.finding} at ${w}`, x), look = "[...document.querySelectorAll('.on .world :is(g, path, p), .on .bill')].map((x) => { const r = x.getBoundingClientRect(), c = getComputedStyle(x); return [r.left, r.top, r.width].map(Math.round) + c.opacity + c.backgroundColor; }).join(';')";
      await t.send('Page.bringToFront'); await pick(i); await wait(250); if (!(await t.run(`${RUNS}.length`))) bad('does not play when it comes into view');
      await wait(3200); if (await t.run(`${RUNS}.length`)) bad('never comes to rest'); const rest = await t.run(look);
      await t.run("document.querySelector('.on .scene').click()"); await wait(200); if (!(await t.run(`${RUNS}.length`))) bad('does not replay on a click'); if ((await t.run(look)) === rest) bad('nothing changes while it plays');
      await wait(3200); if ((await t.run(look)) !== rest) bad('does not end as it was drawn');
    }
  }
  for (const x of t.errors) fail('console', 'scenes', x);
};
let chrome, hands, servers = [], visited = 0;
const cleanup = async () => {
  const open = [chrome, hands].filter(Boolean); chrome = hands = null;
  for (const c of open) {
    const pid = await c.close();
    let alive = true;
    try { process.kill(pid, 0); } catch { alive = false; }
    console.log(alive ? `Chrome ${pid} is STILL RUNNING` : `Chrome ${pid} has exited`);
    if (alive) process.exitCode = 1;
  }
  for (const s of servers.splice(0)) await s.close();
};
for (const s of ['SIGINT', 'SIGTERM']) process.on(s, async () => { await cleanup(); process.exit(130); });

const started = Date.now(), DONE = {}; // Thrown to stop after the part asked for with --only=reader.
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
    ...chartPages.map((p) => [c.origin, p, 'chart']),
    [c.origin, '/', 'no hero'], [c.origin, '/ta/', 'no hero'], [d.origin, '/', 'no data'], [d.origin, '/ms/', 'no data'],
  ];
  const only = process.argv.find((x) => x.startsWith('--only='))?.slice(7); if (only) queue.length = 0;
  const total = queue.length;
  const pages = Promise.all(Array.from({ length: 6 }, async () => {
    const t = await chrome.tab();
    for (let job; (job = queue.shift());) {
      try { await visit(t, ...job); } catch (e) { fail('crash', job[2] + job[1], e.message); }
      if (++visited % 500 === 0) console.log(`${visited} of ${total} pages opened`);
    }
  }));
  pages.catch(() => {}); // Reported when it is awaited below.
  // Working the controls needs a window of its own in front, so it gets a second browser and runs at the same time.
  hands = await launch();
  const t = await hands.tab();
  // The source above each headline must be among the words quoted, and its link must bring them on screen.
  if (real) for (const x of heroData.slides) {
    const f = JSON.parse(fs.readFileSync(path.join(SITE, '../data/findings.json'), 'utf8')).find((y) => y.id === x.finding), labels = f.provisions.map((p) => p.label);
    if (!labels.some((l) => l.startsWith(`${x.cite.act}, `))) fail('cite', x.finding, `quotes nothing from the ${x.cite.act}`);
    for (const n of x.cite.sections) if (!labels.some((l) => new RegExp(`\\bs ${n.replace(/[()]/g, '\\$&')}(?![\\dA-Z])`).test(l))) fail('cite', x.finding, `section ${n} is not among its quotations`);
  }
  if (only === 'scenes') { await drive(t, a.origin); await scenes(t, a.origin); throw DONE; }
  if (only === 'reader') { await popup(t, a.origin); await reading(t, a.origin); throw DONE; }
  await t.size(1440); await t.go(`${a.origin}/`);
  for (const url of await t.run("[...document.querySelectorAll('.slide .from a')].map((x) => x.href)")) {
    await t.go(url);
    if (!(await t.run("(() => { const r = document.querySelector('#words blockquote')?.getBoundingClientRect(); return !!r && r.top >= document.querySelector('.top').getBoundingClientRect().bottom - 1 && r.bottom <= innerHeight; })()"))) fail('cite', url, 'the link does not bring the quoted words on screen');
  }
  await popup(t, a.origin); await reading(t, a.origin); await steady(t, a.origin); await samePlace(t, a.origin); if (real) await scenes(t, a.origin);
  await drive(t, a.origin);
  if (!real) {
    await t.scheme('light'); await t.size(1280);
    await t.go(`${a.origin}/`);
    for (const [name, code] of Object.entries(JOURNEY)) if (!(await t.run(code))) fail('journey', '/', name);
    await t.run(AXE);
    for (const x of await t.run(axeRun())) fail('accessibility', '/ with a row open', x);
    for (const x of t.errors) fail('console', '/ journey', x);
    await t.scheme('light', 'no-preference'); await t.go(`${a.origin}/`);
    for (const x of await t.run(TOUR)) fail('hero', '/', x);
    await t.go(`${a.origin}/`);
    await t.run("document.querySelector('#hero').dataset.every = '200'; 1");
    await t.send('Page.bringToFront');
    for (let i = 0; i < 60 && !(await t.run("document.querySelector('#hero').contains(document.activeElement)")); i++) for (const type of ['keyDown', 'keyUp']) await t.send('Input.dispatchKeyEvent', { type, key: 'Tab', code: 'Tab', windowsVirtualKeyCode: 9 });
    const IDLE = "new Promise((r) => { const at = () => [...document.querySelectorAll('.slide')].findIndex((s) => s.classList.contains('on')), a = at(); setTimeout(() => r(at() === a), 10600); })";
    if (!(await t.run("document.querySelector('#hero').contains(document.activeElement)")) || !(await t.run(IDLE))) fail('hero', '/', 'does not pause on keyboard focus');
    await t.scheme('light'); await t.go(`${a.origin}/`);
    if (!(await t.run(IDLE))) fail('hero', '/', 'moves by itself with reduced motion');
    // Without JavaScript every Act and finding must still be there, and the script-only controls must not.
    await t.send('Emulation.setScriptExecutionDisabled', { value: true });
    await t.go(`${a.origin}/`);
    const { root } = await t.send('DOM.getDocument', { depth: 0 });
    const boxes = async (sel) => { const { nodeIds } = await t.send('DOM.querySelectorAll', { nodeId: root.nodeId, selector: sel }); let n = 0; for (const nodeId of nodeIds) n += await t.send('DOM.getBoxModel', { nodeId }).then(() => 1, () => 0); return [n, nodeIds.length]; };
    const [seen, rows] = await boxes('#table tbody tr');
    if (seen !== rows || rows !== mainPages.filter((p) => p.startsWith('/acts/')).length) fail('no JavaScript', '/', `only ${seen} Acts are visible`);
    const [shown, every] = await boxes('#rows > li');
    if (shown !== every || !every) fail('no JavaScript', '/', `only ${shown} findings are visible`);
    if ((await boxes('.slides > .slide'))[0] !== 1 || (await boxes('.others a'))[0] !== 3) fail('no JavaScript', '/', 'needs one slide and links to the others');
    if ((await boxes('.js'))[0]) fail('no JavaScript', '/', 'controls that need JavaScript are visible');
    await t.send('Emulation.setScriptExecutionDisabled', { value: false });
  }

  await pages;
  if (shots) {
    fs.mkdirSync(shots, { recursive: true });
    const finding = mainPages.find((p) => p.startsWith('/findings/')), act = mainPages.find((p) => p.startsWith('/acts/kite-string')) ?? mainPages.find((p) => p.startsWith('/acts/'));
    for (const [name, origin, url] of [['home', a.origin, '/'], ['finding', a.origin, finding], ['act', a.origin, act], ...(real ? [] : [['plain', c.origin, '/'], ['empty', d.origin, '/'], ['chart-three-names', c.origin, chartPages[9]], ['stress-ta', b.origin, '/ta/'], ['stress-ms', b.origin, '/ms/']])]) {
      if (!url) continue;
      for (const [size, w, h] of [['phone', 390, 844], ['desktop', 1440, 960]]) for (const scheme of ['light']) {
        await t.scheme(scheme); await t.size(w, h); await t.go(origin + url);
        await t.shot(path.join(shots, `${name}-${size}-${scheme}.png`));
        await t.shot(path.join(shots, `${name}-${size}-${scheme}-full.png`), true);
        for (let i = 1, n = await t.run("document.querySelectorAll('.jump button').length"); i < n; i++) {
          await t.run(`document.querySelectorAll('.jump button')[${i}].click(); new Promise((r) => setTimeout(r, 500))`);
          await t.shot(path.join(shots, `${name}-slide${i + 1}-${size}-${scheme}.png`), size === 'phone');
        }
      }
    }
  }
} catch (e) {
  if (e !== DONE) fail('tester', '-', e.stack);
} finally {
  await cleanup();
  fs.rmSync(TMP, { recursive: true, force: true });
}

console.log(`${mainPages.length + stressPages.length} HTML files checked, ${visited} pages opened at 360 and 1280 px in ${Math.round((Date.now() - started) / 1000)} s`);
if (pending.length) console.log(`Not translated yet, shown in English: ${pending.join(', ')}`);
for (const [k, pages] of [...problems].slice(0, 60)) console.log(`FAIL ${k}\n     ${pages.length} page(s), such as ${pages[0]}`);
console.log(problems.size ? `FAILED: ${problems.size} kinds of problem` : 'PASSED');
if (problems.size) process.exitCode = 1;
