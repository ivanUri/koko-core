#!/usr/bin/env node
'use strict';

// Native Koko Core regression runner. No CDP, browser socket, HTTP server,
// external page, or npm dependencies. The Zig tests own the local DOM fixtures.
const { spawn } = require('node:child_process');
const { existsSync } = require('node:fs');
const { resolve } = require('node:path');
const { StringDecoder } = require('node:string_decoder');

const root = resolve(__dirname, '..');
const started = Date.now();
const args = process.argv.slice(2);
const expected = [
  'InputController: local iframe coordinate routing and native click',
  'InputController: local iframe nested coordinate routing',
];
const filter = 'InputController: local iframe';
const ansi = /\x1b\[[0-?]*[ -/]*[@-~]/g;
let active = null;

function log(tag, data) {
  console.log('[' + new Date().toISOString() + ' +' + (Date.now() - started) + 'ms] [' + tag + '] ' + JSON.stringify(data));
}
function run(zig, command, env, onLine) {
  return new Promise((resolveRun, reject) => {
    log('spawn', { executable: zig, args: command, cwd: root });
    const child = spawn(zig, command, { cwd: root, env, stdio: ['inherit', 'pipe', 'pipe'] });
    active = child;
    for (const [stream, label] of [[child.stdout, 'stdout'], [child.stderr, 'stderr']]) {
      const decoder = new StringDecoder('utf8');
      let buffer = '';
      const emit = line => {
        const clean = line.replace(ansi, '').trimEnd();
        if (clean) {
          log(label, { line: clean });
          onLine?.(clean, line);
        }
      };
      stream.on('data', chunk => {
        buffer += decoder.write(chunk);
        const lines = buffer.split(/\r\n|\r|\n/);
        buffer = lines.pop();
        for (const line of lines) emit(line);
      });
      stream.on('end', () => {
        buffer += decoder.end();
        if (buffer) emit(buffer);
      });
    }
    child.once('error', reject);
    child.once('close', (code, signal) => {
      active = null;
      log('process.exit', { code, signal });
      resolveRun({ code, signal });
    });
  });
}

for (const sig of ['SIGINT', 'SIGTERM']) {
  process.once(sig, () => {
    if (active) active.kill(sig);
    process.exitCode = sig === 'SIGINT' ? 130 : 143;
  });
}

async function main() {
  if (args.includes('--help')) {
    console.log('Usage: node labs/test-iframe-click.js [--local] [--debug] [--standard] [--zig=/absolute/path/to/zig]');
    return;
  }
  for (const arg of args) {
    if (arg !== '--local' && arg !== '--debug' && arg !== '--standard' && !arg.startsWith('--zig=')) {
      throw new Error('Unsupported option: ' + arg + '. Run with --help.');
    }
  }
  const zig = args.find(arg => arg.startsWith('--zig='))?.slice(6) || process.env.ZIG || 'zig';
  const optimize = args.includes('--debug') ? 'Debug' : 'ReleaseFast';
  if (!existsSync(resolve(root, 'build.zig'))) throw new Error('Koko Core build.zig not found: ' + root);
  log('startup', { node: process.version, platform: process.platform, arch: process.arch, root, zig, optimize, filter, mode: 'native-core' });
  log('stage', { name: 'zig-version' });
  const version = await run(zig, ['version'], process.env);
  if (version.code !== 0) throw new Error('Unable to run Zig: ' + (version.signal || version.code));
  log('stage', { name: 'build-and-run-native-tests', expected });
  const seen = new Set();
  const trace = [];
  let summary = null;
  const buildArgs = ['build', 'test', '-Doptimize=' + optimize, '-Dtest-filter=' + filter, '-fno-incremental'];
  if (!args.includes('--standard')) buildArgs.push('-Ddev=true');
  const result = await run(zig, buildArgs, {
    ...process.env,
    TEST_FILTER: filter,
    TEST_VERBOSE: 'true',
    TEST_FAIL_FIRST: 'false',
    METRICS: 'false',
  }, (line, raw) => {
    // The native runner prints one green timing line per passing named test.
    // Reject skipped tests, unrelated matches and zero-test successful builds.
    for (const name of expected) {
      if (line.includes(name + ' (') && /\(\d+(?:\.\d+)?ms\)/.test(line) && raw.includes('\x1b[32m')) {
        if (!seen.has(name)) log('test.pass', { name });
        seen.add(name);
      }
    }
    if (line.includes('[iframe-test]')) trace.push(line);
    const match = line.match(/(\d+) of (\d+) tests? passed/);
    if (match) summary = { passed: Number(match[1]), total: Number(match[2]) };
  });
  const missing = expected.filter(name => !seen.has(name));
  const ok = result.code === 0 && !result.signal && summary !== null &&
    summary.total >= expected.length && summary.passed === summary.total && missing.length === 0;
  log('summary', {
    result: ok ? 'PASS' : 'FAIL',
    nativeExitCode: result.code, signal: result.signal, nativeSummary: summary,
    passedTests: [...seen], missingTests: missing, traceLines: trace.length,
    durationMs: Date.now() - started,
  });
  if (!ok) {
    if (result.code === 0) log('verification.failed', { reason: 'Expected passing native test markers or summary were missing; refusing to report a false PASS.' });
    process.exitCode = result.code && result.code > 0 ? result.code : 2;
  }
}

main().catch(error => {
  log('error', { message: error.message, stack: error.stack });
  process.exitCode = 1;
});
