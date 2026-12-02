#!/usr/bin/env node
// Opt-in development workflow. Incremental builds are never used for release
// or correctness regression verification; Koko incremental mode remains experimental.
import { spawnSync } from 'node:child_process';
import { fileURLToPath } from 'node:url';
import { resolve } from 'node:path';

const root = fileURLToPath(new URL('..', import.meta.url));
const args = process.argv.slice(2);
const separator = args.indexOf('--');
const options = separator < 0 ? args : args.slice(0, separator);
const extra = separator < 0 ? [] : args.slice(separator + 1);
function fail(message) { console.error('[dev-build] ' + message); process.exit(1); }
if (options.includes('--help')) {
  console.log('Usage: node scripts/dev-build.mjs [--check] [--watch] [--incremental] [--zig=PATH] [-- additional Zig build options]');
  process.exit(0);
}
for (const option of options) {
  if (!['--check','--watch','--incremental'].includes(option) && !option.startsWith('--zig=')) fail('unknown option ' + option);
}
if (extra.some(option => /^(-f(no-)?incremental|--watch|--cache-dir(?:=|$)|--prefix(?:=|$)|-p$|-Ddev(?:=|$)|-Doptimize(?:=|$))/.test(option))) {
  fail('use the wrapper options for mode, watch and cache isolation');
}
const zig = options.find(option => option.startsWith('--zig='))?.slice(6) || process.env.ZIG || 'zig';
const incremental = options.includes('--incremental');
const watch = incremental || options.includes('--watch');
const command = ['build', options.includes('--check') ? 'check' : 'dev', ...extra, '-Ddev=true', '-Doptimize=debug'];
if (incremental) {
  command.push('-fincremental', '--cache-dir', resolve(root,'.zig-cache/incremental'), '--prefix', resolve(root,'.koko-cache/incremental-install'));
  console.warn('[dev-build] EXPERIMENTAL incremental mode. Use the normal non-incremental build/test before trusting results.');
} else {
  command.push('-fno-incremental');
}
if (watch) command.push('--watch');
console.log('[dev-build] ' + JSON.stringify([zig,...command]));
const result = spawnSync(zig, command, {cwd:root,stdio:'inherit'});
if (result.error) fail(result.error.message);
process.exitCode = result.status ?? (result.signal === 'SIGINT' ? 130 : 1);
