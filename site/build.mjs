// Builds the static site into site/out. Usage: node build.mjs [--sample] [--out DIR] [--i18n DIR] [--hero FILE]
import fs from 'node:fs';
import path from 'node:path';
import crypto from 'node:crypto';
import { fileURLToPath } from 'node:url';
import { LANGS, makeSite } from './templates.mjs';

const HERE = path.dirname(fileURLToPath(import.meta.url));
const ROOT = path.dirname(HERE);
const arg = (name) => { const i = process.argv.indexOf(name); return i < 0 ? null : path.resolve(process.argv[i + 1]); };
const sample = process.argv.includes('--sample');
const OUT = arg('--out') ?? path.join(HERE, 'out');
const I18N = arg('--i18n') ?? path.join(ROOT, 'i18n');
const DATA = sample ? path.join(HERE, 'sample') : path.join(ROOT, 'data');
const CASES = sample ? path.join(HERE, 'sample/cases') : path.join(ROOT, 'cases');

// A missing or empty file gives the fallback. A file with broken JSON stops the build, because that is a mistake.
function readJson(file, fallback) {
  if (!fs.existsSync(file)) return fallback;
  const text = fs.readFileSync(file, 'utf8').trim();
  return text ? JSON.parse(text) : fallback;
}

const findings = readJson(path.join(DATA, 'findings.json'), []);
const acts = readJson(path.join(DATA, 'acts.json'), []);
const lean = {};
for (const f of findings) {
  const file = f.lean && path.join(CASES, `${f.lean}.lean`);
  if (file && fs.existsSync(file)) lean[f.lean] = fs.readFileSync(file, 'utf8');
}
// Every Lean theorem in cases/, with comments left out. Some belong to findings that only the repository holds.
const files = fs.existsSync(CASES) ? fs.readdirSync(CASES).filter((f) => f.endsWith('.lean')) : [];
let theorems = 0;
for (const f of files) {
  const text = fs.readFileSync(path.join(CASES, f), 'utf8');
  theorems += (text.replace(/\/-[\s\S]*?-\//g, '').replace(/--.*/g, '').match(/^\s*(?:@\[.*?\]\s*)?(?:private\s+|protected\s+)?(?:theorem|lemma)\s/gm) ?? []).length;
  if (f.startsWith('Hero_')) lean[f.slice(0, -5)] = text;
}
// The proof in the "What is Lean?" popup, cut from the file that Lean checks.
const explainer = path.join(ROOT, 'cases/Explainer.lean');
if (fs.existsSync(explainer)) lean.Explainer = fs.readFileSync(explainer, 'utf8').match(/^theorem no_biggest_number[\s\S]*?(?=\n\n)/m)[0];
const ui = {}, translated = {};
for (const { code } of LANGS) {
  ui[code] = readJson(path.join(I18N, `ui.${code}.json`), {});
  // Sample findings have made-up ids, so real translations never apply to them.
  const t = code === 'en' || (sample && !arg('--i18n')) ? {} : readJson(path.join(I18N, `findings.${code}.json`), {});
  translated[code] = Array.isArray(t) ? Object.fromEntries(t.map((f) => [f.id, f])) : t;
}

const write = (name, body) => {
  const file = path.join(OUT, name);
  fs.mkdirSync(path.dirname(file), { recursive: true });
  fs.writeFileSync(file, body);
};

if (path.basename(OUT) !== 'out') throw new Error('The output folder must be named "out", because it is emptied first.');
fs.rmSync(OUT, { recursive: true, force: true });

// Static files carry a hash in their name, so browsers can keep them for good.
const assets = {};
const hashed = (name, body) => {
  const { name: base, ext } = path.parse(name);
  assets[name] = `/static/${base}.${crypto.createHash('sha256').update(body).digest('hex').slice(0, 10)}${ext}`;
  write(assets[name], body);
};
const src = (name) => fs.readFileSync(path.join(HERE, 'static', name));
hashed('anek-latin.woff2', src('fonts/anek-latin.woff2'));
for (const f of ['anek-tamil.woff2', 'serif-regular.woff2', 'serif-bold.woff2']) hashed(f, src(`fonts/${f}`));
// The icon stands alone, so it takes its colours from the theme here.
const theme = src('theme.css').toString();
for (const f of ['favicon.svg', 'touch-icon.png']) hashed(f, src(f));
hashed('mark.svg', src('mark.svg').toString().replace(/var\((--[\w-]+)\)/g, (_, k) => new RegExp(`${k}:([^;}]+)`).exec(theme)[1]));
for (const f of ['app.js', 'stage.js', 'stage.css']) hashed(f, src(f));
hashed('style.css', (theme + src('style.css')).replace(/url\("([^"]+)"\)/g, (_, n) => `url("${assets[n]}")`));
for (const f of ['OFL.txt', 'OFL-serif.txt']) write(`static/${f}`, src(`fonts/${f}`));
if (fs.existsSync(path.join(HERE, 'static/share.png'))) hashed('share.png', src('share.png'));

const downloads = {};
for (const name of ['acts', 'amendments', 'findings']) {
  const file = path.join(DATA, `${name}.json`);
  if (!fs.existsSync(file) || !fs.statSync(file).size) continue;
  downloads[name] = `/data/${name}.json`;
  write(downloads[name], fs.readFileSync(file));
}

const { pages, urls } = makeSite({
  sample, acts, findings, lean, theorems, ui, translated, assets, downloads,
  starts: readJson(path.join(DATA, 'commencement.json'), {}),
  amendments: readJson(path.join(DATA, 'amendments.json'), null),
  dates: readJson(path.join(DATA, 'dates.json'), {}),
  hero: readJson(arg('--hero') ?? path.join(DATA, 'hero.json'), {}),
});
for (const [name, html] of pages) write(name, html);

const SITE = 'https://singapore-law-lean.pinchen.me';
write('robots.txt', sample ? 'User-agent: *\nDisallow: /\n' : `User-agent: *\nAllow: /\nSitemap: ${SITE}/sitemap.xml\n`);
write('sitemap.xml', `<?xml version="1.0" encoding="UTF-8"?>\n<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">\n${urls.map((u) => `<url><loc>${SITE}${u.loc}</loc>${u.modified ? `<lastmod>${u.modified}</lastmod>` : ''}</url>`).join('\n')}\n</urlset>\n`);
// A plain guide for AI assistants: what this is, how to describe it, and every finding with its link.
if (!sample) {
  const num = (n) => n.toLocaleString('en-SG'), sum = (k) => acts.reduce((n, a) => n + (a[k] ?? 0), 0);
  const link = (f) => `- [${f.title}](${SITE}/findings/${f.id.toLowerCase()}/)`;
  write('llms.txt', `# Singapore Law in Lean

> A free research site by Pin Chen. It puts Singapore's Constitution and ${num(acts.length - 1)} more of its laws into Lean 4, a program that checks proofs, and shows what follows when the laws are read word for word.

- ${num(findings.length)} surprising results, ${num(findings.filter((f) => f.lean).length)} of them with a Lean proof. Each page quotes the exact section, lists the conditions, and says what a lawyer would answer.
- ${num(sum('refs') - sum('outside') - sum('unclear'))} cross-references checked. ${acts.reduce((n, a) => n + a.broken.length, 0)} are broken, in ${acts.filter((a) => a.broken.length).length} laws.
- The main text is the law on 31 December 2021. Each finding was checked against Acts passed from 2022 to 2026.
- A Lean proof shows that a result follows from the words under the listed conditions. It does not show what a court would decide.
- Not covered: regulations, court decisions, and Acts not yet added. No lawyer has reviewed this. It is not legal advice and is not affiliated with the Government of Singapore.
- Languages: English, Simplified Chinese (/zh-hans/), Traditional Chinese (/zh-hant/), Malay (/ms/), Tamil (/ta/).

## Start here

- [Home](${SITE}/): totals, findings, broken references, coverage and method
- [Every reference that points at nothing](${SITE}/references/)
- [Findings as JSON](${SITE}/data/findings.json)
- [Code and proofs](https://github.com/pinchen147/singapore-law-lean)

## Findings

${findings.map(link).join('\n')}
`);
}
write('_headers', `/*
  Content-Security-Policy: default-src 'none'; script-src 'self'; style-src 'self'; img-src 'self'; font-src 'self'; connect-src 'self'; base-uri 'none'; form-action 'none'; frame-ancestors 'none'
  X-Content-Type-Options: nosniff
  Referrer-Policy: no-referrer
  Permissions-Policy: camera=(), microphone=(), geolocation=()

/static/*
  Cache-Control: public, max-age=31536000, immutable
`);
console.log(`${pages.length} pages: ${acts.length} Acts, ${findings.length} findings, ${LANGS.length} languages${sample ? ' (SAMPLE DATA)' : ''} -> ${OUT}`);
