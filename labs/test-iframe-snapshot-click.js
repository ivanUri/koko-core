#!/usr/bin/env node
'use strict';

const http = require('node:http');
const { spawn } = require('node:child_process');
const fs = require('node:fs');
const path = require('node:path');

const root = path.resolve(__dirname, '..');
const expected = 'Đã nhận click trong iframe (lab; chưa xác minh CAPTCHA)';

const server = http.createServer((req, res) => {
  const file = req.url === '/iframe-click.html' ? 'iframe-click.html'
    : req.url === '/recaptcha.html' ? 'recaptcha.html'
      : req.url === '/iframe.html' ? 'iframe.html'
        : req.url === '/app.css' ? 'app.css' : null;
  if (req.method !== 'GET' || !file) return res.writeHead(404).end();

  try {
    const body = fs.readFileSync(path.join(root, 'labs', file));
    res.writeHead(200, {
      'Content-Type': file.endsWith('.js') ? 'application/javascript; charset=utf-8'
        : file.endsWith('.css') ? 'text/css; charset=utf-8'
          : 'text/html; charset=utf-8',
      'Content-Length': body.length,
      'Cache-Control': 'no-store',
    });
    res.end(body);
  } catch {
    res.writeHead(500).end();
  }
});

const listen = () => new Promise((resolve, reject) => {
  server.once('error', reject);
  server.listen(0, '127.0.0.1', () => resolve(server.address().port));
});

const run = (bin, args) => new Promise((resolve, reject) => {
  const child = spawn(bin, args, { cwd: root, stdio: 'inherit' });
  child.once('error', reject);
  child.once('close', (code, signal) => resolve({ code, signal }));
});

async function exportRecaptcha(bin, port) {
  const dump = path.join(root, 'artifacts', 'recaptcha-export-' + Date.now(), 'final.html');
  fs.mkdirSync(path.dirname(dump), { recursive: true });
  const result = await run(bin, [
    'fetch', '--wait-until', 'load', '--wait-ms', '10000',
    '--click-selector-deep', '#rc-anchor-container',
    '--frame-srcdoc',
    '--dump-html-file', dump, '--terminate-ms', '30000',
    `http://127.0.0.1:${port}/recaptcha.html`,
  ]);
  if (result.code !== 0 || result.signal) throw new Error('reCAPTCHA export failed');
  console.log(JSON.stringify({ result: 'RECAPTCHA_EXPORT_COMPLETED', finalHtml: dump }));
}

async function main() {
  const bin = path.resolve(root, process.env.KOKO_BIN || 'zig-out/bin/koko');
  if (!fs.existsSync(bin)) throw new Error('Core executable missing: ' + bin);

  const dump = path.join(root, 'artifacts', 'iframe-snapshot-click-' + Date.now(), 'final.html');
  fs.mkdirSync(path.dirname(dump), { recursive: true });

  try {
    const port = await listen();
    if (process.argv.includes('--recaptcha-export')) return await exportRecaptcha(bin, port);
    const result = await run(bin, [
      'fetch', '--wait-until', 'load', '--wait-ms', '10000',
      '--click-selector-deep', '#rc-anchor-container',
      '--frame-srcdoc', '--strip-mode', 'js',
      '--dump-html-file', dump, '--terminate-ms', '30000',
      `http://127.0.0.1:${port}/iframe-click.html`,
    ]);
    if (result.code !== 0 || result.signal) throw new Error('Core fetch failed');

    const html = fs.readFileSync(dump, 'utf8');
    if (!html.includes(expected)) throw new Error('Expected iframe click text is missing');
    console.log(JSON.stringify({ result: 'PASS', finalHtml: dump, expected }));
  } finally {
    if (server.listening) await new Promise(resolve => server.close(resolve));
  }
}

main().catch(error => {
  console.error(JSON.stringify({ result: 'FAIL', reason: error.message }));
  process.exitCode = 1;
});
