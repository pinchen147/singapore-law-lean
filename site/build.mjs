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
hashed('anek-tamil.woff2', src('fonts/anek-tamil.woff2'));
hashed('mark.svg', src('mark.svg'));
hashed('app.js', src('app.js'));
hashed('style.css', src('style.css').toString().replace(/url\("([^"]+)"\)/g, (_, n) => `url("${assets[n]}")`));
write('static/OFL.txt', src('fonts/OFL.txt'));
if (fs.existsSync(path.join(HERE, 'static/share.png'))) hashed('share.png', src('share.png'));

const downloads = {};
for (const name of ['acts', 'amendments', 'findings']) {
  const file = path.join(DATA, `${name}.json`);
  if (!fs.existsSync(file) || !fs.statSync(file).size) continue;
  downloads[name] = `/data/${name}.json`;
  write(downloads[name], fs.readFileSync(file));
}

const { pages, urls } = makeSite({
  sample, acts, findings, lean, ui, translated, assets, downloads,
  starts: readJson(path.join(DATA, 'commencement.json'), {}),
  amendments: readJson(path.join(DATA, 'amendments.json'), null),
  hero: readJson(arg('--hero') ?? path.join(DATA, 'hero.json'), {}),
});
for (const [name, html] of pages) write(name, html);

const SITE = 'https://singapore-law-lean.pinchen.me';
write('robots.txt', sample ? 'User-agent: *\nDisallow: /\n' : `User-agent: *\nAllow: /\nSitemap: ${SITE}/sitemap.xml\n`);
write('sitemap.xml', `<?xml version="1.0" encoding="UTF-8"?>\n<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">\n${urls.map((u) => `<url><loc>${SITE}${u}</loc></url>`).join('\n')}\n</urlset>\n`);
write('_headers', `/*
  Content-Security-Policy: default-src 'none'; script-src 'self'; style-src 'self'; img-src 'self'; font-src 'self'; connect-src 'self'; base-uri 'none'; form-action 'none'; frame-ancestors 'none'
  X-Content-Type-Options: nosniff
  Referrer-Policy: no-referrer
  Permissions-Policy: camera=(), microphone=(), geolocation=()

/static/*
  Cache-Control: public, max-age=31536000, immutable
`);
console.log(`${pages.length} pages: ${acts.length} Acts, ${findings.length} findings, ${LANGS.length} languages${sample ? ' (SAMPLE DATA)' : ''} -> ${OUT}`);
