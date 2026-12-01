#!/usr/bin/env node
'use strict';

// Native Koko Core iframe-routing fixture.
//
// This loads the checked-in labs/iframe.html snapshot locally and verifies
// that a native coordinate click reaches the child document. It deliberately
// does not submit, solve, or claim verification for a real CAPTCHA.
const http = require('node:http');
const { spawn } = require('node:child_process');
const fs = require('node:fs');
const path = require('node:path');
const { randomBytes } = require('node:crypto');

const root = path.resolve(__dirname, '..');
const args = process.argv.slice(2);
const runId = randomBytes(12).toString('hex');
const started = Date.now();

function log(stage, details = {}) {
  console.log('[' + new Date().toISOString() + ' +' + (Date.now() - started) + 'ms] [' + stage + '] ' + JSON.stringify(details));
}

function requireOk(condition, message) {
  if (!condition) throw new Error(message);
}

function option(prefix, fallback) {
  const value = args.find(arg => arg.startsWith(prefix));
  return value ? value.slice(prefix.length) : fallback;
}

const iframeSource = fs.readFileSync(path.join(root, 'labs', 'iframe.html'), 'utf8');
const parentSource = fs.readFileSync(path.join(root, 'labs', 'iframe-click.html'), 'utf8');
const iframeProbe = '<script>' +
  '(' + function (id) {
    const expected = ['pointerdown', 'mousedown', 'pointerup', 'mouseup', 'click'];
    const events = [];
    function report(kind, extra) {
      parent.postMessage({ kind, id, ...extra }, location.origin);
    }
    for (const type of expected) {
      document.addEventListener(type, event => {
        events.push({ type: event.type, trusted: event.isTrusted === true });
        if (type !== 'click') return;
        report('iframe-snapshot-click', {
          events,
          insideDocument: event.view === window,
          targetTag: event.target?.tagName || '',
          targetId: event.target?.id || '',
        });
      }, true);
    }
    function reportReady() {
      report('iframe-snapshot-ready', {
        hasAnchor: !!document.getElementById('recaptcha-anchor'),
      });
    }
    if (document.readyState === 'loading') document.addEventListener('DOMContentLoaded', reportReady, { once: true });
    else reportReady();
  }.toString() + ')(' + JSON.stringify(runId) + ');</script>';
// Keep the checked-in snapshot as the source document. The probe is test-only
// instrumentation in the HTTP response and is not written back to the file.
const iframeHtml = Buffer.from(iframeSource.replace(/<body>/i, '<body>' + iframeProbe));
const appCss = fs.readFileSync(path.join(root, 'labs', 'app.css'));
const server = http.createServer((request, response) => {
  let body;
  let contentType = 'text/html; charset=utf-8';
  if (request.method !== 'GET') {
    response.writeHead(405);
    return response.end();
  }
  if (request.url === '/') body = parentSource.replaceAll('__KOKO_RUN_ID_VALUE__', runId);
  else if (request.url === '/iframe.html') body = iframeHtml;
  else if (request.url === '/app.css') {
    body = appCss;
    contentType = 'text/css; charset=utf-8';
  }
  if (body === undefined) {
    response.writeHead(404);
    return response.end();
  }
  if (typeof body === 'string') body = Buffer.from(body, 'utf8');
  response.writeHead(200, {
    'Cache-Control': 'no-store',
    'Content-Type': contentType,
    'Content-Length': body.length,
    // Keep the fixture local and deterministic. The snapshot's inline script
    // is allowed to parse, but no network resource is needed for this test.
    'Content-Security-Policy': "default-src 'self' data:; script-src 'self' 'unsafe-inline'; style-src 'self' 'unsafe-inline' data:; font-src 'self' data:; img-src 'self' data:; frame-src 'self'",
  });
  response.end(body);
});

function listen() {
  return new Promise((resolve, reject) => {
    server.once('error', reject);
    server.listen(0, '127.0.0.1', () => resolve(server.address().port));
  });
}

function runCore(bin, command, logFile) {
  return new Promise((resolve, reject) => {
    log('core.spawn', { bin, command });
    const child = spawn(bin, command, { cwd: root, stdio: ['ignore', 'pipe', 'pipe'] });
    let output = '';
    const timeout = setTimeout(() => child.kill('SIGKILL'), 45000);
    for (const stream of [child.stdout, child.stderr]) {
      stream.on('data', chunk => {
        const text = chunk.toString();
        output += text;
        process.stderr.write(text);
      });
    }
    child.once('error', error => {
      clearTimeout(timeout);
      reject(error);
    });
    child.once('close', (code, signal) => {
      clearTimeout(timeout);
      fs.writeFileSync(logFile, output, 'utf8');
      resolve({ code, signal });
    });
  });
}

