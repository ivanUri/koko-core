#!/usr/bin/env node
'use strict';

// End-to-end Koko Core CLI test of a normal local iframe button.
// Self-contained loopback fixture. No CDP, external widget or npm dependency.
const http = require('node:http');
const { spawn } = require('node:child_process');
const { randomBytes } = require('node:crypto');
const fs = require('node:fs');
const path = require('node:path');

const root = path.resolve(__dirname, '..');
const successText = '✓ Xác minh test thành công!';
const nonce = randomBytes(16).toString('hex');
const args = process.argv.slice(2);
const started = Date.now();
function log(stage, details = {}) {
  console.log('[' + new Date().toISOString() + ' +' + (Date.now() - started) + 'ms] [' + stage + '] ' + JSON.stringify(details));
}
function requireOk(condition, message) {
  if (!condition) throw new Error(message);
}

// The child is an ordinary form-control fixture. It reports the actual native
// event sequence; no .click(), synthetic dispatchEvent(), or success injection.
const child = '<!doctype html><html lang="vi"><meta charset="utf-8">' +
  '<style>html,body{margin:0;padding:0}#confirm{display:block;box-sizing:border-box;width:200px;height:80px;margin:24px}</style>' +
  '<body><button id="confirm" type="button">Xác nhận nội dung local</button><script>' +
  '(' + function (id) {
    const button = document.getElementById('confirm');
    const events = [];
    const sequence = ['pointerdown', 'mousedown', 'pointerup', 'mouseup', 'click'];
    for (const type of sequence) button.addEventListener(type, event => {
      events.push({ type: event.type, trusted: event.isTrusted === true });
      if (type !== 'click') return;
      const valid = events.length === sequence.length &&
        events.every((item, i) => item.type === sequence[i] && item.trusted);
      if (valid) button.setAttribute('data-confirmed', id);
      parent.postMessage({ kind: 'local-confirmation', id, valid, events }, location.origin);
    });
    parent.postMessage({ kind: 'local-ready', id }, location.origin);
  }.toString() + ')(' + JSON.stringify(nonce) + ');</script></body></html>';

const parentPage = '<!doctype html><html lang="vi"><meta charset="utf-8">' +
  '<style>body{margin:24px}iframe{display:block;box-sizing:content-box;width:320px;height:160px;border:4px solid #888;padding:0}[hidden]{display:none!important}</style>' +
  '<body><h1>Local iframe integration</h1><output id="status" data-state="loading">loading</output>' +
  '<p id="success-message" role="status" hidden></p><script>' +
  '(' + function (id, message) {
    const status = document.getElementById('status');
    const success = document.getElementById('success-message');
    const frame = document.createElement('iframe');
    frame.id = 'test-frame';
    frame.title = 'Local form control';
    let parentEvents = 0;
    for (const type of ['pointerdown', 'mousedown', 'pointerup', 'mouseup', 'click']) {
      document.addEventListener(type, () => {
        parentEvents++;
        status.setAttribute('data-parent-events', String(parentEvents));
      }, true);
    }
    status.setAttribute('data-parent-events', '0');
    window.addEventListener('message', event => {
      if (event.origin !== location.origin || event.source !== frame.contentWindow || event.data?.id !== id) return;
      if (event.data.kind === 'local-ready') {
        if (status.getAttribute('data-state') !== 'loading' || !success.hasAttribute('hidden') || success.textContent !== '') return;
        status.setAttribute('data-state', 'ready');
        status.textContent = 'ready';
        frame.setAttribute('data-ready', 'true');
        return;
      }
      if (event.data.kind !== 'local-confirmation') return;
      const trace = (event.data.events || []).map(item => item.type).join(',');
      status.setAttribute('data-events', trace);
      if (status.getAttribute('data-state') !== 'ready' || !event.data.valid || parentEvents !== 0 ||
          frame.contentDocument?.getElementById('confirm')?.getAttribute('data-confirmed') !== id) {
        status.setAttribute('data-state', 'failed');
        status.textContent = 'invalid event sequence or frame ownership';
        return;
      }
      success.textContent = message;
      success.setAttribute('data-run', id);
      success.removeAttribute('hidden');
      status.setAttribute('data-state', 'verified');
      status.textContent = 'verified: local confirmation callback received';
    });
    frame.src = '/child';
    document.body.appendChild(frame);
  }.toString() + ')(' + JSON.stringify(nonce) + ',' + JSON.stringify(successText) + ');</script></body></html>';

const requests = [];
const server = http.createServer((req, res) => {
  requests.push(req.url);
  log('http', { method: req.method, path: req.url });
  const body = req.url === '/' ? parentPage : req.url === '/child' ? child : null;
  if (req.method !== 'GET' || body === null) {
    res.writeHead(404);
    return res.end();
  }
  res.writeHead(200, {
    'Content-Type': 'text/html; charset=utf-8',
    'Cache-Control': 'no-store',
    'Content-Security-Policy': "default-src 'none'; script-src 'unsafe-inline'; style-src 'unsafe-inline'; frame-src 'self'; frame-ancestors 'self'; base-uri 'none'",
  });
  res.end(body);
});

