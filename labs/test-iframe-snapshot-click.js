#!/usr/bin/env node
'use strict';

// Replay the existing offline HTML fixture without changing its source.
// Tests local event delivery only, never CAPTCHA verification.
const http = require('node:http');
const { spawn } = require('node:child_process');
const fs = require('node:fs');
const path = require('node:path');
const { randomBytes } = require('node:crypto');

const root = path.resolve(__dirname, '..');
const args = process.argv.slice(2);
const runId = randomBytes(12).toString('hex');
const started = Date.now();
const sequence = 'pointerdown,mousedown,pointerup,mouseup,click';

function check(condition, message) {
  if (!condition) throw new Error(message);
}
function log(stage, data) {
  console.log('[' + stage + ' +' + (Date.now() - started) + 'ms] ' + JSON.stringify(data));
}

// Only serve these checked-in local files, byte for byte.
// No injection, source substitutions, mock or external proxy.
const routes = new Map([
  ['/', ['iframe-click.html', 'text/html; charset=utf-8']],
  ['/iframe-click.html', ['iframe-click.html', 'text/html; charset=utf-8']],
  ['/iframe.html', ['iframe.html', 'text/html; charset=utf-8']],
  ['/app.css', ['app.css', 'text/css; charset=utf-8']],
]);
const requests = new Set();
const server = http.createServer((req, res) => {
  const route = routes.get(req.url);
  if (req.method !== 'GET' || !route) {
    res.writeHead(404);
    return res.end();
  }
  let body;
  try {
    body = fs.readFileSync(path.join(root, 'labs', route[0]));
  } catch (error) {
    res.writeHead(500);
    return res.end();
  }
  requests.add(req.url);
  res.writeHead(200, {
    'Content-Type': route[1],
    'Content-Length': body.length,
    'Cache-Control': 'no-store',
    'Content-Security-Policy': "default-src 'none'; script-src 'self' 'unsafe-inline'; style-src 'self' 'unsafe-inline' data:; font-src 'self' data:; img-src 'self' data:; frame-src 'self'; connect-src 'none'; form-action 'none'",
  });
  res.end(body);
});

function listen() {
  return new Promise((resolve, reject) => {
    server.once('error', reject);
    server.listen(0, '127.0.0.1', () => resolve(server.address().port));
  });
}

function runCore(bin, command) {
  return new Promise((resolve, reject) => {
    log('core.spawn', { bin, command });
    const proc = spawn(bin, command, { cwd: root, stdio: ['ignore', 'inherit', 'inherit'] });
    let timedOut = false;
    const timer = setTimeout(() => {
      timedOut = true;
      proc.kill('SIGKILL');
    }, 45000);
    proc.once('error', error => {
      clearTimeout(timer);
      reject(error);
    });
    proc.once('close', (code, signal) => {
      clearTimeout(timer);
      resolve({ code, signal, timedOut });
    });
  });
}