async function main() {
  if (args.includes('--help')) {
    console.log('Usage: node labs/test-iframe-snapshot-click.js [--bin=/absolute/path/to/koko]');
    return;
  }
  for (const arg of args) {
    requireOk(arg.startsWith('--bin=') || arg === '--help', 'Unsupported option: ' + arg);
  }
  requireOk(fs.existsSync(path.join(root, 'labs', 'iframe.html')), 'Missing labs/iframe.html');
  requireOk(fs.existsSync(path.join(root, 'labs', 'app.css')), 'Missing labs/app.css');
  requireOk(fs.existsSync(path.join(root, 'labs', 'iframe-click.html')), 'Missing labs/iframe-click.html');
  const bin = path.resolve(option('--bin=', process.env.KOKO_BIN || 'zig-out/bin/koko'));
  requireOk(fs.existsSync(bin), 'Koko executable not found: ' + bin);

  const artifacts = path.join(root, 'artifacts', 'iframe-snapshot-click-' + runId);
  fs.mkdirSync(artifacts, { recursive: true });
  const dump = path.join(artifacts, 'final.html');
  const logFile = path.join(artifacts, 'core.log');

  try {
    const port = await listen();
    const url = 'http://127.0.0.1:' + port + '/';
    log('fixture.ready', { url, source: 'labs/iframe.html', artifacts });
    const predicate = '(() => {' +
      'const s=document.getElementById("status");' +
      'return !!s && s.getAttribute("data-state")==="clicked" && ' +
      's.getAttribute("data-run")===' + JSON.stringify(runId) + ' && ' +
      's.getAttribute("data-events")==="pointerdown,mousedown,pointerup,mouseup,click" && ' +
      's.getAttribute("data-target-reached")==="true";' +
      '})()';
    const result = await runCore(bin, [
      'fetch', '--wait-until', 'load', '--wait-ms', '10000',
      '--wait-selector', '#captcha-frame', '--click-selector', '#captcha-frame',
      '--click-offset-x', '20', '--click-offset-y', '38',
      '--wait-script', predicate, '--dump-html-file', dump,
      '--terminate-ms', '30000', url,
    ], logFile);
    requireOk(result.code === 0 && !result.signal, 'Core did not complete successfully; inspect ' + logFile);
    requireOk(fs.existsSync(dump), 'Final DOM snapshot missing: ' + dump);
    // Preserve the Core's parent DOM exactly as returned. The copied child
    // source is a replay fixture, not a captured runtime checkbox state.
    const html = fs.readFileSync(dump, 'utf8');
    requireOk(/data-state="clicked"/.test(html), 'Final DOM does not prove iframe click delivery');
    requireOk(/data-events="pointerdown,mousedown,pointerup,mouseup,click"/.test(html), 'Final DOM has incomplete native event trace');
    requireOk(/data-target-reached="true"/.test(html), 'Final DOM does not prove the click was delivered inside the iframe document');
    const clickResult = path.join(artifacts, 'click-result.html');
    fs.copyFileSync(dump, clickResult);
    fs.copyFileSync(path.join(root, 'labs', 'iframe.html'), path.join(artifacts, 'iframe-source.html'));
    fs.writeFileSync(path.join(artifacts, 'iframe.html'), iframeHtml);
    fs.copyFileSync(path.join(root, 'labs', 'app.css'), path.join(artifacts, 'app.css'));
    // Write a separate reusable fixture, never reset the recorded result.
    const replay = path.join(artifacts, 'replay.html');
    fs.writeFileSync(replay, parentSource.replaceAll('__KOKO_RUN_ID_VALUE__', runId), 'utf8');
    log('summary', {
      result: 'PASS',
      scope: 'NATIVE_IFRAME_CLICK_ROUTING_ONLY',
      captchaVerification: false,
      source: 'labs/iframe.html',
      finalHtml: dump,
      clickResult,
      replayHtml: replay,
      exportedIframeSource: path.join(artifacts, 'iframe.html'),
      childRuntimeStateCaptured: false,
      coreLog: logFile,
    });
  } finally {
    server.closeAllConnections?.();
    await new Promise(resolve => server.close(resolve));
  }
}

main().catch(error => {
  log('summary', { result: 'FAIL', reason: error.message, stack: error.stack });
  process.exitCode = 1;
});
