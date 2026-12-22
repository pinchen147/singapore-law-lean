// Serves a build the way Cloudflare static assets do: folder pages end in "/", _headers apply, nearest 404.html.
import fs from 'node:fs';
import http from 'node:http';
import path from 'node:path';

const TYPES = { '.html': 'text/html; charset=utf-8', '.css': 'text/css', '.js': 'text/javascript', '.svg': 'image/svg+xml', '.woff2': 'font/woff2', '.json': 'application/json', '.png': 'image/png', '.txt': 'text/plain', '.xml': 'application/xml' };

export function serve(root, port) {
  const headers = {};
  const block = fs.readFileSync(path.join(root, '_headers'), 'utf8').split('\n\n')[0].split('\n').slice(1);
  for (const line of block) { const i = line.indexOf(':'); if (i > 0) headers[line.slice(0, i).trim()] = line.slice(i + 1).trim(); }
  const server = http.createServer((req, res) => {
    const url = decodeURIComponent(new URL(req.url, 'http://x').pathname);
    let file = path.join(root, url), status = 200;
    const reply = (extra = {}) => { res.writeHead(status, { ...headers, 'Content-Type': TYPES[path.extname(file)] ?? 'application/octet-stream', ...extra }); fs.createReadStream(file).pipe(res); };
    if (url.endsWith('/')) file = path.join(file, 'index.html');
    else if (fs.existsSync(path.join(file, 'index.html'))) { res.writeHead(307, { Location: `${url}/` }); return res.end(); }
    if (!file.startsWith(root) || !fs.existsSync(file)) {
      status = 404;
      let dir = path.dirname(file);
      while (dir.startsWith(root) && !fs.existsSync(path.join(dir, '404.html'))) dir = path.dirname(dir);
      file = path.join(dir, '404.html');
    }
    reply();
  });
  return new Promise((ok, no) => { server.once('error', no); server.listen(port, '127.0.0.1', () => ok({ origin: `http://127.0.0.1:${port}`, close: () => new Promise((r) => { server.closeAllConnections(); server.close(r); }) })); });
}
