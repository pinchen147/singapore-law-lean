// Turns the data into HTML. Pure: no file access here.
import { TOPICS, topicsOf } from './topics.mjs';
import { chartCard, compareCard, format } from './chart.mjs';
import { diagramCard } from './diagram.mjs';
import { stageCard, sceneOf, tile } from './stage.mjs';
import { startOf, startsOf } from './start.mjs';

const SITE = 'https://singapore-law-lean.pinchen.me';
const REPO = 'https://github.com/pinchen147/singapore-law-lean';
export const LANGS = [
  { code: 'en', tag: 'en', name: 'English' },
  { code: 'zh-hans', tag: 'zh-Hans', name: '简体中文' },
  { code: 'zh-hant', tag: 'zh-Hant', name: '繁體中文' },
  { code: 'ms', tag: 'ms', name: 'Bahasa Melayu' },
  { code: 'ta', tag: 'ta', name: 'தமிழ்' },
];
// Our mark: § with the solid square that ends a proof inside its ring.
const MARK = '<svg width="34" height="34" aria-hidden="true" class="mark" viewBox="0 0 32 32"><rect width="32" height="32" rx="7" fill="var(--red)"/><path fill="var(--paper)" transform="translate(7.897 23.902) scale(0.02874 -0.02874)" d="M258 -160Q211 -160 178.0 -150.0Q145 -140 123.0 -123.0Q101 -106 91.0 -83.5Q81 -61 81 -36Q81 -3 102.0 17.5Q123 38 156 38Q190 38 208.0 17.5Q226 -3 226 -29Q226 -49 216.5 -61.5Q207 -74 191 -86V-90Q210 -94 225.5 -96.0Q241 -98 260 -98Q308 -98 332.0 -77.5Q356 -57 356 -22Q356 9 335.0 27.0Q314 45 260 59L215 71Q134 92 92.5 130.0Q51 168 51 227Q51 257 61.5 281.5Q72 306 90.0 325.0Q108 344 132.0 358.0Q156 372 184 381V389Q83 437 83 545Q83 624 142.0 667.0Q201 710 306 710Q352 710 385.5 700.0Q419 690 441.0 673.0Q463 656 473.0 633.5Q483 611 483 586Q483 553 462.0 532.5Q441 512 408 512Q374 512 356.0 532.5Q338 553 338 579Q338 599 347.5 611.5Q357 624 373 636V640Q354 644 338.5 646.0Q323 648 304 648Q256 648 232.0 627.5Q208 607 208 572Q208 541 229.0 523.0Q250 505 304 491L349 479Q430 458 471.5 420.0Q513 382 513 323Q513 293 502.5 268.5Q492 244 474.0 225.0Q456 206 432.0 192.0Q408 178 380 169V161Q481 113 481 5Q481 -74 422.0 -117.0Q363 -160 258 -160ZM340 177Q348 183 357.5 190.5Q367 198 375.5 208.5Q384 219 389.5 232.5Q395 246 395 262Q395 300 370.5 320.5Q346 341 283 357L238 369Q230 371 224 373Q216 367 206.0 359.0Q196 351 188.0 340.5Q180 330 174.5 317.0Q169 304 169 288Q169 250 193.5 229.5Q218 209 281 193L326 181Q334 179 340 177Z"/></svg>';
const GITHUB = '<svg viewBox="0 0 16 16" width="20" height="20" aria-hidden="true"><path d="M8 0C3.580 0 0 3.580 0 8c0 3.540 2.290 6.530 5.470 7.590.4.070.550-.170.550-.380 0-.190-.010-.820-.010-1.490-2.010.370-2.530-.490-2.690-.940-.090-.230-.480-.940-.820-1.130-.280-.150-.680-.520-.010-.530.630-.010 1.080.580 1.230.820.720 1.210 1.870.870 2.330.660.070-.520.280-.870.510-1.070-1.780-.2-3.640-.890-3.640-3.950 0-.870.310-1.590.820-2.150-.080-.2-.360-1.020.080-2.120 0 0 .670-.210 2.200.820.640-.180 1.320-.270 2-.270s1.360.090 2 .270c1.530-1.040 2.200-.820 2.200-.820.440 1.100.160 1.920.080 2.120.510.560.820 1.270.820 2.150 0 3.070-1.870 3.750-3.650 3.950.290.250.540.730.540 1.480 0 1.070-.010 1.930-.010 2.200 0 .210.150.460.550.380A8.010 8.010 0 0 0 16 8c0-4.420-3.580-8-8-8z"/></svg>';
const KINDS = ['cliff', 'penalty', 'contradiction', 'gap', 'order', 'reference', 'oddity'];
const PAGE = 12, FIRST = 12; // Rows shown before paging, or before "Show all". style.css repeats both numbers.

