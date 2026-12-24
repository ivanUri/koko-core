#!/usr/bin/env node
// Record explicit trusted-producer metadata and bind it to artifact hashes.
import { createHash } from 'node:crypto';
import { createReadStream, readFileSync, writeFileSync, renameSync } from 'node:fs';
import { resolve } from 'node:path';
const [action, archive, snapshot, os, arch, optimize, pc, asan, tsan] = process.argv.slice(2);
function fail(message) { throw new Error(message); }
async function sha256(path) {
  const hash = createHash('sha256');
  for await (const chunk of createReadStream(path)) hash.update(chunk);
  return hash.digest('hex');
}
async function main() {
  if (!['record','verify'].includes(action) || !archive || !snapshot || !os || !arch || !['Debug','ReleaseSafe','ReleaseFast','ReleaseSmall'].includes(optimize) || ![pc,asan,tsan].every(x => x === 'true' || x === 'false')) {
    fail('usage: node scripts/v8-prebuilt-profile.mjs record|verify ARCHIVE SNAPSHOT_OR_- OS ARCH OPTIMIZE POINTER_COMPRESSION ASAN TSAN');
  }
  const lock = JSON.parse(readFileSync(new URL('./koko-v8-lock.json',import.meta.url)));
  const source = lock.source;
  if (!source?.version || !source?.revision || !source?.zigVersion || !lock.sourceCommit) fail('missing pinned Koko V8 source identity');
  const metadata = {
    schema: 2, version: source.version, revision: source.revision, os, arch,
    debug: optimize === 'Debug', pointerCompression: pc === 'true',
    asan: asan === 'true', tsan: tsan === 'true', sandbox: tsan === 'true',
    archiveSha256: await sha256(archive),
    snapshotSha256: snapshot === '-' ? null : await sha256(snapshot),
  };
  const sidecar = resolve(archive + '.abi.json');
  if (action === 'record') {
    // Only record from the trusted build that actually produced these files.
    const temp = sidecar + '.tmp-' + process.pid;
    writeFileSync(temp,JSON.stringify(metadata,null,2)+'\n',{flag:'wx'});
    renameSync(temp,sidecar);
    console.log('[v8-profile] recorded ' + sidecar);
  } else {
    const actual = JSON.parse(readFileSync(sidecar,'utf8'));
    for (const [key,value] of Object.entries(metadata)) {
      if (actual[key] !== value) fail('prebuilt V8 profile mismatch: ' + key + ' expected=' + JSON.stringify(value) + ' actual=' + JSON.stringify(actual[key]));
    }
    console.log('[v8-profile] verified ' + sidecar);
  }
}
main().catch(error => { console.error('[v8-profile] ' + error.message); process.exitCode = 1; });
