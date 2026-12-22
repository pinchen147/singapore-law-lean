// Turns the data into HTML. Pure: no file access here.
import { TOPICS, topicsOf } from './topics.mjs';
import { chartCard, compareCard } from './chart.mjs';
import { diagramCard } from './diagram.mjs';
import { startOf } from './start.mjs';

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
const MARK = '<svg viewBox="4 0 16 24" width="24" height="36" aria-hidden="true" class="mark"><circle cx="12" cy="12" r="4.4"/><path d="M16.3 5.7A4.35 3.9 0 0 0 7.65 5.7C7.65 7.2 8.3 8.2 9.3 8.700"/><path transform="rotate(180 12 12)" d="M16.3 5.7A4.35 3.9 0 0 0 7.65 5.7C7.65 7.2 8.3 8.2 9.3 8.700"/><path class="qed" d="M10.5 10.5h3v3h-3z"/></svg>';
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
  if (/^(changed( since 2021)?: )?(new|created|enacted)\b/i.test(current)) return /No start date is given|; start date not in|start date of Part|date to be notified/i.test(current) ? 'waiting' : 'new';
  if (/^unchanged\b/i.test(current) || /^changed since 2021, but not on\b/i.test(current)) return 'same';
  return !/, in force \d/i.test(current) && /start date[^.]*\bnot in\b|date set by Gazette notice, which is not in/i.test(current) ? 'later' : 'changed';
}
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
  const { sample, ui, translated, assets, downloads, amendments, lean, theorems, hero, starts = {} } = data;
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
      return { ...x, name, quoted: own.length > 0, start: startOf(x, f.id, own.map((p) => +(/^section-0*(\d+)/.exec(p.file)?.[1] ?? 0)).filter(Boolean)) };
    });
    let state = f.current ? stateOf(f.current) : '';
    const main = list.some((x) => x.quoted) ? list.filter((x) => x.quoted) : list;
    if (main.length && state !== 'same' && state !== 'unknown') {
      const fresh = state === 'new' || state === 'waiting';
      if (main.every((x) => ['on', 'in'].includes(x.start))) state = fresh ? 'new' : 'changed';
      else if (main.some((x) => ['out', 'not', 'none'].includes(x.start))) state = fresh ? 'waiting' : main.some((x) => ['on', 'in'].includes(x.start)) ? 'changed' : 'later';
      else if (state === 'later' && main.some((x) => ['on', 'in'].includes(x.start))) state = 'changed';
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
    const plate = (f) => { const p = f.provisions?.[0]; if (!p) return ''; const c = cite(p.label); return `<p class="cite"${enAttr}>${esc([c.act, c.place.replace(/, before .*$/, '')].filter(Boolean).join(', '))}</p>`; };

    // One menu for the whole site: a summary, and a list of links or buttons. app.js adds the arrow keys.
    const pickerHtml = (cls, label, now, items) => `<details class="menu ${cls}"><summary><span class="label${cls === 'lang' ? ' vh' : ''}">${t(label)}: </span><span class="now">${now}</span></summary><ul>${items}</ul></details>`;

    // "What is Lean?": the letter rule in three steps. Its answers are the theorems of cases/Explainer_Letters.lean.
    const explain = {
      words: `<p class="pair"><q lang="en"><b class="one">letters not exceeding 3 in number</b> … <b class="two">without hire, reward or other profit</b></q><code lang="en"><b class="one">letters ≤ 3</b> <span>and</span> <b class="two">paid = false</b></code></p>`,
      file: `<a href="${REPO}/blob/main/cases/Explainer_Letters.lean">${t('lean.file')}</a>`,
    };
    const NUMBERS = [1, 2, 3, 4, 5, 6, 7, 8];
    const leanDialog = `<dialog id="lean" aria-labelledby="lean-title"><div class="inside">
<header><h2 id="lean-title">${t('nav.lean')}</h2><button type="button" class="x"><svg viewBox="0 0 24 24" width="24" height="24" aria-hidden="true"><path d="M5 5l14 14M19 5L5 19"/></svg><span class="vh">${t('lean.close')}</span></button></header>
<div class="body"><p>${t('lean.intro')}</p>
<ol><li><p>${t('lean.1')}</p>${explain.words}</li>
<li><p id="lean-try">${t('lean.2')}</p>
<div class="line" role="group" aria-labelledby="lean-try">${NUMBERS.map((n) => `<button type="button" data-n="${n}" aria-pressed="false">${n}</button>`).join('')}<span class="stroke" aria-hidden="true"></span></div>
<p class="answer" role="status"></p>
<p class="acts"><button type="button" class="btn" data-lean="all">${t('lean.prove')}</button> <button type="button" class="btn" data-lean="false">${t('lean.claim')}</button></p>
<template data-say="yes">${t('lean.yes')}</template><template data-say="no">${t('lean.no')}</template><template data-say="all">${t('lean.all')}</template><template data-say="false">${t('lean.refused')}</template></li>
<li><p>${t('lean.3')} ${explain.file}</p></li></ol></div>
</div></dialog>`;

    const page = (rel, { title, titleAttr = '', desc, descAttr = '', body, cls = '', index = true }) => {
      const full = rel === '' ? title : `${title} | ${raw('site.name')}`;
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
<meta property="og:type" content="website">
<meta property="og:site_name" content="${esc(raw('site.name'))}">
<meta property="og:title" content="${esc(title)}">
<meta property="og:description" content="${esc(desc)}">
${assets['share.png'] ? `<meta property="og:image" content="${SITE}${assets['share.png']}">\n<meta name="twitter:card" content="summary_large_image">` : '<meta name="twitter:card" content="summary">'}
<link rel="icon" href="${assets['mark.svg']}" type="image/svg+xml">
<link rel="preload" href="${assets['anek-latin.woff2']}" as="font" type="font/woff2" crossorigin>
${['serif-bold.woff2', 'serif-regular.woff2'].map((f) => `<link rel="preload" href="${assets[f]}" as="font" type="font/woff2" crossorigin>`).join('\n')}
${code === 'ta' ? `<link rel="preload" href="${assets['anek-tamil.woff2']}" as="font" type="font/woff2" crossorigin>\n` : ''}<link rel="stylesheet" href="${assets['style.css']}">
<script src="${assets['app.js']}" type="module"></script>
</head>
<body${cls && ` class="${cls}"`}>
<a class="skip" href="#main">${t('skip')}</a>
${sample ? `<aside class="sample"><strong>SAMPLE</strong> ${t('sample.banner')}</aside>` : ''}
<header class="top wrap">
<a class="brand" href="${base}">${MARK}<span${la('site.name')}>${esc(raw('site.name'))}</span></a>
<nav aria-labelledby="nav-label"><span class="vh" id="nav-label">${t('nav.label')}</span>
<button type="button" id="what" class="js" aria-haspopup="dialog">${t('nav.lean')}</button><a class="nojs" href="${base}#method">${t('nav.lean')}</a>
<a class="gh" href="${REPO}">${GITHUB}<span lang="en">GitHub</span></a>
${pickerHtml('lang', 'lang.label', here.name, LANGS.map((l) => `<li><a href="${href(l)}" lang="${l.tag}" hreflang="${l.tag}"${l.code === code ? ' aria-current="true"' : ''}>${l.name}</a></li>`).join(''))}
</nav>
</header>
<main id="main" tabindex="-1">
${body}
</main>
<footer class="wrap">
<p>${t('footer.copyright')} ${t('footer.gazette')}</p>
<p>${t('footer.independent')} ${t('footer.advice')}</p>
<p><a href="https://www.egazette.gov.sg">egazette.gov.sg</a> <a href="${REPO}">github.com/pinchen147/singapore-law-lean</a></p>
</footer>
${leanDialog}
</body>
</html>
`;
      pages.push([`${base.slice(1)}${rel === '404' ? '404.html' : `${rel}index.html`}`, html]);
      if (index) urls.push(base + rel);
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
    const source = (x) => (!x.source ? '' : x.source_kind === 'official' ? ` <a href="${esc(x.source)}">${t('start.source', { host: new URL(x.source).hostname.replace(/^www\./, '') })}</a>` : ` <span class="soft">${t('start.unopened')}</span>`);
    const started = (x) => `${en(x.name)}: <strong>${t(`start.${x.start}`, { date: x.date ? day(x.date, `start.${x.start}`) : '' })}</strong>`;
    const status = (f) => {
      const { state, top } = law.get(f);
      return state ? `<div class="state${state === 'same' ? '' : ' warn'}"><p>${t('finding.now')} <strong>${t(`finding.state.${state}`)}</strong></p>${top.map((x) => `<p class="start ${x.start}">${started(x)}.${source(x)}</p>`).join('')}</div>` : '';
    };
    const stillLaw = (f) => {
      const { state, list } = law.get(f), stale = list.length && /start(s| date)|came into force|not in (our|the) (files|text)/i.test(f.current);
      const own = /^(unchanged( since 2021)?|changed|unknown)$/i.test(f.current) ? '' : `<p>${stale ? `${t('finding.now.before')} ` : ''}${en(f.current)}</p>`;
      return `<p>${t(`finding.now.${state}`)}</p>${list.length ? `<p>${t('start.title', { date: day(list[0].checked, 'start.title') })}</p><ul>${list.map((x) => `<li>${started(x)}.${x.sections ? ` ${en(x.sections.replace(/\.$/, ''))}.` : ''}${source(x)}</li>`).join('')}</ul>` : ''}${own}`;
    };

    const detail = (f, lead = '', chart = '') => {
      const example = field(f, 'example'), caveat = field(f, 'caveat');
      const conditions = translated[code]?.[f.id]?.assumptions;
      const part = (key, body, note) => `<section class="part"><h2>${t(key)}</h2>${note ? `<p class="note">${t(note)}</p>` : ''}<div>${body}</div></section>`;
      const given = f.assumptions?.length ? part('finding.conditions', `<ul>${(conditions ?? f.assumptions).map((a) => `<li>${conditions ? esc(sgd(a)) : en(a)}</li>`).join('')}</ul>`, 'finding.conditions.note') : '';
      // Left: what happens and when. Right: the words behind it. On a phone they follow one another.
      return `<div class="detail"><div>${lead && `<div class="lead">${lead}${chart}</div>`}
${example.text ? part('finding.numbers', el('p', example)) : ''}
${chart ? '' : given}
</div><div>
${chart ? given : ''}
${f.provisions?.length ? part('finding.words', quotes(f), 'finding.words.note') : ''}
${caveat.text ? part('finding.caveat', el('p', caveat)) : ''}
${f.current ? part('finding.now', stillLaw(f)) : ''}
</div>
${f.theorems?.length ? part('finding.theorems', theorems(f), 'finding.theorems.note') : ''}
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
    const card = (x, id, simple) => (x?.diagram?.states ? `<div class="figure">${diagramCard(x.diagram, words, id, simple)}${x.compare ? `<div class="nojs figure">${compareCard(x.compare, words)}</div>` : ''}</div>` : x?.chart ? chartCard(x.chart, words, id, simple) : x?.compare ? compareCard(x.compare, words) : '');
    const slideHtml = (x, i) => {
      const { f } = x, number = pick(x.number), after = pick(x.after), title = field(f, 'title');
      const headline = number.text
        ? `<h2 class="headline">${[el('span', pick(x.sentence)), el('strong', number), after.text ? el('span', after) : ''].join(code.startsWith('zh') ? '' : ' ')}</h2>`
        : `<h2 class="headline"${title.attr}>${esc(title.text)}</h2>`;
      const note = pick(x.diagram?.note ?? x.chart?.scenarios?.[0]?.note);
      // Choices that the simpler drawing leaves out, as they stand in it: "Who buys: A child".
      const fixed = (x.diagram?.choices ?? []).slice(1).map((c) => `<p>${el('span', pick(c.label))}: ${el('span', pick(c.options.find((o) => o.value === c.start).label))}</p>`).join('');
      return `<div class="slide${i ? '' : ' on'}">
<div class="what">${headline}</div>
<div class="more"><p><a class="go" href="${findingUrl(f)}">${t(f.lean ? 'hero.link' : 'hero.link.words')}</a></p><details class="when"><summary>${t('hero.when')}</summary>${el('p', x.explanation ? pick(x.explanation) : field(f, 'summary'))}${note.text ? el('p', note) : ''}${fixed}</details></div>
${card(x, `chart${i + 1}`, true) || `<div class="card"><h3>${t('hero.words')}</h3><div class="quotes">${quotes(f, 2)}</div></div>`}
</div>`;
    };
    const icon = (d, cls = '') => `<svg viewBox="0 0 24 24" width="24" height="24" aria-hidden="true"${cls && ` class="${cls}"`}><path d="${d}"/></svg>`;
    const shortName = (f) => { const key = `hero.short.${slug(f.id)}`; return ui.en[key] ? t(key) : el('span', field(f, 'title')); };
    const heroHtml = () => {
      const lead = findings.length
        ? `<h1>${t('home.title', { acts: num(acts.length), findings: num(findings.length), proved: num(findings.filter((f) => f.lean).length) })}</h1>`
        : `<h1>${t('hero.empty.title')}</h1><p class="lede">${t('hero.empty.text')}</p>`;
      if (!slides.length) return `<div class="wrap intro">${lead}</div>`;
      if (slides.length === 1) return `<div class="wrap intro">${lead}</div><section class="hero wrap">${slideHtml(slides[0], 0)}</section>`;
      return `<div class="wrap intro">${lead}</div>
<section class="hero wrap" id="hero" data-every="7000" aria-labelledby="hero-label"><span class="vh" id="hero-label">${t('hero.label')}</span>
<div class="jump js" role="group" aria-labelledby="jump-label"><span class="vh" id="jump-label">${t('hero.choose')}</span>${slides.map(({ f }, i) => `<button type="button"${i ? '' : ' aria-current="true"'}>${shortName(f)}</button>`).join('')}</div>
<div class="slides">${slides.map(slideHtml).join('\n')}</div>
<div class="controls js"><div class="dots" aria-hidden="true">${slides.map((_, i) => `<button type="button" tabindex="-1"${i ? '' : ' class="on"'}></button>`).join('')}</div>
<button type="button" id="hero-play"><span class="when-on">${icon('M8 5v14M16 5v14')} ${t('hero.pause')}</span><span class="when-off">${icon('M8 5l11 7-11 7z', 'solid')} ${t('hero.play')}</span></button></div>
<p class="vh" role="status" id="hero-status"></p>
<div class="others nojs"><p>${t('hero.others')}</p><ul>${slides.slice(1).map(({ f }) => `<li><a href="${findingUrl(f)}"${field(f, 'title').attr}>${esc(field(f, 'title').text)}</a></li>`).join('')}</ul></div>
</section>`;
    };

    const total = (key, n, href, ready) => `<li><a href="#${href}"><strong>${ready ? num(n) : '–'}</strong> <span>${t(`totals.${key}`)}</span>${ready ? '' : ` <span class="vh">${t('totals.pending')}</span>`}</a></li>`;

    const featured = (hero.featured ?? []).map((id) => findings.find((f) => f.id === id)).filter(Boolean);
    for (const f of findings) {
      if (featured.length >= 3) break;
      if (!slides.some((x) => x.f === f) && !featured.includes(f) && !featured.some((g) => g.kind === f.kind)) featured.push(f);
    }
    const kinds = [...new Set([...KINDS, ...findings.map((f) => f.kind)])].filter((k) => findings.some((f) => f.kind === k));
    const chip = (group, value, label, count, on = value === '') => `<button type="button" data-${group}="${esc(value)}" aria-pressed="${on}">${label}${count == null ? '' : ` <span>${num(count)}</span>`}</button>`;
    const search = (id, key) => `<p class="search"><label class="vh" for="${id}">${t(key)}</label><input id="${id}" type="search" autocomplete="off" placeholder="${esc(raw(key))}"></p>`;
    const badge = (html, red) => `<span class="tag${red ? ' red' : ''}">${html}</span>`;
    const placeOf = (f) => { const p = f.provisions?.[0]; if (!p) return ''; const c = cite(p.label); return `<span class="at"${enAttr}>${esc(glue([c.act, c.place.replace(/, before .*$/, '')].filter(Boolean).join(', ')))}</span>`; };

    const row = (f) => `<li data-kind="${esc(f.kind)}"><details data-src="${findingUrl(f)}"><summary>${badge(kindName(f.kind))}${el('strong', field(f, 'title'))}${placeOf(f)}</summary>
<div class="open">${el('p', field(f, 'summary'))}<div class="slot"></div><p><a href="${findingUrl(f)}">${t('findings.open')}</a></p></div></details></li>`;
    // The end of every list: a button for the rest, and a line for when nothing matches.
    const listEnd = (n, none) => `${n > FIRST ? `<p class="js more"><button type="button" class="btn" data-more>${t('findings.more', { n: `<span>${num(n)}</span>` }).replace('&lt;span&gt;', '<span>').replace('&lt;/span&gt;', '</span>')}</button></p>` : ''}
<p class="none" data-none role="status" hidden>${t(none)}</p>`;

    const findingsHtml = `<section id="findings" class="block wrap">
<h2>${t('nav.findings')}</h2><p class="lede">${t('findings.intro')}</p>
${!findings.length ? `<p class="none">${t('findings.empty')}</p>` : `<ul class="three">${featured.map((f) => `<li><h3${field(f, 'title').attr}>${esc(field(f, 'title').text)}</h3>${el('p', field(f, 'summary'))}<p><a href="${findingUrl(f)}">${t('findings.see')}<span class="vh">: ${esc(field(f, 'title').text)}</span></a></p></li>`).join('')}</ul>
<h3>${t('findings.all')}</h3>
<div class="list" data-first="${FIRST}"><div class="bar js"><div class="chips" role="group" aria-labelledby="kind-label"><span class="vh" id="kind-label">${t('findings.filter')}</span>${chip('kind', '', t('filter.all'), findings.length)}${kinds.map((k) => chip('kind', k, kindName(k), findings.filter((f) => f.kind === k).length)).join('')}</div>${search('find', 'findings.search')}</div>
<ul class="rows" id="rows">${findings.map(row).join('\n')}</ul>
${listEnd(findings.length, 'findings.none')}</div>
<template id="loading">${t('findings.loading')}</template><template id="failed">${t('findings.failed')}</template>`}
</section>`;

    const reasons = Object.entries(acts.flatMap((a) => a.explained ?? []).reduce((n, b) => ({ ...n, [b.reason]: (n[b.reason] ?? 0) + 1 }), {})).sort((a, b) => b[1] - a[1]);
    const faulty = acts.filter(broken).length;
    // One row for each missing target. Faults have a red tag that says what happened to it; the rest say why it is no fault.
    const refRow = (a, b) => {
      const known = b.reason !== 'fault', place = /^\d/.test(b.at ?? '') ? `section ${b.at}` : b.where.replace(/^(\w+)-0*(\d+)([a-z]*)$/, (_, w, n, x) => `${w} ${n}${x.toUpperCase()}`).replace(/^s(?=chedule)/, 'S');
      const note = (b.note ?? '').replace(/; finding [\w-]+$/, '');
      return `<li data-kind="${known ? slug(b.reason) : 'fault'}"><details><summary>${known ? badge(short(b.reason)) : badge(t(`refs.${fate(b)}`), true)}<strong${enAttr}>${esc(a.name)}, ${esc(glue(place))}</strong><span class="at"${enAttr}><span aria-hidden="true">→ </span>${esc(glue(target(b.cites)))}</span></summary>
<div class="open">${known ? `<p>${reason(b.reason)}.</p>` : ''}${note ? `<p>${en(note.replace(/\.?$/, '.'))}</p>` : ''}${b.quote ? `<blockquote lang="en">${esc(b.quote)}</blockquote>` : ''}<p>${actLink(a.id, a.name)}</p></div></details></li>`;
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
      title: raw('refs.all'), titleAttr: la('refs.all'), desc: raw('site.description'), descAttr: la('site.description'),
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
<ul class="rows">${answer('method.title', `${para('method.intro')}<ol><li>${t('lean.1')}${explain.words}</li><li>${t('lean.no', { n: 4 })} ${t('lean.all')} ${t('lean.refused')}</li><li>${t('lean.3')}</li></ol><p>${explain.file}</p>`, true)}
${answer('method.which', para('method.which.text'))}
${answer('method.refs', `${para('method.refs.text')}${totals.theorems ? para('method.refs.separate', { n: num(totals.theorems) }) : ''}`)}
${answer('method.rules', `${para('method.rules.text')}<p>${t('method.score')} <a href="${REPO}/tree/main/findings">${t('method.score.link')}</a></p>`)}
${answer('method.open', para('method.open.text'))}
${answer('method.check', `<ol><li>${t('method.check.1')}<pre tabindex="0"><code>curl -sSf https://elan.lean-lang.org/elan-init.sh | sh</code></pre></li><li>${t('method.check.2')}<pre tabindex="0"><code>git clone ${REPO}.git
cd singapore-law-lean</code></pre></li><li>${t('method.check.3')}<pre tabindex="0"><code>./check.sh cases/*.lean</code></pre></li></ol>`)}
${answer('method.data', `${para('method.data.text')}${downloadLinks ? `<ul>${downloadLinks}</ul>` : para('method.data.none')}<p>${t('method.sources')}:</p><ul><li><a href="https://www.egazette.gov.sg">${t('source.egazette')}</a></li><li><a href="https://github.com/lexifina/singapore-law">${t('source.collection')}</a></li><li><a href="https://lean-lang.org">${t('source.lean')}</a></li></ul>`)}</ul>
</section>`;

    const sections = `<nav class="sections" aria-labelledby="sections-label"><div class="wrap"><span class="vh" id="sections-label">${t('nav.sections')}</span>${['findings', 'references', 'coverage', 'method'].map((k) => `<a href="#${k}">${t(`nav.${k}`)}</a>`).join('')}</div></nav>`;
    page('', {
      title: raw('site.name'), titleAttr: la('site.name'), desc: raw('site.description'), descAttr: la('site.description'), cls: 'home',
      body: `${heroHtml()}
<ul class="totals wrap" aria-label="${esc(raw('totals.label'))}"${la('totals.label')}>${total('acts', acts.length, 'coverage', acts.length)}${total('sections', totals.sections, 'coverage', acts.length)}${total('refs', totals.refs, 'references', acts.length)}${total('findings', findings.length, 'findings', findings.length)}${total('theorems', totals.theorems, 'method', findings.length)}</ul>
${sections}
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
        title: title.text, titleAttr: title.attr, desc: summary.text, descAttr: summary.attr,
        body: `<article class="sheet wrap">
<p><a href="${base}#findings">${t('finding.back')}</a></p>
<header><p>${badge(kindName(f.kind))}</p>${el('h1', title)}${plate(f)}${status(f)}</header>
${detail(f, `${el('p', summary, 'lede')}
<p class="js"><button type="button" id="copy"><span>${t('finding.copy')}</span><span hidden>${t('finding.copied')}</span></button></p>`, card(slides.find((x) => x.f === f), 'chart'))}
<section class="part" id="proof"><h2>${t('finding.proof')}</h2><div>${f.lean ? leanFile(f.lean) : `<p>${t('finding.proof.none')}</p>`}${slides.some((x) => x.f === f) && lean[`Hero_${f.id.replace(/-/g, '_')}`] ? `<p>${t('finding.proof.slide')}</p>${leanFile(`Hero_${f.id.replace(/-/g, '_')}`)}` : ''}</div></section>
<nav class="steps" aria-labelledby="steps-label"><span class="vh" id="steps-label">${t('nav.findings')}</span>${step(prev, 'finding.previous')}${step(next, 'finding.next')}</nav>
</article>`,
      });
    });

    // ---- Acts ----------------------------------------------------------------------------------
    for (const a of acts) {
      const list = findingsOf.get(a.id) ?? [], changed = changes(a.id);
      const facts = [['sections', a.sections ?? 0], ['refs', a.refs ?? 0], ['broken', broken(a)], ['findings', list.length]];
      page(`acts/${a.id}/`, {
        title: a.name, titleAttr: enAttr, desc: raw('site.description'), descAttr: la('site.description'),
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