function listen() {
  return new Promise((resolve, reject) => {
    server.once('error', reject);
    server.listen(0, '127.0.0.1', () => resolve(server.address().port));
  });
}

function runCore(bin, command, logs) {
  return new Promise((resolve, reject) => {
    log('core.spawn', { bin, command });
    const process = spawn(bin, command, { cwd: root, stdio: ['ignore', 'pipe', 'pipe'] });
    let output = '';
    let timedOut = false;
    const timeout = setTimeout(() => {
      timedOut = true;
      process.kill('SIGKILL');
    }, 45000);
    for (const stream of [process.stdout, process.stderr]) {
      stream.on('data', chunk => {
        output += chunk.toString();
        console.error(chunk.toString().trimEnd());
      });
    }
    process.once('error', error => { clearTimeout(timeout); reject(error); });
    process.once('close', (code, signal) => {
      clearTimeout(timeout);
      fs.writeFileSync(logs, output, 'utf8');
      resolve({ code, signal, timedOut });
    });
  });
}

function attributes(tag) {
  const result = new Map();
  const body = tag.replace(/^<[\w-]+/, '').replace(/>$/, '');
  for (const match of body.matchAll(/([^\s=/>]+)(?:\s*=\s*(?:"([^"]*)"|'([^']*)'|([^\s>]+)))?/g)) {
    result.set(match[1].toLowerCase(), match[2] ?? match[3] ?? match[4] ?? '');
  }
  return result;
}

async function main() {
  if (args.includes('--help')) {
    console.log('Usage: node labs/test-iframe-integration.js [--bin=/path/to/koko]');
    return;
  }
  for (const arg of args) requireOk(arg.startsWith('--bin=') && arg.length > 6, 'Unsupported argument: ' + arg);
  const bin = path.resolve(root, args.find(arg => arg.startsWith('--bin='))?.slice(6) || process.env.KOKO_BIN || 'zig-out/bin/koko');
  requireOk(fs.existsSync(bin), 'Koko executable not found; build the Core first: ' + bin);
  const artifacts = path.join(root, 'artifacts', 'iframe-integration-' + nonce);
  fs.mkdirSync(artifacts, { recursive: true });
  const dump = path.join(artifacts, 'final.html');
  const logs = path.join(artifacts, 'core.log');

  try {
    const port = await listen();
    const url = 'http://127.0.0.1:' + port + '/';
    log('fixture.ready', { url, artifacts });
    // Wait for the child to initialize, then request one coordinate click
    // through the native Core CLI. This expression only reads DOM state.
    const predicate = '(() => {' +
      'const s=document.getElementById("success-message"), o=document.getElementById("status");' +
      'return !!s && !!o && o.getAttribute("data-state")==="verified" && ' +
      'o.getAttribute("data-parent-events")==="0" && s.getAttribute("data-run")===' + JSON.stringify(nonce) +
      ' && s.textContent===' + JSON.stringify(successText) +
      ' && !s.hasAttribute("hidden") && getComputedStyle(s).display!=="none" && getComputedStyle(s).visibility==="visible";' +
      '})()';
    const result = await runCore(bin, [
      'fetch', '--wait-ms', '10000', '--wait-until', 'load',
      '--wait-selector', '#test-frame[data-ready="true"]',
      '--click-selector', '#test-frame', '--click-offset-x', '80', '--click-offset-y', '60',
      '--wait-script', predicate, '--strip-mode', 'js,css', '--dump-html-file', dump,
      '--terminate-ms', '30000', url,
    ], logs);
    log('core.exit', result);
    requireOk(!result.timedOut && result.code === 0 && !result.signal, 'Core did not complete successfully; inspect ' + logs);
    requireOk(requests.includes('/') && requests.includes('/child'), 'Parent or child was not loaded');
    requireOk(fs.existsSync(dump), 'Final DOM snapshot missing');

    const html = fs.readFileSync(dump, 'utf8');
    const paragraphs = [...html.matchAll(/(<p\b[^>]*>)([\s\S]*?)<\/p\s*>/gi)];
    const match = paragraphs.find(item => attributes(item[1]).get('id') === 'success-message');
    requireOk(match, 'Success element missing from final HTML');
    const attrs = attributes(match[1]);
    requireOk(!attrs.has('hidden'), 'Success element remains hidden');
    requireOk(attrs.get('data-run') === nonce, 'Success marker does not belong to this run');
    const decoded = match[2].replace(/&#(?:10003|x2713);/gi, '✓').trim();
    requireOk(decoded === successText, 'Unexpected success element text: ' + decoded);
    log('summary', { result: 'PASS', callback: 'verified', parentEvents: 0, finalHtml: dump, coreLog: logs });
    console.log(successText);
  } finally {
    server.closeAllConnections?.();
    await new Promise(resolve => server.close(resolve));
  }
}

main().catch(error => {
  log('summary', { result: 'FAIL', reason: error.message });
  process.exitCode = 1;
});
