// Redraws static/share.png, the picture shown when a link is shared. Usage: node test/share.mjs [output file]
// The title stands between lines of real law, with every reference to another provision in red.
import fs from 'node:fs';
import { launch } from './chrome.mjs';
const at = (p) => new URL(`../static/${p}`, import.meta.url);
const data = (f) => JSON.parse(fs.readFileSync(new URL(`../../data/${f}.json`, import.meta.url), 'utf8'));
const out = process.argv.slice(2).find((a) => !a.startsWith('--'));
const theme = fs.readFileSync(at('theme.css'), 'utf8').replace(/url\("([^"]+)"\)/g, (_, f) => `url(data:font/woff2;base64,${fs.readFileSync(at(`fonts/${f}`)).toString('base64')})`);
const findings = data('findings'), esc = (s) => s.replace(/&/g, '&amp;').replace(/</g, '&lt;');
const reference = /\b(?:sections?|regulations?|articles?) \d+[A-Z]*(?:\(\w+\))*|\bsubsections? \(\w+\)(?:\(\w+\))*/gi;
// Whole quotations that point somewhere, one from each Act, longest pointers first.
const quotes = [...new Map(findings.flatMap((x) => x.provisions).filter((p) => (p.quote.match(reference) ?? []).length && p.quote.length > 70 && !/death|…|\.\.\./.test(p.quote)).map((p) => [p.act, p.quote])).values()];
const lines = (from) => Array.from({ length: 4 }, (_, i) => `<p style="margin-left:${-[60, 340, 170, 460][i]}px">${Array.from({ length: 5 }, (_, j) => esc(quotes[(from + i * 5 + j) % quotes.length].replace(/\s+/g, ' ').replace(/[;,.\s]*(?:and|or)?$/, '.'))).join(' ').replace(reference, '<b>$&</b>')}</p>`).join('');
const html = `<style>${theme}
body{margin:0;width:1200px;height:630px;overflow:hidden;background:var(--paper);color:var(--ink);display:grid;grid-template:176px 1fr 176px/1200px;text-align:center}
.law{overflow:hidden;align-self:center;text-align:left;font:400 21px/36px var(--serif);color:#A3ABB8}.law p{margin:0;white-space:nowrap}.law b{color:var(--red)}
main{align-self:center}h1{margin:0;font:700 100px/1.1 var(--serif);letter-spacing:-.01em}
.names{margin:0 0 12px;font:500 29px/1.3 var(--sans);display:flex;justify-content:center;gap:40px;color:var(--soft)}.sub{margin:16px 0 0;font:450 31px/1.3 var(--sans);color:var(--soft)}</style>
<div class="law">${lines(0)}</div><main><p class="names"><span lang="zh-Hans">新加坡法律</span><span>Undang-undang Singapura</span><span lang="ta">சிங்கப்பூர்ச் சட்டம்</span></p><h1>Singapore Law in Lean</h1><p class="sub">What happens if you follow it word for word?</p></main><div class="law">${lines(20)}</div>`;
const chrome = await launch();
try {
  const t = await chrome.tab();
  await t.size(1200, 630);
  await t.run(`document.documentElement.innerHTML = ${JSON.stringify(html)}; document.fonts.ready.then(() => 1)`);
  await t.shot(out ?? at('share.png').pathname);
} finally { await chrome.close(); }