function attrs(tag) {
  const values = new Map();
  for (const m of tag.replace(/^<[\w-]+/, '').replace(/>$/, '').matchAll(/([^\s=/>]+)(?:\s*=\s*(?:"([^"]*)"|'([^']*)'|([^\s>]+)))?/g)) {
    values.set(m[1].toLowerCase(), m[2] ?? m[3] ?? m[4] ?? '');
  }
  return values;
}

// Decode one HTML attribute layer for inspection only. The dump is untouched.
function decodeAttribute(value) {
  const entities = { amp: '&', quot: '"', lt: '<', gt: '>', '#13': '\r' };
  return value.replace(/&(amp|quot|lt|gt|#13);/g, (_, name) => entities[name]);
}

async function main() {
  if (args.includes('--help')) {
    console.log('Usage: node labs/test-iframe-snapshot-click.js [--bin=/path/to/koko]');
    return;
  }
  for (const arg of args) check(arg.startsWith('--bin=') && arg.length > 6, 'Unsupported option: ' + arg);
  for (const [name] of routes.values()) check(fs.existsSync(path.join(root, 'labs', name)), 'Missing labs/' + name);
  const bin = path.resolve(root, args.find(a => a.startsWith('--bin='))?.slice(6) || process.env.KOKO_BIN || 'zig-out/bin/koko');
  check(fs.existsSync(bin), 'Core executable missing: ' + bin);
  const dir = path.join(root, 'artifacts', 'iframe-snapshot-click-' + runId);
  fs.mkdirSync(dir, { recursive: true });
  const dump = path.join(dir, 'final.html');

  try {
    const port = await listen();
    const url = 'http://127.0.0.1:' + port + '/iframe-click.html';
    // Read-only observation of the page's existing local event report.
    // Does not assign state, call callbacks or verify any challenge.
    const predicate = '(() => {' +
      'const s=document.getElementById("status");' +
      'return !!s && s.getAttribute("data-state")==="clicked" && ' +
      's.getAttribute("data-events")===' + JSON.stringify(sequence) + ' && ' +
      's.getAttribute("data-target-reached")==="true";' +
      '})()';
    const exit = await runCore(bin, [
      'fetch', '--wait-until', 'load', '--wait-ms', '10000',
      '--wait-selector', '#captcha-frame', '--click-selector', '#captcha-frame',
      '--click-offset-x', '20', '--click-offset-y', '38',
      '--wait-script', predicate, '--frame-srcdoc', '--dump-html-file', dump,
      '--terminate-ms', '30000', url,
    ]);
    log('core.exit', exit);
    check(exit.code === 0 && !exit.signal && !exit.timedOut, 'Core did not complete the local click test');
    check(requests.has('/iframe-click.html') && requests.has('/iframe.html'), 'Parent or child document was not requested');
    check(fs.existsSync(dump), 'Missing Core HTML export');

    // Inspect the actual Core export; never overwrite it or construct HTML.
    const html = fs.readFileSync(dump, 'utf8');
    const status = [...html.matchAll(/<output\b[^>]*>/gi)].map(m => attrs(m[0])).find(a => a.get('id') === 'status');
    check(status && status.get('data-state') === 'clicked' &&
      status.get('data-events') === sequence && status.get('data-target-reached') === 'true',
      'Export does not prove local iframe event delivery');
    const frame = [...html.matchAll(/<iframe\b[^>]*>/gi)].map(m => attrs(m[0])).find(a => a.get('id') === 'captcha-frame');
    check(frame && frame.has('srcdoc') && !frame.has('src'), 'Missing embedded frame snapshot; rebuild Core with --frame-srcdoc support');
    const childHtml = decodeAttribute(frame.get('srcdoc'));
    const childStatus = [...childHtml.matchAll(/<div\b[^>]*>/gi)].map(m => attrs(m[0])).find(a => a.get('id') === 'lab-click-status');
    check(childStatus, 'Export is missing the existing child event report');
    const target = childStatus.get('data-target');
    // The checked-in offline fixture reports which element received the click.
    // A hit somewhere else in the child document is not a successful target test.
    check(childStatus.get('data-state') === 'clicked' && target === 'recaptcha-anchor',
      'Offline fixture did not report the expected checkbox target; received ' + (target || 'none'));
    log('summary', {
      result: 'PASS',
      scope: 'OFFLINE_IFRAME_EVENT_DELIVERY_ONLY',
      childReportedTarget: target || null,
      captchaVerification: false,
      finalHtml: dump,
    });
  } catch (error) {
    log('summary', { result: 'FAIL', reason: error.message, finalHtml: fs.existsSync(dump) ? dump : null });
    process.exitCode = 1;
  } finally {
    server.closeAllConnections?.();
    await new Promise(resolve => server.close(resolve));
  }
}
main().catch(error => {
  log('summary', { result: 'FAIL', reason: error.message });
  process.exitCode = 1;
});
