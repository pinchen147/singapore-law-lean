// One headless Chrome, driven over the DevTools protocol. No dependencies.
import { spawn } from 'node:child_process';
import fs from 'node:fs';
import net from 'node:net';
import os from 'node:os';
import path from 'node:path';

const BIN = process.env.CHROME ?? '/Applications/Google Chrome.app/Contents/MacOS/Google Chrome';

export const freePort = () => new Promise((done, fail) => {
  const s = net.createServer();
  s.once('error', fail);
  s.listen(0, '127.0.0.1', () => { const { port } = s.address(); s.close(() => done(port)); });
});

export async function launch() {
  const port = await freePort();
  const profile = fs.mkdtempSync(path.join(os.tmpdir(), 'sg-law-test-'));
  const child = spawn(BIN, ['--headless=new', '--mute-audio', `--remote-debugging-port=${port}`, `--user-data-dir=${profile}`, '--no-first-run', '--no-default-browser-check', '--disable-extensions', '--disable-background-networking', '--disable-sync', '--hide-scrollbars', 'about:blank'], { stdio: 'ignore' });
  const exited = new Promise((r) => child.once('exit', r));
  let ws;
  const close = async () => {
    try { ws?.send(JSON.stringify({ id: 0, method: 'Browser.close' })); } catch { /* already gone */ }
    const wait = (ms) => new Promise((r) => setTimeout(() => r('late'), ms));
    if ((await Promise.race([exited, wait(4000)])) === 'late') { child.kill('SIGKILL'); await exited; }
    fs.rmSync(profile, { recursive: true, force: true, maxRetries: 5, retryDelay: 200 });
    return child.pid;
  };
  try {
    let info;
    for (let i = 0; i < 100 && !info; i++) {
      info = await fetch(`http://127.0.0.1:${port}/json/version`).then((r) => r.json()).catch(() => null);
      if (!info) await new Promise((r) => setTimeout(r, 100));
    }
    if (!info) throw new Error('Chrome did not start');
    ws = new WebSocket(info.webSocketDebuggerUrl);
    await new Promise((ok, no) => { ws.onopen = ok; ws.onerror = no; });
  } catch (e) { await close(); throw e; }

  let next = 1;
  const pending = new Map(), listeners = new Map();
  ws.onmessage = ({ data }) => {
    const m = JSON.parse(data);
    if (m.id) { const p = pending.get(m.id); pending.delete(m.id); if (p) m.error ? p.no(new Error(m.error.message)) : p.ok(m.result); } else listeners.get(m.sessionId)?.(m);
  };
  ws.onclose = () => { for (const p of pending.values()) p.no(new Error('Chrome closed')); };
  const send = (method, params = {}, sessionId) => new Promise((ok, no) => {
    const id = next++; pending.set(id, { ok, no }); ws.send(JSON.stringify({ id, method, params, sessionId }));
  });

  async function tab() {
    const { targetId } = await send('Target.createTarget', { url: 'about:blank' });
    const { sessionId } = await send('Target.attachToTarget', { targetId, flatten: true });
    const s = (m, p) => send(m, p, sessionId);
    const errors = [], requests = [];
    let loaded = () => {};
    listeners.set(sessionId, ({ method, params }) => {
      if (method === 'Page.loadEventFired') loaded();
      if (method === 'Runtime.exceptionThrown') errors.push(params.exceptionDetails.exception?.description ?? params.exceptionDetails.text);
      if (method === 'Runtime.consoleAPICalled' && ['error', 'warning'].includes(params.type)) errors.push(params.args.map((a) => a.value ?? a.description).join(' '));
      if (method === 'Log.entryAdded' && params.entry.level === 'error') errors.push(`${params.entry.text} ${params.entry.url ?? ''}`);
      if (method === 'Network.requestWillBeSent') requests.push(params.request.url);
    });
    for (const d of ['Page', 'Runtime', 'Log', 'Network']) await s(`${d}.enable`);
    const t = {
      errors, requests, send: s,
      size: (width, height = 900) => s('Emulation.setDeviceMetricsOverride', { width, height, deviceScaleFactor: 1, mobile: false }),
      scheme: (value, motion = 'reduce') => s('Emulation.setEmulatedMedia', { features: [{ name: 'prefers-color-scheme', value }, { name: 'prefers-reduced-motion', value: motion }] }),
      async go(url) {
        errors.length = requests.length = 0;
        const done = new Promise((r, no) => { loaded = r; setTimeout(() => no(new Error(`Timed out: ${url}`)), 30000).unref(); });
        await s('Page.navigate', { url });
        await done;
      },
      async run(expression) {
        const r = await s('Runtime.evaluate', { expression, awaitPromise: true, returnByValue: true });
        if (r.exceptionDetails) throw new Error(r.exceptionDetails.exception?.description ?? r.exceptionDetails.text);
        return r.result.value;
      },
      async shot(file, full = false) {
        const h = full ? await t.run('document.documentElement.scrollHeight') : null;
        const w = await t.run('innerWidth');
        const { data } = await s('Page.captureScreenshot', { format: 'png', captureBeyondViewport: full, ...(full && { clip: { x: 0, y: 0, width: w, height: Math.min(h, 12000), scale: 1 } }) });
        fs.writeFileSync(file, Buffer.from(data, 'base64'));
      },
    };
    return t;
  }
  return { tab, close, pid: child.pid };
}
