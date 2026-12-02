#!/usr/bin/env node
'use strict';

// Offline regression for ordinary HTML iframe selector actions and snapshot
// export. No external scripts, captured challenge widgets, or network targets.
const http = require('node:http');
const { spawn } = require('node:child_process');
const fs = require('node:fs');
const path = require('node:path');
const { randomBytes } = require('node:crypto');

const root = path.resolve(__dirname, '..');
const runId = randomBytes(12).toString('hex');
const started = Date.now();
const sequence = ['pointerdown', 'mousedown', 'pointerup', 'mouseup', 'click'];
const expectedTrace = sequence.join(',');
const CONFIG = {
  bin: 'zig-out/bin/koko',
  selector: '#snapshot-action',
  waitMs: 10000,
  terminateMs: 30000,
  processTimeoutMs: 45000,
};

function check(condition, message) {
  if (!condition) throw new Error(message);
}

function log(stage, data) {
  console.log('[' + stage + ' +' + (Date.now() - started) + 'ms]', JSON.stringify(data));
}

// Each fixture has its own event ownership assertions. The child reports
// only events actually delivered by the runtime; no synthetic activation.
const parentPage = '<!doctype html><html><head><meta charset="utf-8">' +
  '<title>Local iframe snapshot regression</title><link rel="stylesheet" href="/fixture.css"></head>' +
  '<body><output id="snapshot-status" data-state="loading" data-parent-events="0">loading</output>' +
  '<iframe id="snapshot-frame" title="Local document" src="/child.html"></iframe><script>' +
  '(' + function (nonce, expected) {
    const status = document.getElementById('snapshot-status');
    const frame = document.getElementById('snapshot-frame');
    let parentEvents = 0;
    for (const type of expected.split(',')) {
      document.addEventListener(type, () => {
        parentEvents++;
        status.setAttribute('data-parent-events', String(parentEvents));
      }, true);
    }
    window.addEventListener('message', event => {
      if (event.origin !== location.origin || event.source !== frame.contentWindow ||
          event.data?.run !== nonce) return;
      const data = event.data;
      if (data.kind === 'ready' && status.getAttribute('data-state') === 'loading') {
        frame.setAttribute('data-ready', 'true');
        status.setAttribute('data-state', 'ready');
        return;
      }
      if (data.kind !== 'activation') return;
      const valid = status.getAttribute('data-state') === 'ready' &&
        data.trace === expected && data.trusted === true && parentEvents === 0 &&
        frame.contentDocument?.getElementById('snapshot-action')?.getAttribute('data-run') === nonce;
      status.setAttribute('data-events', data.trace);
      status.setAttribute('data-state', valid ? 'clicked' : 'failed');
      status.textContent = valid ? 'Local iframe action received' : 'Invalid event sequence or owner';
      if (valid) status.setAttribute('data-run', nonce);
    });
  }.toString() + ')(' + JSON.stringify(runId) + ',' + JSON.stringify(expectedTrace) + ');</script></body></html>';

const childPage = '<!doctype html><html><head><meta charset="utf-8">' +
  '<title>Local snapshot child</title><link rel="stylesheet" href="/fixture.css"></head>' +
  '<body><button id="snapshot-action" type="button">Open local document</button><script>' +
  '(' + function (nonce, expected) {
    const button = document.getElementById('snapshot-action');
    const events = [];
    for (const type of expected.split(',')) button.addEventListener(type, event => {
      events.push({ type: event.type, trusted: event.isTrusted === true });
      if (type !== 'click') return;
      const trace = events.map(item => item.type).join(',');
      const trusted = events.every(item => item.trusted);
      if (trace === expected && trusted) button.setAttribute('data-run', nonce);
      parent.postMessage({ kind: 'activation', run: nonce, trace, trusted }, location.origin);
    });
    parent.postMessage({ kind: 'ready', run: nonce }, location.origin);
  }.toString() + ')(' + JSON.stringify(runId) + ',' + JSON.stringify(expectedTrace) + ');</script></body></html>';

const css = 'html,body{margin:0;padding:0}body{padding:16px}' +
  '#snapshot-frame{display:block;width:320px;height:160px;border:4px solid #888;padding:0}' +
  '#snapshot-status{display:block;margin-bottom:12px}' +
  '#snapshot-action{display:block;box-sizing:border-box;width:200px;height:64px;margin:12px}';