// Keeps "section 13" on one line.
const glue = (s) => s.replace(/\b(sections?|paragraph|Schedule|Article|Part) (?=[\dX])/g, '$1\u00a0');
export const esc = (s) => String(s ?? '').replace(/[&<>"]/g, (c) => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;' })[c]);
const num = (n) => Number(n).toLocaleString('en-SG');
const slug = (id) => id.toLowerCase().replace(/[^a-z0-9]+/g, '-');
const byName = (a, b) => a.name.localeCompare(b.name, 'en');

// "Income Tax Act 1947, s 10(2)(a)" -> the Act, and "section 10(2)(a)".
function cite(label) {
  const m = /^(.*?\b(?:Act|Code|Charter|Constitution|Ordinance)\b[^,]*),\s*(.+)$/.exec(label);
  const spell = (s) => s.replace(/\bss (?=\d)/g, 'sections ').replace(/\bs (?=\d)/g, 'section ').replace(/\bpara (?=\d)/g, 'paragraph ');
  return m ? { act: m[1], place: spell(m[2]) } : { act: '', place: spell(label) };
}

const KEYWORDS = /\b(namespace|end|def|theorem|lemma|example|structure|inductive|instance|where|if|then|else|match|with|fun|let|in|by|have|show|from|at|open|abbrev|deriving|Prop|Type)\b/g;
function leanHtml(code) {
  return code.split(/(\/-[\s\S]*?-\/|--[^\n]*)/).map((part, i) =>
    i % 2 ? `<i>${esc(part)}</i>` : esc(part).replace(KEYWORDS, '<b>$1</b>')).join('');
}

// Our own sentences say S$. Quotes from an Act keep the plain $ of the original.
const sgd = (s) => (typeof s === 'string' ? s.replace(/(?<![A-Za-z])\$(?=\d)/g, 'S$') : s);
// Reads the free text of `current`: which of six things does it say about the words this finding rests on?
export function stateOf(current) {
  if (/^unknown\b/i.test(current)) return 'unknown';
  if (/^not started\b/i.test(current)) return 'waiting';
  if (/^(changed( since 2021)?: )?(new|created|enacted)\b/i.test(current)) return /No start date is given|; start date not in|start date of Part|date to be notified/i.test(current) ? 'waiting' : 'new';
  if (/^unchanged\b/i.test(current) || /^changed since 2021, but not on\b/i.test(current)) return 'same';
  return !/, in force \d/i.test(current) && /start date[^.]*\bnot in\b|date set by Gazette notice, which is not in/i.test(current) ? 'later' : 'changed';
}
// Notes from reading the Acts come as fragments: "changed since 2021, but not on this point: s 17 adds". This makes sentences of them.
const spelled = (s) => s.replace(/\b([Ii]n )?(s{1,2}) (?=\d)/g, (_, before = '', x) => `${before}${x === 'ss' ? 'sections' : 'section'} `);
const capital = (s) => s.replace(/^[a-z]/, (c) => c.toUpperCase());
const sentence = (s) => capital(spelled(s));
export const note = (s) => {
  const m = /^((?:un)?changed(?: since 2021)?(?:, but not on [^:.]+| in the comparison only)?|new since 2021|not started): (.+)$/s.exec(s);
  return (m ? `${sentence(m[1])}. ${sentence(m[2])}` : sentence(s)).replace(/([^.!?])$/, '$1.');
};
const PROSE = ['title', 'summary', 'example', 'caveat', 'current'];
function localise(f) {
  const out = { ...f };
  for (const k of PROSE) out[k] = sgd(f[k]);
  for (const k of ['assumptions', 'theorems']) if (f[k]) out[k] = f[k].map(sgd);
  return out;
}

// "Companies Act 1967, 200A" -> "Companies Act 1967, section 200A"; "Sch3:Art2A" -> "Schedule 3, Article 2A".
const target = (cites) => cites
  .replace(/(^|, )(?=\d)/, '$1section ')
  .replace(/(^|, )Sch(\w*)(?::|$)(?=(\d)?)/, (m, lead, n, digit) => `${lead}Schedule${n && ` ${n}`}${m.endsWith(':') ? `, ${digit ? 'paragraph ' : ''}` : ''}`)
  .replace(/\bArt(?=\d)/, 'Article ').replace(/\bPart(?=[\dX])/, 'Part ').replace(/(,? ?)Div(?=\d)/, (m, gap) => (gap ? `${gap}Division ` : ', Division '));

export function makeSite(data) {
  const { sample, ui, translated, assets, downloads, amendments, lean, theorems, hero, starts = {}, dates = {} } = data;
  const acts = [...data.acts].sort(byName);
  const findings = data.findings.map(localise).sort((a, b) => (b.wow ?? 0) - (a.wow ?? 0));
  const actById = new Map(acts.map((a) => [a.id, a]));
  const findingsOf = new Map();
  for (const f of findings) for (const id of new Set((f.provisions ?? []).map((p) => p.act)))
    findingsOf.set(id, [...(findingsOf.get(id) ?? []), f]);
  const broken = (a) => a.broken?.length ?? 0;
  const changes = (id) => amendments?.[id] ?? [];
  // hero.json is {slides: [...]}, or one slide on its own. A slide whose finding is gone is left out.
  const slides = (hero.slides ?? [hero]).map((x) => ({ ...x, f: findings.find((f) => f.id === x.finding) })).filter((x) => x.f);
  if (!slides.length && findings.length) slides.push({ f: findings[0] });
  // The newer Acts behind a finding: when each started, and what that says about the words the finding rests on.
  const laterNames = new Map(Object.values(amendments ?? {}).flat().map((x) => [x.act, x.name]));
  const law = new Map(findings.map((f) => {
    const quoted = f.provisions ?? [];
    const list = Object.entries(starts).filter(([, x]) => x.findings?.includes(f.id)).map(([id, x]) => {
      const own = quoted.filter((p) => p.act === id);
      const name = laterNames.get(id) || own.map((p) => cite(p.label).act).find(Boolean) || id.replace(/^\d+\/\d+-/, '').replace(/-/g, ' ').replace(/^./, (c) => c.toUpperCase()) + ` ${id.slice(0, 4)}`;
      const parts = startsOf(x, f.id);
      return { ...x, name, quoted: own.length > 0, parts, named: !!parts[0].sections, start: startOf(x, parts) };
    });
    let state = f.state ?? (f.current ? stateOf(f.current) : ''); // data/states.json has the final word.
    const main = list.some((x) => x.quoted) ? list.filter((x) => x.quoted) : list;
    if (!f.state && main.length && state !== 'same' && state !== 'unknown') {
      const fresh = state === 'new' || state === 'waiting', all = main.flatMap((x) => x.parts.map((p) => p.start));
      if (all.every((x) => x === 'on')) state = fresh ? 'new' : 'changed';
      else if (all.some((x) => ['from', 'not', 'none'].includes(x))) state = fresh ? 'waiting' : all.includes('on') ? 'changed' : 'later';
      else if (state === 'later' && all.includes('on')) state = 'changed';
      // Every notice was seen and the change has not started: the words are new, or the older words still stand.
      if (state === 'later' && !all.includes('none')) state = quoted.every((p) => starts[p.act]) ? 'waiting' : 'pending';
    }
    return [f, { state, list, top: state === 'same' ? list.filter((x) => x.quoted) : main }];
  }));
  const totals = {
    sections: acts.reduce((n, a) => n + (a.sections ?? 0), 0),
    refs: acts.reduce((n, a) => n + (a.refs ?? 0), 0),
    broken: acts.reduce((n, a) => n + broken(a), 0),
    theorems,
    explained: acts.reduce((n, a) => n + (a.explained?.length ?? 0), 0),
    outside: acts.reduce((n, a) => n + (a.outside ?? 0), 0),
    unclear: acts.reduce((n, a) => n + (a.unclear ?? 0), 0),
  };
  const pages = [], urls = [];

  for (const { code, tag } of LANGS) {
    const base = code === 'en' ? '/' : `/${code}/`;
    const strings = ui[code];

    // Text lookup. raw() gives the text, la() the lang attribute for a fallback, t() both together.
    const missing = (key) => code !== 'en' && !strings[key];
    const raw = (key, vars = {}) => {
      const text = strings[key] || ui.en[key];
      if (!text) throw new Error(`ui.en.json has no "${key}"`);
      return text.replace(/\{(\w+)\}/g, (m, k) => vars[k] ?? m);
    };
    const la = (key) => (missing(key) ? ' lang="en"' : '');
    const t = (key, vars) => (missing(key) ? `<span lang="en">${esc(raw(key, vars))}</span>` : esc(raw(key, vars)));
    const enAttr = code === 'en' ? '' : ' lang="en"';
    const en = (text) => (code === 'en' ? esc(text) : `<span lang="en">${esc(text)}</span>`);
    // A field that translators may supply, by finding.
    const field = (f, key) => { const v = translated[code]?.[f.id]?.[key]; return v ? { text: sgd(v), attr: '' } : { text: f[key] ?? '', attr: enAttr }; };
    // A map of languages from hero.json, or a plain English string.
    const pick = (v) => {
      if (v == null || typeof v !== 'object') return { text: v ?? '', attr: enAttr };
      return v[code] ? { text: v[code], attr: '' } : { text: v.en ?? '', attr: enAttr };
    };
    const el = (name, v, cls = '') => `<${name}${cls && ` class="${cls}"`}${v.attr}>${esc(v.text)}</${name}>`;

    const words = { t, pick, raw, la, esc };
    const kindName = (k) => (ui.en[`kind.${k}`] ? t(`kind.${k}`) : en(k));
    const where = (w) => {
      const m = /^(section|article|schedule)-0*(\d+)([a-z]*)$/.exec(w);
      return m ? t(`where.${m[1]}`, { n: m[2] + m[3].toUpperCase() }) : w === 'schedule' ? t('where.schedule', { n: '' }) : en(w);
    };
    const actLink = (id, name) => (actById.has(id) ? `<a href="${base}acts/${id}/"${enAttr}>${esc(name)}</a>` : en(name));
    const findingUrl = (f) => `${base}findings/${slug(f.id)}/`;
// The Act and the section behind a finding: what hero.json names for a headline, or else the first words quoted. Act names stay in English.
    const cites = new Map([...slides.map((x) => [x.f, x.cite]), ...Object.entries(hero.cites ?? {}).map(([id, c]) => [findings.find((f) => f.id === id), c])]);
    const from = (f) => {
      const c = cites.get(f), p = f.provisions?.[0];
      if (!c && !p) return '';
      const { act, place } = c ? { act: c.act, place: '' } : cite(p.label);
      const [a, b] = c ? c.sections : [/^section (\S+)$/.exec(place)?.[1]];
      return `${act ? `${en(act)}${code.startsWith('zh') ? ' ' : ', '}` : ''}<span class="at-section">${a ? t(b ? 'cite.two' : 'cite.one', { a, b }) : en(glue(place))}</span>`;
    };
    const opens = (f) => ` data-open="${slug(f.id)}"`; // app.js opens these over the page; without it they are ordinary links.
    const fromLink = (f) => (f.provisions?.length ? `<p class="from"><a href="${findingUrl(f)}#words"${opens(f)}>${from(f)}</a></p>` : '');

    // One menu for the whole site: a summary, and a list of links or buttons. app.js adds the arrow keys.
    const pickerHtml = (cls, label, now, items) => `<details class="menu ${cls}"><summary><span class="label${cls === 'lang' ? ' vh' : ''}">${t(label)}: </span><span class="now">${now}</span></summary><ul>${items}</ul></details>`;

    // Where readers tell us about mistakes. From a finding, the new issue starts with its number.
    const report = (f) => t('report.text', { issue: '@1', pull: '@2' })
      .replace('@1', `<a href="${REPO}/issues/new${f ? `?title=${encodeURIComponent(`${f.id}: `)}` : ''}">${t('report.issue')}</a>`)
      .replace('@2', `<a href="${REPO}/pulls">${t('report.pull')}</a>`);

    // "What is Lean?": one false claim and the short proof against it, as in cases/Explainer.lean.
    const example = `<div class="example"><div><p class="claim">${t('lean.claim')}</p><p class="verdict">${t('lean.verdict')}</p><p>${t('lean.why')}</p></div>${lean.Explainer ? `<div><p class="as">${t('lean.same')}</p><pre class="lean" lang="en" tabindex="0"><code>${leanHtml(lean.Explainer)}</code></pre></div>` : ''}</div>
<p>${t('lean.check')}</p>`;
    const leanDialog = `<dialog id="lean" aria-labelledby="lean-title"><div class="inside">
<header><h2 id="lean-title">${t('nav.lean')}</h2><button type="button" class="x"><svg viewBox="0 0 24 24" width="24" height="24" aria-hidden="true"><path d="M5 5l14 14M19 5L5 19"/></svg><span class="vh">${t('lean.close')}</span></button></header>
<div class="body"><p>${t('lean.tag')}</p>
${example}
<p>${t('lean.law')}</p></div>
</div></dialog>`;

    // The box that a finding or a reference opens in. app.js fills it from the row and from the finding's own page.
    const arrow = (id, key, d) => `<button type="button" class="x" id="${id}"><svg viewBox="0 0 24 24" width="24" height="24" aria-hidden="true"><path d="${d}"/></svg><span class="vh">${t(key)}</span></button>`;
    const reader = `<dialog id="reader" aria-labelledby="reader-title"><div class="inside">
<header><div class="grip"><span id="reader-kind"></span>${arrow('reader-prev', 'acts.previous', 'M15 5l-7 7 7 7')}${arrow('reader-next', 'acts.next', 'M9 5l7 7-7 7')}${arrow('reader-close', 'lean.close', 'M5 5l14 14M19 5L5 19')}</div><h2 id="reader-title" aria-live="polite"></h2></header>
<div class="body" tabindex="0" autofocus role="region" aria-labelledby="reader-title"></div>
</div><template id="loading"><p>${t('findings.loading')}</p></template><template id="failed"><p>${t('findings.failed')}</p><p><a>${t('findings.open')}</a></p></template></dialog>`;

    const sentences = new Intl.Segmenter(tag, { granularity: 'sentence' });
    // Search results and link cards show about 200 characters, so a long description stops at the end of a sentence.
    const brief = (text) => {
      let out = '';
      for (const { segment } of sentences.segment(text)) { if (out && (out + segment).trim().length > 200) break; out += segment; }
      return out.trim();
    };
    const url = (rel) => `${SITE}${base}${rel}`;
    const site = { '@type': 'WebSite', '@id': `${SITE}/#site`, name: 'Singapore Law in Lean', url: `${SITE}/`, inLanguage: LANGS.map((l) => l.tag), author: { '@id': `${SITE}/#author` } };
    const author = { '@type': 'Person', '@id': `${SITE}/#author`, name: 'Pin Chen', url: 'https://pinchen.me' };
    const crumbs = (...steps) => ({ '@type': 'BreadcrumbList', itemListElement: [[raw('site.name'), ''], ...steps].map(([name, rel], i) => ({ '@type': 'ListItem', position: i + 1, name, item: url(rel) })) });
    // Facts for search engines, in schema.org terms. "<" is escaped so that no text can close the script.
    const schema = (items) => `<script type="application/ld+json">${JSON.stringify({ '@context': 'https://schema.org', '@graph': [site, author, ...items] }).replace(/</g, '\\u003c')}</script>`;

    const page = (rel, { title, titleAttr = '', head = '', desc: long, descAttr = '', body, cls = '', index = true, stage = false, type = 'website', facts = [], modified = '' }) => {
      const desc = brief(long), full = head || `${title} | ${raw('site.name')}`;
      const href = (l) => (l.code === 'en' ? '/' : `/${l.code}/`) + (index ? rel : '');
      const here = LANGS.find((l) => l.code === code);
      const alternates = index ? `<link rel="canonical" href="${SITE}${base}${rel}">
${LANGS.map((l) => `<link rel="alternate" hreflang="${l.tag}" href="${SITE}${href(l)}">`).join('\n')}
<link rel="alternate" hreflang="x-default" href="${SITE}/${rel}">
<meta property="og:url" content="${SITE}${base}${rel}">` : '';
      const html = `<!doctype html>
<html lang="${tag}">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width,initial-scale=1">
<meta name="color-scheme" content="light">
<title${titleAttr}>${esc(full)}</title>
<meta name="description"${descAttr} content="${esc(desc)}">
${sample || !index ? '<meta name="robots" content="noindex">\n' : ''}${alternates}
<meta property="og:type" content="${type}">
<meta property="og:site_name" content="${esc(raw('site.name'))}">
<meta property="og:title" content="${esc(title)}">
<meta property="og:description" content="${esc(desc)}">
${assets['share.png'] ? `<meta property="og:image" content="${SITE}${assets['share.png']}">\n<meta property="og:image:type" content="image/png">\n<meta property="og:image:width" content="1200">\n<meta property="og:image:height" content="630">\n<meta property="og:image:alt" content="Singapore Law in Lean">\n<meta name="twitter:card" content="summary_large_image">\n<meta name="twitter:title" content="${esc(title)}">\n<meta name="twitter:description" content="${esc(desc)}">\n<meta name="twitter:image" content="${SITE}${assets['share.png']}">\n<meta name="twitter:image:alt" content="Singapore Law in Lean">` : '<meta name="twitter:card" content="summary">'}
<link rel="icon" href="${assets['favicon.svg']}" type="image/svg+xml">
<link rel="apple-touch-icon" href="${assets['touch-icon.png']}">
<link rel="preload" href="${assets['anek-latin.woff2']}" as="font" type="font/woff2" crossorigin>
${['serif-bold.woff2', 'serif-regular.woff2'].map((f) => `<link rel="preload" href="${assets[f]}" as="font" type="font/woff2" crossorigin>`).join('\n')}
${code === 'ta' ? `<link rel="preload" href="${assets['anek-tamil.woff2']}" as="font" type="font/woff2" crossorigin>\n` : ''}<link rel="stylesheet" href="${assets['style.css']}">
${stage ? `<link rel="stylesheet" href="${assets['stage.css']}">\n` : ''}<script src="${assets['app.js']}" type="module"></script>${stage ? `\n<script src="${assets['stage.js']}" type="module"></script>` : ''}
${index && !sample ? `${schema(facts)}\n` : ''}</head>
<body${cls && ` class="${cls}"`}>
<a class="skip" href="#main">${t('skip')}</a>
${sample ? `<aside class="sample"><strong>SAMPLE</strong> ${t('sample.banner')}</aside>` : ''}
<header class="top"><div class="wrap">
<a class="brand" href="${base}">${MARK}<span${la('site.name')}>${esc(raw('site.name'))}</span></a>
<nav class="sections" aria-labelledby="sections-label"><span class="vh" id="sections-label">${t('nav.sections')}</span>${['findings', 'references', 'coverage', 'method'].map((k) => `<a href="${rel === '' ? '' : base}#${k}">${t(`nav.${k}`)}</a>`).join('')}</nav>
<nav class="tools" aria-labelledby="nav-label"><span class="vh" id="nav-label">${t('nav.label')}</span>
<button type="button" id="what" class="js" aria-haspopup="dialog">${t('nav.lean')}</button><a class="nojs" href="${base}#method">${t('nav.lean')}</a>
<a class="gh" href="${REPO}">${GITHUB}<span class="vh" lang="en">GitHub</span></a>
${pickerHtml('lang', 'lang.label', here.name, LANGS.map((l) => `<li><a href="${href(l)}" lang="${l.tag}" hreflang="${l.tag}"${l.code === code ? ' aria-current="true"' : ''}>${l.name}</a></li>`).join(''))}
</nav>
</div></header>
<main id="main" tabindex="-1">
${body}
</main>
<footer class="wrap">
<p>${t('footer.copyright')} ${t('footer.gazette')}</p>
<p>${t('footer.independent')} ${t('footer.advice')}</p>
<p><a href="https://www.egazette.gov.sg">egazette.gov.sg</a> <a href="${REPO}">github.com/pinchen147/singapore-law-lean</a></p>
<p class="human">${t('footer.human', { ref: '@' }).replace('@', acts.some((a) => a.id === 'interpretation-act') ? `<a href="${base}acts/interpretation-act/" lang="en">Interpretation Act 1965, section 9A</a>` : '<span lang="en">Interpretation Act 1965, section 9A</span>')}</p>
<p class="report">${report()}</p>
<p class="signed">${t('footer.by', { name: 'Pin Chen' }).replace('Pin Chen', '<a class="by" href="https://pinchen.me" lang="en">Pin Chen</a>')}</p>
</footer>
${leanDialog}${body.includes('data-open') && !body.includes('class="sheet reading') ? `\n${reader}` : ''}
</body>
</html>
`;
      pages.push([`${base.slice(1)}${rel === '404' ? '404.html' : `${rel}index.html`}`, html]);
      if (index) urls.push({ loc: base + rel, modified });
    };

    // ---- shared pieces -------------------------------------------------------------------------
    const quotes = (f, limit = Infinity) => (f.provisions ?? []).slice(0, limit).map((p) => {
      const c = cite(p.label);
      return `<figure class="law"><blockquote lang="en">${esc(p.quote)}</blockquote><figcaption>${c.act ? `${actLink(p.act, c.act)}, ` : ''}<span${enAttr}>${esc(c.place)}</span></figcaption></figure>`;
    }).join('\n');

    // A theorem is recorded as "name: meaning".
    const theorems = (f) => `<ul class="theorems">${f.theorems.map((x) => { const m = /^([\w.']+):\s*([\s\S]+)$/.exec(x); return m ? `<li>${en(m[2][0].toUpperCase() + m[2].slice(1))}<br><code>${esc(m[1])}</code></li>` : `<li>${en(x)}</li>`; }).join('')}</ul>`;

    const day = (iso, key) => new Intl.DateTimeFormat(missing(key) || code === 'en' ? 'en-SG' : tag, { dateStyle: 'long', timeZone: 'UTC' }).format(new Date(`${iso}T00:00:00Z`));
    // Only pages we opened are linked. The rest are named as what they are.
    const sourceOf = (x) => (!x.source ? '' : x.source_kind === 'official' ? ` <a href="${esc(x.source)}">${t('start.source', { host: new URL(x.source).hostname.replace(/^www\./, '') })}</a>` : ` ${t('start.unopened')}`);
    const source = (x) => [...new Map([...x.parts.filter((p) => p.source).map((p) => ({ source: p.source, source_kind: 'official' })), x].map((y) => [y.source, y])).values()].map(sourceOf).join('');
    // The Act, then each section the finding uses with its own date. An Act that started in one go needs no more than its date.
    const when = (x) => `<strong>${t(`start.${x.start}`, { date: x.date ? day(x.date, `start.${x.start}`) : '' })}</strong>`;
    const started = (x) => {
      if (!x.named) return `${en(x.name)}: ${when(x)}.${x.sections ? ` ${en(note(x.sections))}` : ''}`;
      const parts = x.parts.map((p) => `${en(sentence(p.sections))}: ${when(p)}.`).join(' ');
      return `${en(x.name)}: ${x.status === 'partly in force' ? `${when({ start: x.start })}. ` : ''}${parts}`;
    };
    // Yes, changed, or we could not tell; then why; then the technical note.
    const stillLaw = (f) => {
      const { state, list, top } = law.get(f), idle = state === 'waiting' && top.some((x) => x.parts.some((p) => ['not', 'from'].includes(p.start)));
      const sure = list.some((x) => x.parts.some((p) => p.start === 'on')) || /in force (since|from|\d)/i.test(f.current);
      const answer = state === 'pending' ? 'same' : ['same', 'changed'].includes(state) ? state : state === 'new' && sure ? 'new' : 'unsure';
      const own = /^(unchanged( since 2021)?|changed|unknown)$/i.test(f.current) ? '' : `<p>${en(note(f.current))}</p>`;
      const dates = list.length ? `<p>${t('start.title', { date: day(list.map((x) => x.checked).sort()[0], 'start.title') })}</p><ul>${list.map((x) => `<li>${started(x)}${source(x)}</li>`).join('')}</ul>` : '';
      return `<p><strong class="answer" data-state="${state}">${idle ? `${t('start.not')}.` : t(`finding.answer.${answer}`)}</strong> ${t(`finding.now.${idle ? 'new' : state}`)}</p>${dates || own ? `<div class="aside">${own}${dates}</div>` : ''}`;
    };

    // One column, the same on the finding's own page and in the box that opens over the list.
    const detail = (f, chart = '') => {
      const own = (k) => { const x = field(f, k); return x.attr || code === 'en' ? { ...x, text: sentence(x.text) } : x; };
      const summary = own('summary'), example = own('example'), caveat = own('caveat'), conditions = translated[code]?.[f.id]?.assumptions;
      const parts = [...sentences.segment(summary.text)].map((x) => x.segment), rest = parts.slice(2).join('').trim();
      const part = (key, body, small) => `<section class="part"${key === 'finding.words' ? ' id="words"' : ''}><h2>${t(key)}</h2>${small ? `<p class="note">${t(small)}</p>` : ''}<div>${body}</div></section>`;
      const drawn = `Hero_${f.id.replace(/-/g, '_')}`, files = [f.lean, slides.some((x) => x.f === f) && lean[drawn] && drawn].filter(Boolean);
      const code_ = files.length ? `<details class="code"><summary>${t('finding.code')}</summary>${files.map((n, i) => `${i ? `<p>${t('finding.proof.slide')}</p>` : ''}${leanFile(n)}`).join('')}</details>` : `<p>${t('finding.proof.none')}</p>`;
      return `<div class="detail">${el('p', { ...summary, text: parts.slice(0, 2).join('').trim() }, 'lede')}${rest ? el('p', { ...summary, text: rest }) : ''}${chart}
${f.provisions?.length ? part('finding.words', quotes(f), 'finding.words.note') : ''}
${example.text ? part('finding.numbers', el('p', example)) : ''}
${f.assumptions?.length ? part('finding.conditions', `<ul>${(conditions ?? f.assumptions).map((a) => `<li>${conditions ? esc(sgd(a)) : en(sentence(a))}</li>`).join('')}</ul>`, 'finding.conditions.note') : ''}
${caveat.text ? part('finding.caveat', el('p', caveat)) : ''}
${f.current ? part('finding.now', stillLaw(f)) : ''}
${part('finding.theorems', `${f.theorems?.length ? theorems(f) : ''}${code_}`, f.theorems?.length ? 'finding.theorems.note' : '')}
<p class="report">${report(f)}</p>
</div>`;
    };

    // Why a target is missing. A reason with no string of its own is shown as the data has it.
    const short = (r) => { const key = `short.${slug(r)}`; return ui.en[key] ? t(key) : en(r); };
    // What happened to the target of a fault, read from our note on it.
    const fate = (b) => (/\b(repealed|deleted)\b/i.test(b.note) ? 'repealed' : /\b(split|renumbered|moved)\b/i.test(b.note) ? 'moved' : 'absent');
    const reason = (r) => { const key = `reason.${slug(r)}`; return ui.en[key] ? t(key) : en(r); };
    // One missing target. Faults are red; targets with an explanation are not.
    const missingList = (list, known) => `<ul class="broken">${list.map((b) => `<li><p><span>${t('refs.where')} <strong>${/^\d/.test(b.at ?? '') ? t('where.section', { n: b.at }) : where(b.where)}</strong></span> <span>${t('refs.points')} <strong class="${known ? 'known' : 'lost'}"${enAttr}>${esc(target(b.cites))}</strong></span></p>${known ? `<p>${reason(b.reason)}</p>` : b.note ? `<p>${en(b.note.replace(/; finding [\w-]+$/, ''))}</p>` : ''}${b.quote ? `<blockquote lang="en">${esc(b.quote)}</blockquote>` : ''}</li>`).join('')}</ul>`;
    const brokenList = (list) => missingList(list, false);

    // ---- home ----------------------------------------------------------------------------------
    const card = (x, id) => (x?.diagram?.states ? `<div class="figure">${diagramCard(x.diagram, words, id)}${x.compare ? `<div class="nojs figure">${compareCard(x.compare, words)}</div>` : ''}</div>` : x?.chart ? chartCard(x.chart, words, id) : x?.compare ? compareCard(x.compare, words) : '');
    // The drawing, and for a reader without JavaScript the two sides of the line in words.
    const stageHtml = (x, i) => {
      if (!sceneOf(x.finding) || !(x.diagram?.states || x.chart?.scenarios[0].drop)) return '';
      return `<div class="figure">${stageCard(x.finding, x, words, `stage${i + 1}`)}</div>`;
    };
    const slideHtml = (x, i) => {
      const { f } = x, number = pick(x.number), after = pick(x.after), title = field(f, 'title');
      const headline = number.text
        ? `<h2 class="headline">${[el('span', pick(x.sentence)), el('strong', number), after.text ? el('span', after) : ''].join(code.startsWith('zh') ? '' : ' ')}</h2>`
        : `<h2 class="headline"${title.attr}>${esc(title.text)}</h2>`;
      return `<div class="slide${i ? '' : ' on'}">
<div class="what">${fromLink(f)}${headline}</div>
<div class="more"><p><a class="go" href="${findingUrl(f)}"${opens(f)}>${t(f.lean ? 'hero.link' : 'hero.link.words')}</a></p></div>
${stageHtml(x, i) || card(x, `chart${i + 1}`) || `<div class="card"><h3>${t('hero.words')}</h3><div class="quotes">${quotes(f, 2)}</div></div>`}
</div>`;
    };
    const icon = (d, cls = '') => `<svg viewBox="0 0 24 24" width="24" height="24" aria-hidden="true"${cls && ` class="${cls}"`}><path d="${d}"/></svg>`;
    const heroHtml = (totals) => {
      const lead = findings.length
        ? `<h1>${t('home.title')}</h1><p class="how">${t('home.how')}</p>`
        : `<h1>${t('hero.empty.title')}</h1><p class="lede">${t('hero.empty.text')}</p>`;
      const intro = `<div class="wrap intro">${lead}</div>
${totals}`;
      if (!slides.length) return intro;
      if (slides.length === 1) return `${intro}<section class="hero wrap">${slideHtml(slides[0], 0)}</section>`;
      return `${intro}
<section class="hero wrap" id="hero" data-every="10000" data-hold="30000" aria-labelledby="hero-label"><span class="vh" id="hero-label">${t('hero.label')}</span>
<div class="slides">${slides.map(slideHtml).join('\n')}</div>
<div class="six js"><div class="six-top"><h2 id="six-label">${t('tile.title', { n: code === 'en' ? ['', '', 'Two', 'Three', 'Four', 'Five', 'Six'][slides.length] ?? slides.length : slides.length })}</h2></div>
<div class="jump" role="group" aria-labelledby="six-label">${slides.map((x, i) => `<button type="button"${i ? '' : ' aria-current="true"'}>${tile(x, { ...words, title: el('span', field(x.f, 'title')) })}</button>`).join('')}</div></div>
<p class="vh" role="status" id="hero-status"></p>
<div class="others nojs"><p>${t('hero.others')}</p><ul>${slides.slice(1).map(({ f }) => `<li><a href="${findingUrl(f)}"${field(f, 'title').attr}>${esc(field(f, 'title').text)}</a></li>`).join('')}</ul></div>
</section>`;
    };

    const total = (key, n, href, ready) => `<li><a href="#${href}"><strong>${ready ? num(n) : '–'}</strong> <span>${t(`totals.${key}`)}</span>${ready ? '' : ` <span class="vh">${t('totals.pending')}</span>`}</a></li>`;

    const kinds = [...new Set([...KINDS, ...findings.map((f) => f.kind)])].filter((k) => findings.some((f) => f.kind === k));
    const chip = (group, value, label, count, on = value === '') => `<button type="button" data-${group}="${esc(value)}" aria-pressed="${on}">${label}${count == null ? '' : ` <span>${num(count)}</span>`}</button>`;
    const search = (id, key) => `<p class="search js"><label class="vh" for="${id}">${t(key)}</label><input id="${id}" type="search" autocomplete="off" placeholder="${esc(raw(key))}"></p>`;
    const badge = (html, red) => `<span class="tag${red ? ' red' : ''}">${html}</span>`;

    const row = (f) => `<li data-kind="${esc(f.kind)}" data-key="${slug(f.id)}"><a class="row" href="${findingUrl(f)}"${opens(f)}>${badge(kindName(f.kind))}${el('strong', field(f, 'title'))}<span class="from">${from(f)}</span></a>${el('p', field(f, 'summary')).replace('<p', '<p hidden')}</li>`;
    // The end of every list: a button for the rest, and a line for when nothing matches.
    const listEnd = (n, none) => `${n > FIRST ? `<p class="js more"><button type="button" class="btn" data-more>${t('findings.more', { n: `<span>${num(n)}</span>` }).replace('&lt;span&gt;', '<span>').replace('&lt;/span&gt;', '</span>')}</button></p>` : ''}
<p class="none" data-none role="status" hidden>${t(none)}</p>`;

    const findingsHtml = `<section id="findings" class="block wrap${findings.length ? ` list" data-first="${FIRST}` : ''}">
<div class="titled"><h2>${findings.length ? t('findings.full', { n: num(findings.length) }) : t('nav.findings')}</h2>${findings.length ? search('find', 'findings.search') : ''}</div><p class="lede">${t('findings.intro')}</p>
${!findings.length ? `<p class="none">${t('findings.empty')}</p>` : `<div class="bar js"><div class="chips" role="group" aria-labelledby="kind-label"><span class="vh" id="kind-label">${t('findings.filter')}</span>${chip('kind', '', t('filter.all'), findings.length)}${kinds.map((k) => chip('kind', k, kindName(k), findings.filter((f) => f.kind === k).length)).join('')}</div></div>
<ul class="rows" id="rows">${findings.map(row).join('\n')}</ul>
${listEnd(findings.length, 'findings.none')}`}
</section>`;

    const reasons = Object.entries(acts.flatMap((a) => a.explained ?? []).reduce((n, b) => ({ ...n, [b.reason]: (n[b.reason] ?? 0) + 1 }), {})).sort((a, b) => b[1] - a[1]);
    const faulty = acts.filter(broken).length;
    // One row for each missing target. Faults have a red tag that says what happened to it; the rest say why it is no fault.
    const refRow = (a, b) => {
      const known = b.reason !== 'fault', place = /^\d/.test(b.at ?? '') ? `section ${b.at}` : b.where.replace(/^(\w+)-0*(\d+)([a-z]*)$/, (_, w, n, x) => `${w} ${n}${x.toUpperCase()}`).replace(/^s(?=chedule)/, 'S');
      const why = (b.note ?? '').replace(/; finding [\w-]+$/, '');
      return `<li data-kind="${known ? slug(b.reason) : 'fault'}"><a class="row" href="${base}acts/${a.id}/" data-open>${known ? badge(short(b.reason)) : badge(t(`refs.${fate(b)}`), true)}<strong${enAttr}>${esc(a.name)}, ${esc(glue(place))}</strong><span class="at"${enAttr}><span aria-hidden="true">→ </span>${esc(glue(target(b.cites)))}</span></a>
<div class="about" hidden><p>${t('refs.points')} <strong${enAttr}>${esc(glue(target(b.cites)))}</strong></p>${known ? `<p>${reason(b.reason)}.</p>` : ''}${why ? `<p>${en(note(why))}</p>` : ''}${b.quote ? `<blockquote lang="en">${esc(b.quote)}</blockquote>` : ''}<p>${actLink(a.id, a.name)}</p></div></li>`;
    };
    const faults = acts.flatMap((a) => (a.broken ?? []).map((b) => refRow(a, b)));
    const explained = acts.flatMap((a) => (a.explained ?? []).map((b) => refRow(a, b)));
    const refsText = `<p class="lede"><strong>${t('refs.count', { broken: num(totals.broken), total: num(totals.refs), acts: num(faulty) })}</strong> ${t('refs.caution')}</p>
${totals.explained ? `<p class="lede">${t('refs.rest.text', { n: num(totals.explained) })} ${totals.outside || totals.unclear ? t('refs.skipped.text', { outside: num(totals.outside), unclear: num(totals.unclear) }) : ''}</p>` : ''}`;
    const refsHtml = `<section id="references" class="block wrap">
<h2>${t('nav.references')}</h2>
${!acts.length ? `<p class="none">${t('refs.empty')}</p>` : `${refsText}
<div class="list" data-first="${FIRST}"${explained.length ? ` data-rest="${base}references/"` : ''}><div class="bar js"><div class="chips" role="group" aria-labelledby="reason-label"><span class="vh" id="reason-label">${t('refs.filter')}</span>${chip('kind', 'fault', t('refs.faults'), faults.length, true)}${reasons.map(([r, n]) => chip('kind', slug(r), short(r), n)).join('')}</div>${search('find-ref', 'refs.search')}</div>
${faults.length ? '' : `<p class="none">${t('refs.clean')}</p>`}<ul class="rows" id="refs">${faults.join('\n')}</ul>
${listEnd(FIRST + 1, 'refs.none')}</div>
${explained.length ? `<p class="nojs"><a href="${base}references/">${t('refs.all')}</a></p>` : ''}`}
</section>`;
    if (acts.length) page('references/', {
      title: raw('refs.all'), titleAttr: la('refs.all'), desc: raw('refs.count', { broken: num(totals.broken), total: num(totals.refs), acts: num(faulty) }), descAttr: la('refs.count'), facts: [crumbs([raw('refs.all'), 'references/'])],
      body: `<article class="sheet wrap"><p><a href="${base}#references">${t('nav.references')}</a></p><header><h1>${t('refs.all')}</h1>${refsText}</header>
<h2 class="vh">${t('refs.faults')}</h2><ul class="rows">${faults.join('\n')}</ul>
<h2 class="mid">${t('refs.rest')}</h2><ul class="rows" id="rest">${explained.join('\n')}</ul></article>`,
    });

    const COLS = ['sections', 'refs', 'findings'];
    const topics = TOPICS.filter((x) => acts.some((a) => topicsOf(a.id).includes(x)));
    const actRow = (a) => {
      const v = [a.sections ?? 0, a.refs ?? 0, findingsOf.get(a.id)?.length ?? 0];
      return `<tr data-t="${topicsOf(a.id).join(' ')}"><th scope="row"><a href="${base}acts/${a.id}/"${enAttr}>${esc(a.name)}</a></th>${v.map((n) => `<td${n ? '' : ' class="z"'}>${num(n)}</td>`).join('')}</tr>`;
    };
    const actsHtml = `<section id="coverage" class="block wrap">
<h2>${t('nav.coverage')}</h2><p class="lede">${t('acts.intro')}</p>
${!acts.length ? `<p class="none">${t('acts.empty')}</p>` : `<div class="bar js"><div class="chips" role="group" aria-labelledby="topic-label"><span class="vh" id="topic-label">${t('acts.filter')}</span>${chip('topic', '', t('filter.all'))}${topics.map((x) => chip('topic', x, t(`topic.${x}`))).join('')}</div>${search('look', 'acts.search')}
${pickerHtml('sort', 'acts.sort', t('acts.name'), ['name', ...COLS].map((c, i) => `<li><button type="button" data-sort="${c}"${i ? '' : ' aria-current="true"'}>${t(`acts.${c}`)}</button></li>`).join(''))}</div>
<table id="table" data-size="${PAGE}" data-show="findings"><thead><tr>${['name', ...COLS].map((c) => `<th scope="col"${c === 'name' ? ' aria-sort="ascending"' : ''}><button type="button" data-col="${c}">${t(`acts.${c}`)}</button></th>`).join('')}</tr></thead>
<tbody>${acts.map(actRow).join('\n')}</tbody></table>
<p class="none" id="acts-none" hidden>${t('acts.none')}</p>
<div class="pager js"><button type="button" id="prev" disabled><span class="vh">${t('acts.previous')}</span>${icon('M19 12H5M11 6l-6 6 6 6')}</button><span id="acts-page" role="status">1 / ${Math.ceil(acts.length / PAGE)} (${num(acts.length)})</span><button type="button" id="next"${acts.length > PAGE ? '' : ' disabled'}><span class="vh">${t('acts.next')}</span>${icon('M5 12h14M13 6l6 6-6 6')}</button></div>`}
</section>`;

    const downloadLinks = Object.entries(downloads).map(([k, href]) => `<li><a href="${href}" download>${t(`method.data.${k}`)}</a></li>`).join('');
    const answer = (title, body, open) => `<li><details${open ? ' open' : ''}><summary><strong>${t(title)}</strong></summary><div class="open">${body}</div></details></li>`;
    const para = (key, vars) => `<p>${t(key, vars)}</p>`;
    const methodHtml = `<section id="method" class="block wrap">
<h2>${t('nav.method')}</h2><p class="lede">${t('method.lede')}</p>
<ul class="rows">${answer('method.title', `${para('method.intro')}${example}<p>${t('lean.law')}</p>`, true)}
${answer('method.which', para('method.which.text'))}
${answer('method.refs', `${para('method.refs.text')}${totals.theorems ? para('method.refs.separate', { n: num(totals.theorems) }) : ''}`)}
${answer('method.rules', `${para('method.rules.text')}${findings.length && acts.length ? `<p>${t('method.rules.scope', { acts: num(acts.length), proved: num(findings.filter((f) => f.lean).length) })}</p>` : ''}<p>${t('method.score')} <a href="${REPO}/tree/main/findings">${t('method.score.link')}</a></p>`)}
${answer('method.open', para('method.open.text'))}
${answer('method.check', `<ol><li>${t('method.check.1')}<pre tabindex="0"><code>curl -sSf https://elan.lean-lang.org/elan-init.sh | sh</code></pre></li><li>${t('method.check.2')}<pre tabindex="0"><code>git clone ${REPO}.git
cd singapore-law-lean</code></pre></li><li>${t('method.check.3')}<pre tabindex="0"><code>./check.sh cases/*.lean</code></pre></li></ol>`)}
${answer('method.data', `${para('method.data.text')}${downloadLinks ? `<ul>${downloadLinks}</ul>` : para('method.data.none')}<p>${t('method.sources')}:</p><ul><li><a href="https://www.egazette.gov.sg">${t('source.egazette')}</a></li><li><a href="https://github.com/lexifina/singapore-law">${t('source.collection')}</a></li><li><a href="https://lean-lang.org">${t('source.lean')}</a></li></ul>`)}</ul>
</section>`;

    page('', {
      title: raw('site.name'), head: `${raw('site.name')}: ${raw('home.title')}`, titleAttr: la('site.name'), desc: raw('site.description'), descAttr: la('site.description'), cls: 'home',
      modified: Object.values(dates).map((d) => d.modified).sort().at(-1),
      facts: downloads.findings ? [{ '@type': 'Dataset', name: raw('site.name'), description: raw('site.description'), url: url(''), inLanguage: tag, isAccessibleForFree: true, license: `${REPO}/blob/main/LICENSE`, sameAs: REPO, creator: { '@id': `${SITE}/#author` }, spatialCoverage: 'Singapore', distribution: Object.values(downloads).map((d) => ({ '@type': 'DataDownload', encodingFormat: 'application/json', contentUrl: `${SITE}${d}` })) }] : [], stage: slides.some((x) => sceneOf(x.finding)),
      body: `${heroHtml(`<ul class="totals wrap" aria-label="${esc(raw('totals.label'))}"${la('totals.label')}>${total('acts', acts.length, 'coverage', acts.length)}${total('sections', totals.sections, 'coverage', acts.length)}${total('refs', totals.refs - totals.outside - totals.unclear, 'references', acts.length)}${total('findings', findings.length, 'findings', findings.length)}${total('theorems', totals.theorems, 'method', findings.length)}</ul>`)}
${findingsHtml}
${refsHtml}
${actsHtml}
${methodHtml}`,
    });

    // A Lean file: its place on GitHub, then the file itself.
    const leanFile = (name) => `<p><a href="${REPO}/blob/main/cases/${esc(name)}.lean">${t('finding.proof.file')}</a> <code>cases/${esc(name)}.lean</code></p>${lean[name] ? `<pre class="lean" lang="en" tabindex="0"><code>${leanHtml(lean[name])}</code></pre>` : ''}`;

    // ---- findings ------------------------------------------------------------------------------
    findings.forEach((f, i) => {
      const title = field(f, 'title'), summary = field(f, 'summary');
      const prev = findings[i - 1], next = findings[i + 1];
      const step = (g, key) => (g ? `<a href="${findingUrl(g)}"><span>${t(key)}</span> ${el('strong', field(g, 'title'))}</a>` : '<span></span>');
      page(`findings/${slug(f.id)}/`, {
        title: title.text, titleAttr: title.attr, desc: summary.text, descAttr: summary.attr, type: 'article', modified: dates[f.id]?.modified,
        facts: [crumbs([raw('nav.findings'), '#findings'], [title.text, `findings/${slug(f.id)}/`]), { '@type': 'Article', headline: title.text, description: brief(summary.text), url: url(`findings/${slug(f.id)}/`), inLanguage: title.attr ? 'en' : tag, isPartOf: { '@id': `${SITE}/#site` }, author: { '@id': `${SITE}/#author` }, ...(assets['share.png'] ? { image: `${SITE}${assets['share.png']}` } : {}), ...(dates[f.id] ? { datePublished: dates[f.id].published, dateModified: dates[f.id].modified } : {}), about: [...new Set((f.provisions ?? []).map((p) => cite(p.label).act).filter(Boolean))].map((name) => ({ '@type': 'Legislation', name })) }],
        body: `<article class="sheet reading wrap">
<p><a href="${base}#findings">${t('finding.back')}</a></p>
<header><p>${badge(kindName(f.kind))}</p>${fromLink(f)}${el('h1', title)}
<p class="js"><button type="button" id="copy"><span>${t('finding.copy')}</span><span hidden>${t('finding.copied')}</span></button></p></header>
${detail(f, card(slides.find((x) => x.f === f), 'chart'))}
<nav class="steps" aria-labelledby="steps-label"><span class="vh" id="steps-label">${t('nav.findings')}</span>${step(prev, 'finding.previous')}${step(next, 'finding.next')}</nav>
</article>`,
      });
    });

    // ---- Acts ----------------------------------------------------------------------------------
    for (const a of acts) {
      const list = findingsOf.get(a.id) ?? [], changed = changes(a.id);
      const facts = [['sections', a.sections ?? 0], ['refs', a.refs ?? 0], ['broken', broken(a)], ['findings', list.length]];
      page(`acts/${a.id}/`, {
        title: a.name, titleAttr: enAttr, facts: [crumbs([raw('nav.coverage'), '#coverage'], [a.name, `acts/${a.id}/`])],
        desc: [`${a.name}. ${facts.map(([k, n]) => `${raw(`acts.${k}`)}: ${num(n)}`).join(', ')}.`, ...list.slice(0, 2).map((f) => `${field(f, 'title').text}.`)].join(' '),
        body: `<article class="sheet wrap">
<p><a href="${base}#coverage">${t('act.back')}</a></p>
<header><h1${enAttr}>${esc(a.name)}</h1>${a.edition ? `<p class="lede">${t('act.edition', { edition: a.edition })}</p>` : ''}
<dl class="facts">${facts.map(([k, n]) => `<div><dt>${t(`acts.${k}`)}</dt><dd>${num(n)}</dd></div>`).join('')}</dl></header>
<section class="part"><h2>${t('act.findings')}</h2><div>${list.length ? `<ul class="links">${list.map((f) => `<li><a href="${findingUrl(f)}"${field(f, 'title').attr}>${esc(field(f, 'title').text)}</a> ${badge(kindName(f.kind))}</li>`).join('')}</ul>` : `<p>${t('act.findings.none')}</p>`}</div></section>
<section class="part" id="broken"><h2>${t('act.broken')}</h2><div>${broken(a) ? `<p class="note">${t('refs.caution')}</p>${brokenList(a.broken)}` : `<p>${t('act.broken.none')}</p>`}</div></section>
${a.explained?.length ? `<section class="part"><h2>${t('act.explained')}</h2><div>${missingList(a.explained, true)}</div></section>` : ''}
<section class="part"><h2>${t('act.changed')}</h2><div>${!amendments ? `<p>${t('act.changed.pending')}</p>` : changed.length ? `<ul class="links">${changed.map((c) => `<li><strong${enAttr}>${esc(c.name)}</strong>${c.repeals ? ` <span>${t('act.changed.repeals')}</span>` : ''}${c.sections?.length ? `<br>${t('act.changed.sections')}: ${esc(c.sections.join(', '))}` : ''}</li>`).join('')}</ul>` : `<p>${t('act.changed.none')}</p>`}</div></section>
${a.lean ? `<p><a href="${REPO}/blob/main/${esc(a.lean)}">${t('act.lean')}</a></p>` : ''}
</article>`,
      });
    }

    page('404', {
      title: raw('404.title'), titleAttr: la('404.title'), desc: raw('404.text'), descAttr: la('404.text'), index: false,
      body: `<article class="sheet wrap"><header><h1>${t('404.title')}</h1><p class="lede">${t('404.text')}</p><p><a class="go" href="${base}">${t('404.home')}</a></p></header></article>`,
    });
  }
  return { pages, urls };
}
