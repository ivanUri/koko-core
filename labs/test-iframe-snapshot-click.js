#!/usr/bin/env node
'use strict';

const http = require('node:http');
const { spawn } = require('node:child_process');
const fs = require('node:fs');
const path = require('node:path');
const { randomBytes } = require('node:crypto');

const root = path.resolve(__dirname, '..');
const runId = randomBytes(12).toString('hex');
const started = Date.now();

// ==================== CONFIG ====================

const CONFIG = {
  bin: 'zig-out/bin/koko',
  page: '/iframe-click.html',
  selector: '.recaptcha-checkbox-border',
  waitMs: 10000,
  terminateMs: 30000,
  processTimeoutMs: 45000,
};

// =================================================

const routes = new Map([
  ['/iframe-click.html', 'iframe-click.html'],
  ['/iframe.html', 'iframe.html'],
  ['/app.css', 'app.css'],
]);

function check(condition, message) {
  if (!condition) throw new Error(message);
}

function log(stage, data) {
  console.log(
    `[${stage} +${Date.now() - started}ms]`,
    JSON.stringify(data)
  );
}

const server = http.createServer((req, res) => {
  const file = routes.get(req.url);

  if (req.method !== 'GET' || !file) {
    res.writeHead(404);
    return res.end();
  }

  try {
    const body = fs.readFileSync(
      path.join(root, 'labs', file)
    );

    res.writeHead(200, {
      'Content-Type': file.endsWith('.css')
        ? 'text/css; charset=utf-8'
        : 'text/html; charset=utf-8',
      'Content-Length': body.length,
      'Cache-Control': 'no-store',
      'Content-Security-Policy':
        "default-src 'self' data:; " +
        "script-src 'self' 'unsafe-inline'; " +
        "style-src 'self' 'unsafe-inline' data:; " +
        "frame-src 'self'; " +
        "connect-src 'none'; " +
        "form-action 'none'",
    });

    res.end(body);

  } catch (error) {
    log('server.error', {
      file,
      message: error.message,
    });

    res.writeHead(500);
    res.end();
  }
});

function listen() {
  return new Promise((resolve, reject) => {
    server.once('error', reject);

    server.listen(0, '127.0.0.1', () => {
      resolve(server.address().port);
    });
  });
}

function runCore(bin, command) {
  return new Promise((resolve, reject) => {
    log('core.spawn', { bin, command });

    const proc = spawn(bin, command, {
      cwd: root,
      stdio: ['ignore', 'inherit', 'inherit'],
    });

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

      resolve({
        code,
        signal,
        timedOut,
      });
    });
  });
}

async function main() {
  const bin = path.resolve(root, CONFIG.bin);

  check(
    fs.existsSync(bin),
    'Core executable missing: ' + bin
  );

  const dir = path.join(
    root,
    'artifacts',
    'iframe-snapshot-click-' + runId
  );

  fs.mkdirSync(dir, { recursive: true });

  const dump = path.join(dir, 'final.html');

  try {
    const port = await listen();

    const url =
      `http://127.0.0.1:${port}${CONFIG.page}`;

    log('test.start', {
      url,
      selector: CONFIG.selector,
    });

    const exit = await runCore(bin, [
      'fetch',

      '--wait-until', 'load',
      '--wait-ms', String(CONFIG.waitMs),

      '--click-selector-deep', CONFIG.selector,

      '--frame-srcdoc',
      '--strip-mode', 'js',

      '--dump-html-file', dump,
      '--terminate-ms', String(CONFIG.terminateMs),

      url,
    ]);

    log('core.exit', exit);

    check(
      exit.code === 0 &&
      !exit.signal &&
      !exit.timedOut,
      'Core action failed'
    );

    check(
      fs.existsSync(dump),
      'Missing Core HTML export'
    );

    log('summary', {
      result: 'EXPORT_COMPLETED',
      selector: CONFIG.selector,
      finalHtml: dump,
    });

  } catch (error) {
    log('summary', {
      result: 'FAIL',
      reason: error.message,
      finalHtml: fs.existsSync(dump) ? dump : null,
    });

    process.exitCode = 1;

  } finally {
    server.closeAllConnections?.();

    await new Promise(resolve => {
      server.close(resolve);
    });
  }
}

main().catch(error => {
  log('error', {
    message: error.message,
  });

  process.exitCode = 1;
});