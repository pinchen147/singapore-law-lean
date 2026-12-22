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
// Our mark: the end wall of an HDB block with § where the block number goes, corridors beside it, one cut short.
const MARK = '<svg viewBox="0 0 40 40" width="38" height="38" aria-hidden="true"><path class="m1" d="M3 2h22v36H3zM27 2h10v4H27zM27 10h10v4H27zM27 26h10v4H27zM27 34h10v4H27z"/><path class="m2" d="M27 18h5v4h-5z"/><path class="m3" d="M17.9 12.3C17 8.6 10.2 8.7 10.2 12.7c0 4.2 8.3 4.6 8.3 9.2 0 2-1.6 3.2-3.2 3.5M10.1 27.7c.9 3.7 7.7 3.6 7.7-.4 0-4.2-8.3-4.6-8.3-9.2 0-2 1.6-3.2 3.2-3.5"/></svg>';
const KINDS = ['cliff', 'penalty', 'contradiction', 'gap', 'order', 'reference', 'oddity'];
const PAGE = 20, FIRST = 12; // Rows shown before paging, or before "Show all". style.css repeats both numbers.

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
    const plate = (f) => { const p = f.provisions?.[0]; if (!p) return ''; const c = cite(p.label); return `<span class="cite"${enAttr}><span class="plate">${esc(c.place.replace(/, before .*$/, ''))}</span> <span>${esc(c.act)}</span></span>`; };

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
<meta name="color-scheme" content="light dark">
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
${code === 'ta' ? `<link rel="preload" href="${assets['anek-tamil.woff2']}" as="font" type="font/woff2" crossorigin>\n` : ''}<link rel="stylesheet" href="${assets['style.css']}">
<script src="${assets['app.js']}" type="module"></script>
</head>
<body${cls && ` class="${cls}"`}>
<a class="skip" href="#main">${t('skip')}</a>
${sample ? `<aside class="sample"><strong>SAMPLE</strong> ${t('sample.banner')}</aside>` : ''}
<header class="top wrap">
<a class="brand" href="${base}">${MARK}<span${la('site.name')}>${esc(raw('site.name'))}</span></a>
<nav aria-labelledby="nav-label"><span class="vh" id="nav-label">${t('nav.label')}</span>
<a href="${base}#findings">${t('nav.findings')}</a>
<a href="${base}#references">${t('nav.references')}</a>
<a href="${base}#acts">${t('nav.acts')}</a>
<a href="${base}#method">${t('nav.method')}</a>
<a href="${REPO}">${t('nav.source')}</a>
</nav>
<details class="lang"><summary><span class="vh">${t('lang.label')}: </span>${here.name}</summary>
<ul>${LANGS.map((l) => `<li><a href="${href(l)}" lang="${l.tag}" hreflang="${l.tag}"${l.code === code ? ' aria-current="true"' : ''}>${l.name}</a></li>`).join('')}</ul></details>
</header>
<main id="main" tabindex="-1">
${body}
</main>
<footer class="wrap">
<p>${t('footer.copyright')} ${t('footer.gazette')}</p>
<p>${t('footer.independent')} ${t('footer.advice')}</p>
<p><a href="https://www.egazette.gov.sg">egazette.gov.sg</a> <a href="${REPO}">github.com/pinchen147/singapore-law-lean</a></p>
</footer>
</body>
</html>
`;
      pages.push([`${base.slice(1)}${rel === '404' ? '404.html' : `${rel}index.html`}`, html]);
      if (index) urls.push(base + rel);
    };

    // ---- shared pieces -------------------------------------------------------------------------
    const quotes = (f, limit = Infinity) => (f.provisions ?? []).slice(0, limit).map((p) => {
      const c = cite(p.label);
      return `<figure class="law"><blockquote lang="en">${esc(p.quote)}</blockquote><figcaption><span class="plate"${enAttr}>${esc(c.place)}</span> ${c.act ? actLink(p.act, c.act) : ''}</figcaption></figure>`;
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
    const reason = (r) => { const key = `reason.${slug(r)}`; return ui.en[key] ? t(key) : en(r); };
    // One missing target. Faults are pink; targets with an explanation are not.
    const missingList = (list, known) => `<ul class="broken">${list.map((b) => `<li><p><span>${t('refs.where')} <strong>${/^\d/.test(b.at ?? '') ? t('where.section', { n: b.at }) : where(b.where)}</strong></span> <span>${t('refs.points')} <span class="plate ${known ? 'known' : 'lost'}"${enAttr}>${esc(target(b.cites))}</span></span></p>${known ? `<p>${reason(b.reason)}</p>` : b.note ? `<p>${en(b.note.replace(/; finding [\w-]+$/, ''))}</p>` : ''}${b.quote ? `<blockquote lang="en"${known ? ' class="known-quote"' : ''}>${esc(b.quote)}</blockquote>` : ''}</li>`).join('')}</ul>`;
    const brokenList = (list) => missingList(list, false);

    // ---- home ----------------------------------------------------------------------------------
    const card = (x, id) => (x?.diagram?.states ? `<div class="figure">${diagramCard(x.diagram, words, id)}${x.compare ? `<div class="nojs figure">${compareCard(x.compare, words)}</div>` : ''}</div>` : x?.chart ? chartCard(x.chart, words, id) : x?.compare ? compareCard(x.compare, words) : '');
    const slideHtml = (x, i) => {
      const { f } = x, number = pick(x.number), after = pick(x.after), title = field(f, 'title'), H = i ? 'h2' : 'h1';
      const headline = number.text
        ? `<${H} class="headline">${el('span', pick(x.sentence), 'say')} ${el('strong', number, `big${number.text.length > 9 ? ' long' : ''}`)} ${after.text ? el('span', after, 'say') : ''}</${H}>`
        : `<${H} class="headline words"${title.attr}>${esc(title.text)}</${H}>`;
      return `<div class="slide${i ? '' : ' on'}">