const routes = new Map([
  ['/iframe-click.html', ['text/html; charset=utf-8', parentPage]],
  ['/child.html', ['text/html; charset=utf-8', childPage]],
  ['/fixture.css', ['text/css; charset=utf-8', css]],
]);
const requests = new Set();

const server = http.createServer((req, res) => {
  const route = routes.get(req.url);
  if (req.method !== 'GET' || !route) {
    res.writeHead(404);
    return res.end();
  }
  requests.add(req.url);
  const [type, body] = route;
  res.writeHead(200, {
    'Content-Type': type,
    'Content-Length': Buffer.byteLength(body),
    'Cache-Control': 'no-store',
    'Content-Security-Policy': "default-src 'none'; script-src 'unsafe-inline'; style-src 'self'; frame-src 'self'; connect-src 'none'; form-action 'none'",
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
    }, CONFIG.processTimeoutMs);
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

function attributes(tag) {
  const result = new Map();
  for (const match of tag.matchAll(/\s+([\w:-]+)(?:\s*=\s*(?:"([^"]*)"|'([^']*)'|([^\s>]+)))?/g)) {
    result.set(match[1].toLowerCase(), match[2] ?? match[3] ?? match[4] ?? '');
  }
  return result;
}

async function main() {
  const bin = path.resolve(root, process.env.KOKO_BIN || CONFIG.bin);
  check(fs.existsSync(bin), 'Core executable missing: ' + bin);
  const dir = path.join(root, 'artifacts', 'iframe-snapshot-click-' + runId);
  fs.mkdirSync(dir, { recursive: true });
  const dump = path.join(dir, 'final.html');

  try {
    const port = await listen();
    const url = 'http://127.0.0.1:' + port + '/iframe-click.html';
    log('test.start', { url, selector: CONFIG.selector, scope: 'local-html-snapshot' });

    const predicate = '(() => {const s=document.getElementById("snapshot-status");' +
      'return !!s && s.getAttribute("data-state")==="clicked" && s.getAttribute("data-parent-events")==="0" && ' +
      's.getAttribute("data-run")===' + JSON.stringify(runId) + ' && ' +
      's.getAttribute("data-events")===' + JSON.stringify(expectedTrace) + ';})()';
    const exit = await runCore(bin, [
      'fetch', '--wait-until', 'load', '--wait-ms', String(CONFIG.waitMs),
      '--wait-selector', '#snapshot-frame[data-ready="true"]',
      '--click-selector-deep', CONFIG.selector, '--wait-script', predicate,
      '--frame-srcdoc', '--strip-mode', 'js',
      '--dump-html-file', dump, '--terminate-ms', String(CONFIG.terminateMs), url,
    ]);
    log('core.exit', exit);
    check(exit.code === 0 && !exit.signal && !exit.timedOut, 'Core action failed');
    check([...routes.keys()].every(route => requests.has(route)), 'Missing fixture resource request');
    check(fs.existsSync(dump), 'Missing Core HTML export');

    const html = fs.readFileSync(dump, 'utf8');
    const status = [...html.matchAll(/<output\b[^>]*>/gi)]
      .map(match => attributes(match[0])).find(attrs => attrs.get('id') === 'snapshot-status');
    check(status, 'Parent status missing in snapshot');
    check(status.get('data-state') === 'clicked', 'Snapshot does not confirm activation');
    check(status.get('data-run') === runId, 'Snapshot run ID mismatch');
    check(status.get('data-events') === expectedTrace, 'Unexpected event sequence');
    check(status.get('data-parent-events') === '0', 'Events leaked to parent document');
    log('summary', { result: 'PASS', scope: 'local-html-snapshot', events: expectedTrace, parentEvents: 0, finalHtml: dump });
  } catch (error) {
    log('summary', { result: 'FAIL', reason: error.message, finalHtml: fs.existsSync(dump) ? dump : null });
    process.exitCode = 1;
  } finally {
    server.closeAllConnections?.();
    if (server.listening) await new Promise(resolve => server.close(resolve));
  }
}

main().catch(error => {
  log('error', { message: error.message });
  process.exitCode = 1;
});
