#!/usr/bin/env node
// Cargo's own persistent, fingerprinted cache; publish only a successful archive.
import { spawnSync } from 'node:child_process';
import { mkdirSync, copyFileSync, renameSync, rmSync, statSync } from 'node:fs';
import { dirname, resolve, join } from 'node:path';
const [manifest, cache, profile, os, arch, output] = process.argv.slice(2);
function fail(message) { console.error('[layout-cache] ' + message); process.exit(1); }
if (!manifest || !cache || !['dev','release'].includes(profile) || !output) fail('invalid arguments');
const hostOs = {darwin:'macos',linux:'linux',win32:'windows'}[process.platform];
const hostArch = {arm64:'aarch64',x64:'x86_64',ia32:'x86',arm:'arm'}[process.arch];
if (os !== hostOs || arch !== hostArch) fail('persistent Cargo mode currently supports native targets only; use the existing build path for other targets');
const rustc = spawnSync(process.env.RUSTC || 'rustc', ['-vV'], {encoding:'utf8'});
if (rustc.error || rustc.status !== 0) fail('cannot determine Rust compiler host: ' + (rustc.error?.message || rustc.stderr));
const host = rustc.stdout.match(/^host: (\S+)$/m)?.[1];
if (!host) fail('missing rustc host');
if (!host.startsWith(arch + '-') || !(os === 'macos' ? host.includes('-apple-darwin') : host.includes('-' + os))) fail('Rust compiler host does not match Zig native target: ' + host);
const targetDir = resolve(cache);
mkdirSync(targetDir, {recursive:true});
console.log('[layout-cache] ' + targetDir + ' target=' + host + ' profile=' + profile);
const result = spawnSync(process.env.CARGO || 'cargo', ['build','--locked','--profile',profile,'--manifest-path',resolve(manifest),'--target',host,'--target-dir',targetDir], {stdio:'inherit'});
if (result.error || result.status !== 0) fail(result.error?.message || 'Cargo failed: ' + (result.signal || result.status));
const archive = join(targetDir, host, profile === 'dev' ? 'debug' : 'release', 'libkoko_layout.a');
if (!statSync(archive).size) fail('empty Cargo archive');
mkdirSync(dirname(resolve(output)), {recursive:true});
const temp = output + '.tmp-' + process.pid;
try { copyFileSync(archive,temp); renameSync(temp,output); }
finally { rmSync(temp,{force:true}); }
console.log('[layout-cache] published ' + output);