<div class="what">${plate(x.cite ? { provisions: [{ label: x.cite }] } : f)}${headline}</div>
<div class="more">${el('p', x.explanation ? pick(x.explanation) : field(f, 'summary'), 'lede')}<p><a class="go" href="${findingUrl(f)}">${t(f.lean ? 'hero.link' : 'hero.link.words')}</a></p></div>
${card(x, `chart${i + 1}`) || `<div class="card"><h2>${t('hero.words')}</h2><div class="quotes">${quotes(f, 2)}</div></div>`}
</div>`;
    };
    const icon = (d, cls = '') => `<svg viewBox="0 0 24 24" width="24" height="24" aria-hidden="true"${cls && ` class="${cls}"`}><path d="${d}"/></svg>`;
    const heroHtml = () => {
      if (!slides.length) return `<section class="hero wrap plain"><h1 class="headline">${t('hero.empty.title')}</h1><p class="lede">${t('hero.empty.text')}</p></section>`;
      if (slides.length === 1) return `<section class="hero wrap">${slideHtml(slides[0], 0)}</section>`;
      return `<section class="hero wrap" id="hero" data-every="7000" aria-labelledby="hero-label"><span class="vh" id="hero-label">${t('hero.label')}</span>
<div class="slides">${slides.map(slideHtml).join('\n')}</div>
<div class="controls js"><button type="button" id="hero-prev"><span class="vh">${t('finding.previous')}</span>${icon('M15 5l-7 7 7 7')}</button>
<div class="dots" role="group" aria-labelledby="dots-label"><span class="vh" id="dots-label">${t('hero.choose')}</span>${slides.map(({ f }, i) => `<button type="button"${i ? '' : ' aria-current="true"'}>${el('span', field(f, 'title'), 'vh')}</button>`).join('')}</div>
<button type="button" id="hero-next"><span class="vh">${t('finding.next')}</span>${icon('M9 5l7 7-7 7')}</button>
<button type="button" id="hero-play"><span class="when-on">${icon('M8 5v14M16 5v14')} ${t('hero.pause')}</span><span class="when-off">${icon('M8 5l11 7-11 7z', 'solid')} ${t('hero.play')}</span></button></div>
<p class="vh" role="status" id="hero-status"></p>
<div class="others"><p>${t('hero.others')}</p><ul>${slides.slice(1).map(({ f }) => `<li><a href="${findingUrl(f)}"${field(f, 'title').attr}>${esc(field(f, 'title').text)}</a></li>`).join('')}</ul></div>
</section>`;
    };

    const total = (key, n, href, ready) => `<li><a href="#${href}"><strong>${ready ? num(n) : '–'}</strong> <span>${t(`totals.${key}`)}</span>${ready ? '' : ` <span class="vh">${t('totals.pending')}</span>`}</a></li>`;

    const featured = (hero.featured ?? []).map((id) => findings.find((f) => f.id === id)).filter(Boolean);
    for (const f of findings) {
      if (featured.length >= 3) break;
      if (!slides.some((x) => x.f === f) && !featured.includes(f) && !featured.some((g) => g.kind === f.kind)) featured.push(f);
    }
    const kinds = [...new Set([...KINDS, ...findings.map((f) => f.kind)])].filter((k) => findings.some((f) => f.kind === k));
    const chip = (group, value, label, count) => `<button type="button" data-${group}="${esc(value)}" aria-pressed="${value === ''}">${label}${count == null ? '' : ` <span>${num(count)}</span>`}</button>`;
    const search = (id, key) => `<p class="search"><label for="${id}">${t(key)}</label><input id="${id}" type="search" autocomplete="off"></p>`;

    const row = (f) => `<li data-kind="${esc(f.kind)}"><details data-src="${findingUrl(f)}"><summary><span class="kind">${kindName(f.kind)}</span>${el('strong', field(f, 'title'))}${plate(f)}</summary>
