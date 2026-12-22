// Redraws static/share.png, the picture shown when a link is shared. Usage: node test/share.mjs
import fs from 'node:fs';
import { launch } from './chrome.mjs';
const at = (p) => new URL(`../static/${p}`, import.meta.url);
const font = fs.readFileSync(at('fonts/anek-latin.woff2')).toString('base64'), mark = fs.readFileSync(at('mark.svg'), 'utf8');
const html = `<style>@font-face{font-family:Anek;src:url(data:font/woff2;base64,${font});font-weight:100 800}body{margin:0;width:1200px;height:630px;box-sizing:border-box;padding:76px 84px;background:#F8FAF9;color:#14231D;font:700 34px/1.2 Anek;display:flex;flex-direction:column;justify-content:space-between}div{display:flex;align-items:center;gap:22px}svg{width:76px}h1{font-size:98px;line-height:1.02;letter-spacing:-.02em;margin:0;font-weight:750}p{margin:0;font-weight:450;color:#52635B}</style><div>${mark}Singapore Law, Checked</div><h1>What do Singapore’s Acts say, word for word?</h1><p>Surprising results, the exact words, and a Lean proof.</p>`;
const chrome = await launch();
try {
  const t = await chrome.tab();
  await t.size(1200, 630);
  await t.run(`document.documentElement.innerHTML = ${JSON.stringify(html)}; document.fonts.ready.then(() => 1)`);
  await t.shot(at('share.png').pathname);
} finally { await chrome.close(); }
