// Redraws static/share.png, the picture shown when a link is shared. Usage: node test/share.mjs
import fs from 'node:fs';
import { launch } from './chrome.mjs';
const at = (p) => new URL(`../static/${p}`, import.meta.url);
const font = (name, file) => `@font-face{font-family:${name};src:url(data:font/woff2;base64,${fs.readFileSync(at(`fonts/${file}.woff2`)).toString('base64')});font-weight:100 800}`;
const theme = fs.readFileSync(at('theme.css'), 'utf8').match(/:root\{[^}]+\}/)[0], mark = fs.readFileSync(at('mark.svg'), 'utf8');
const html = `<style>${font('Statute', 'serif-bold')}${font('Anek', 'anek-latin')}${theme}body{margin:0;width:1200px;height:630px;box-sizing:border-box;padding:70px 84px;background:var(--paper);color:var(--ink);font:700 34px/1.2 Statute;display:flex;flex-direction:column;justify-content:space-between}div{display:flex;align-items:center;gap:14px;margin-left:-14px}svg{width:84px}h1{font-size:86px;line-height:1.1;margin:0}b{color:var(--red)}p{margin:0;display:flex;justify-content:space-between;align-items:baseline;font-size:31px;font-family:Anek;font-weight:450;color:var(--soft)}span+span{font-size:26px;color:var(--ink)}</style><div>${mark}Singapore Law in Lean</div><h1>What do Singapore’s Acts say, word for word?</h1><p><span>Surprising results, the exact words, and proofs checked by Lean.</span><span>Pin Chen</span></p>`;
const chrome = await launch();
try {
  const t = await chrome.tab();
  await t.size(1200, 630);
  await t.run(`document.documentElement.innerHTML = ${JSON.stringify(html)}; document.fonts.ready.then(() => 1)`);
  await t.shot(at('share.png').pathname);
} finally { await chrome.close(); }