<div class="open">${el('p', field(f, 'summary'))}<div class="slot"></div><p><a href="${findingUrl(f)}">${t('findings.open')}</a></p></div></details></li>`;

    const findingsHtml = `<section id="findings" class="block wrap">
<h2>${t('findings.title')}</h2><p class="lede">${t('findings.intro')}</p>
${!findings.length ? `<p class="none">${t('findings.empty')}</p>` : `<ul class="three">${featured.map((f) => `<li><p class="kind">${kindName(f.kind)}</p><h3${field(f, 'title').attr}><a href="${findingUrl(f)}">${esc(field(f, 'title').text)}</a></h3>${el('p', field(f, 'summary'))}</li>`).join('')}</ul>
<h3>${t('findings.all')}</h3>
<div class="bar js"><div class="chips" role="group" aria-labelledby="kind-label"><span class="vh" id="kind-label">${t('findings.filter')}</span>${chip('kind', '', t('filter.all'), findings.length)}${kinds.map((k) => chip('kind', k, kindName(k), findings.filter((f) => f.kind === k).length)).join('')}</div>${search('find', 'findings.search')}</div>
<ul class="rows" id="rows" data-first="${FIRST}">${findings.map(row).join('\n')}</ul>
${findings.length > FIRST ? `<p class="js"><button type="button" id="more" class="btn">${t('findings.more', { n: num(findings.length) })}</button></p>` : ''}
<p class="none" id="rows-none" role="status" hidden>${t('findings.none')}</p>
<template id="loading">${t('findings.loading')}</template><template id="failed">${t('findings.failed')}</template>`}
</section>`;

    const reasons = Object.entries(acts.flatMap((a) => a.explained ?? []).reduce((n, b) => ({ ...n, [b.reason]: (n[b.reason] ?? 0) + 1 }), {})).sort((a, b) => b[1] - a[1]);
    const worst = acts.filter(broken).sort((a, b) => broken(b) - broken(a));
    const refsHtml = `<section id="references" class="block wrap">
