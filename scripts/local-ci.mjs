#!/usr/bin/env node
import { spawn } from 'node:child_process';
import { mkdirSync, mkdtempSync } from 'node:fs';
import { join, resolve } from 'node:path';
import { fileURLToPath } from 'node:url';

const root = fileURLToPath(new URL('../', import.meta.url));
const [mode = 'quick', ...flags] = process.argv.slice(2);
const allowed = new Set(['--plan', '--stress', '--coverage']);
if (!['quick', 'full', 'runtime'].includes(mode) ||
    flags.some(flag => !allowed.has(flag)) ||
    (flags.includes('--stress') && mode !== 'runtime') ||
    (flags.includes('--coverage') && mode !== 'full')) {
  console.error('Usage: node scripts/local-ci.mjs [quick|full|runtime] [--plan] [--stress (runtime only)] [--coverage (full only)]');
  process.exit(2);
}
if (Number(process.versions.node.split('.')[0]) < 22) {
  console.error('Local CI requires Node.js >= 22');
  process.exit(2);
}

const env = { ...process.env, KOKO_DISABLE_TELEMETRY: 'true' };
// Match the unfiltered CI build/test environment unless a step specifies a filter.
delete env.TEST_FILTER;
const zig = env.ZIG || 'zig';
const node = process.execPath;
const npm = process.env.npm_execpath
  ? [node, process.env.npm_execpath]
  : ['npm'];
const v8 = (...args) => [node, 'scripts/build-with-v8.mjs', ...args];
const requiredTests = [
  'V8 migration: WebAPI registration and receiver smoke',
  'V8 migration: interceptor return ABI',
  'V8 migration: detached iframe cancels async callbacks',
  'V8 migration: microtask order during iframe append',
  'V8 migration: cross-origin iframe teardown',
];
const steps = [
  { name: 'Generated binding drift', cmd: [node, 'compatibility/bindings/generate.mjs', '--check'] },
  { name: 'Architecture audit (working tree)', cmd: [node, 'scripts/architecture.mjs', '--base', 'HEAD'] },
  { name: 'Format', cmd: [zig, 'fmt', '--check', 'src', 'build.zig', 'build.zig.zon'] },
  { name: 'WebIDL compiler integration', cmd: [zig, 'build', 'webidl-check', '-Doptimize=Debug'] },
  { name: 'Generated WebIDL binding integration', cmd: [zig, 'build', 'webidl-bindings-check', '-Doptimize=Debug'] },
  { name: 'Verify pinned V8', cmd: v8('verify') },
  { name: 'Compile check', cmd: v8('check') },
];
if (mode !== 'quick') {
  steps.push({ name: 'Build executable', cmd: v8('dev') });
}
if (mode === 'full') {
  steps.push(
    { name: 'Migration regression tests', cmd: v8('test'), env: { TEST_FILTER: 'V8 migration' }, required: requiredTests },
    { name: 'Deterministic native tests', cmd: v8('test') },
    { name: 'Independent engine smoke', cmd: v8('engine-smoke') },
  );
}
if (mode !== 'quick') {
  steps.push({ name: 'Install Node dependencies', cmd: [...npm, 'ci', '--ignore-scripts'] });
}
if (mode === 'full') {
  steps.push(
    { name: 'Benchmark unit tests', cmd: [...npm, 'run', 'benchmark:test'] },
    { name: 'Compatibility framework unit tests', cmd: [...npm, 'run', 'compatibility:test'] },
  );
}
if (mode === 'full' && flags.includes('--coverage')) {
  steps.push(
    { name: 'SPA Core source coverage', cmd: [...npm, 'run', 'coverage:spa'] },
    { name: 'SPA Core coverage gate', cmd: [...npm, 'run', 'coverage:gate'] },
  );
}
if (mode === 'runtime') {
  steps.push({ name: 'Runtime smoke gate', benchmark: 'smoke' });
  if (flags.includes('--stress')) {
    steps.push({ name: 'Runtime stress benchmark', benchmark: 'stress' });
  }
}

if (flags.includes('--plan')) {
  console.log('Local CI: ' + mode + '\n' + steps.map(step => '- ' + step.name).join('\n'));
  process.exit(0);
}

function run(step, cmd, extraEnv = {}) {
  return new Promise((resolveRun, reject) => {
    const capture = Boolean(step.required);
    let output = '';
    const child = spawn(cmd[0], cmd.slice(1), {
      cwd: root,
      env: { ...env, ...step.env, ...extraEnv },
      stdio: capture ? ['inherit', 'pipe', 'pipe'] : 'inherit',
    });
    if (capture) {
      for (const [stream, destination] of [[child.stdout, process.stdout], [child.stderr, process.stderr]]) {
        stream.setEncoding('utf8');
        stream.on('data', chunk => { output += chunk; destination.write(chunk); });
      }
    }
    child.once('error', reject);
    child.once('close', (code, signal) => {
      if (code !== 0) {
        reject(new Error('exit ' + (signal || code)));
        return;
      }
      const missing = (step.required || []).filter(name => !output.includes(name));
      if (missing.length) {
        reject(new Error('Missing migration test evidence: ' + missing.join(', ')));
        return;
      }
      resolveRun();
    });
  });
}

let current = 'Prepare cache';
const start = Date.now();
try {
  mkdirSync(join(root, '.zig-cache', 'tmp'), { recursive: true });
  mkdirSync(join(root, '.koko-cache'), { recursive: true });
  let evidence;
  for (const step of steps) {
    current = step.name;
    const t = Date.now();
    console.log('\n[local-ci] START ' + current);
    if (step.benchmark) {
      if (!evidence) {
        const base = resolve(root, 'bench-results');
        mkdirSync(base, { recursive: true });
        evidence = mkdtempSync(join(base, 'local-ci-'));
        console.log('[local-ci] evidence: ' + evidence);
      }
      await run(step, ['bash', 'scripts/migration-benchmark.sh', step.benchmark, join(evidence, step.benchmark)], {
        KOKO_BIN: join(root, 'zig-out', 'bin', 'koko'),
        KOKO_OPTIMIZE: 'Debug',
      });
    } else {
      await run(step, step.cmd);
    }
    console.log('[local-ci] PASS ' + current + ' (' + ((Date.now() - t) / 1000).toFixed(1) + 's)');
  }
  console.log('\n[local-ci] PASS ' + mode + ' (' + ((Date.now() - start) / 1000).toFixed(1) + 's)');
} catch (error) {
  console.error('\n[local-ci] FAIL ' + current + ': ' + error.message);
  process.exitCode = 1;
}