<h2>${t('refs.title')}</h2><p class="lede">${t('refs.intro')}</p>
${!acts.length ? `<p class="none">${t('refs.empty')}</p>` : `${!worst.length ? `<p class="none">${t('refs.clean')}</p>` : `<p class="count">${t('refs.count', { broken: num(totals.broken), total: num(totals.refs), acts: num(worst.length) })}</p>
<p>${t('refs.caution')}</p>
<h3>${t('refs.most')}</h3>
<ul class="rows">${worst.map((a) => `<li><details><summary><strong${enAttr}>${esc(a.name)}</strong><span class="n">${num(broken(a))}</span></summary><div class="open">${brokenList(a.broken.slice(0, 4))}<p><a href="${base}acts/${a.id}/#broken">${t('refs.more', { n: num(broken(a)) })}</a></p></div></details></li>`).join('\n')}</ul>
<p class="js"><a href="#acts" data-sort-acts="broken">${t('refs.all')}</a></p>`}
${totals.explained ? `<h3>${t('refs.rest')}</h3><p>${t('refs.rest.text', { n: num(totals.explained) })}</p>
<dl class="missing">${reasons.map(([r, n]) => `<dt>${num(n)}</dt><dd>${reason(r)}</dd>`).join('')}</dl>` : ''}
${totals.outside || totals.unclear ? `<h3>${t('refs.skipped')}</h3><p>${t('refs.skipped.text', { outside: num(totals.outside), unclear: num(totals.unclear) })}</p>` : ''}`}
</section>`;

    const COLS = ['sections', 'refs', 'broken', 'findings', 'changed'];
    const topics = TOPICS.filter((x) => acts.some((a) => topicsOf(a.id).includes(x)));
    const actRow = (a) => {
      const v = [a.sections ?? 0, a.refs ?? 0, broken(a), findingsOf.get(a.id)?.length ?? 0, changes(a.id).length];
      return `<tr data-t="${topicsOf(a.id).join(' ')}"><th scope="row"><a href="${base}acts/${a.id}/"${enAttr}>${esc(a.name)}</a></th>${v.map((n, i) => `<td${n ? '' : ' class="z"'}>${COLS[i] === 'changed' && !amendments ? '–' : num(n)}</td>`).join('')}</tr>`;
    };
    const actsHtml = `<section id="acts" class="block wrap">
<h2>${t('acts.title')}</h2><p class="lede">${t('acts.intro')}</p>
${!acts.length ? `<p class="none">${t('acts.empty')}</p>` : `<div class="bar js"><div class="chips" role="group" aria-labelledby="topic-label"><span class="vh" id="topic-label">${t('acts.filter')}</span>${chip('topic', '', t('filter.all'))}${topics.map((x) => chip('topic', x, t(`topic.${x}`))).join('')}</div>${search('look', 'acts.search')}
<p class="sort"><label for="sort">${t('acts.sort')}</label><select id="sort">${['name', ...COLS].map((c) => `<option value="${c}"${la(`acts.${c}`)}>${esc(raw(`acts.${c}`))}</option>`).join('')}</select></p></div>
<table id="table" data-size="${PAGE}" data-show="broken"><thead><tr>${['name', ...COLS].map((c) => `<th scope="col"${c === 'name' ? ' aria-sort="ascending"' : ''}><button type="button" data-col="${c}">${t(`acts.${c}`)}</button></th>`).join('')}</tr></thead>
<tbody>${acts.map(actRow).join('\n')}</tbody></table>
<p class="none" id="acts-none" hidden>${t('acts.none')}</p>
<div class="pager js"><p role="status"><span id="acts-shown"${la('acts.shown')} data-text="${esc(raw('acts.shown'))}">${esc(raw('acts.shown', { n: num(acts.length) }))}</span></p><button type="button" id="prev" disabled>${t('acts.previous')}</button><span id="acts-page"${la('acts.page')} data-text="${esc(raw('acts.page'))}">${esc(raw('acts.page', { page: 1, pages: Math.ceil(acts.length / PAGE) }))}</span><button type="button" id="next"${acts.length > PAGE ? '' : ' disabled'}>${t('acts.next')}</button></div>`}
</section>`;

    const downloadLinks = Object.entries(downloads).map(([k, href]) => `<li><a href="${href}" download>${t(`method.data.${k}`)}</a></li>`).join('');
    const methodHtml = `<section id="method" class="block wrap">
<h2>${t('method.title')}</h2><p class="lede">${t('method.intro')}</p>
<div class="four">${['which', 'refs', 'rules', 'open'].map((k) => `<div><h3>${t(`method.${k}`)}</h3><p>${t(`method.${k}.text`)}</p>${k === 'refs' && totals.theorems ? `<p>${t('method.refs.separate', { n: num(totals.theorems) })}</p>` : k === 'rules' ? `<p>${t('method.score')} <a href="${REPO}/tree/main/findings">${t('method.score.link')}</a></p>` : ''}</div>`).join('')}</div>
<ul class="rows"><li><details><summary><strong>${t('method.data')}</strong></summary><div class="open"><p>${t('method.data.text')}</p>${downloadLinks ? `<ul>${downloadLinks}</ul>` : `<p>${t('method.data.none')}</p>`}</div></details></li>
<li><details><summary><strong>${t('method.check')}</strong></summary><div class="open"><ol><li>${t('method.check.1')}<pre tabindex="0"><code>curl -sSf https://elan.lean-lang.org/elan-init.sh | sh</code></pre></li><li>${t('method.check.2')}<pre tabindex="0"><code>git clone ${REPO}.git
cd singapore-law-lean</code></pre></li><li>${t('method.check.3')}<pre tabindex="0"><code>./check.sh cases/*.lean</code></pre></li></ol></div></details></li></ul>
<h3>${t('method.sources')}</h3>
<ul class="sources"><li><a href="https://www.egazette.gov.sg">${t('source.egazette')}</a></li><li><a href="https://github.com/lexifina/singapore-law">${t('source.collection')}</a></li><li><a href="https://lean-lang.org">${t('source.lean')}</a></li><li><a href="${REPO}">${t('source.repo')}</a></li></ul>
</section>`;

    page('', {
      title: raw('site.name'), titleAttr: la('site.name'), desc: raw('site.description'), descAttr: la('site.description'), cls: 'home',
      body: `${heroHtml()}
<ul class="totals wrap" aria-label="${esc(raw('totals.label'))}"${la('totals.label')}>${total('acts', acts.length, 'acts', acts.length)}${total('sections', totals.sections, 'acts', acts.length)}${total('refs', totals.refs, 'references', acts.length)}${total('findings', findings.length, 'findings', findings.length)}${total('theorems', totals.theorems, 'method', findings.length)}</ul>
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
<header><p class="kind">${kindName(f.kind)}</p>${el('h1', title)}${plate(f)}${status(f)}</header>
${detail(f, `${el('p', summary, 'lede')}
<p class="js"><button type="button" id="copy"><span>${t('finding.copy')}</span><span hidden>${t('finding.copied')}</span></button></p>`, card(slides.find((x) => x.f === f), 'chart'))}
<section class="part" id="proof"><h2>${t('finding.proof')}</h2><div>${f.lean ? leanFile(f.lean) : `<p>${t('finding.proof.none')}</p>`}${slides.some((x) => x.f === f) && lean[`Hero_${f.id.replace(/-/g, '_')}`] ? `<p>${t('finding.proof.slide')}</p>${leanFile(`Hero_${f.id.replace(/-/g, '_')}`)}` : ''}</div></section>
<nav class="steps" aria-labelledby="steps-label"><span class="vh" id="steps-label">${t('findings.title')}</span>${step(prev, 'finding.previous')}${step(next, 'finding.next')}</nav>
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
<p><a href="${base}#acts">${t('act.back')}</a></p>
<header><h1${enAttr}>${esc(a.name)}</h1>${a.edition ? `<p class="lede">${t('act.edition', { edition: a.edition })}</p>` : ''}
<dl class="facts">${facts.map(([k, n]) => `<div><dt>${t(`acts.${k}`)}</dt><dd>${num(n)}</dd></div>`).join('')}</dl></header>
<section class="part"><h2>${t('act.findings')}</h2><div>${list.length ? `<ul class="links">${list.map((f) => `<li><a href="${findingUrl(f)}"${field(f, 'title').attr}>${esc(field(f, 'title').text)}</a> <span class="kind">${kindName(f.kind)}</span></li>`).join('')}</ul>` : `<p>${t('act.findings.none')}</p>`}</div></section>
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
