#!/usr/bin/env node
// Explicit opt-in to the pinned experimental Koko V8 release.
import { createWriteStream, readFileSync, mkdirSync, mkdtempSync, existsSync, renameSync, rmSync, openSync, closeSync } from 'node:fs';
import { join, resolve } from 'node:path';
import { Readable } from 'node:stream';
import { pipeline } from 'node:stream/promises';
import { spawnSync } from 'node:child_process';
import { identity, platform, assetName, sha256, verify } from './koko-v8-artifact.mjs';
const root=resolve(import.meta.dirname,'..');
const wrapper=join(root,'vendor/v8-wrapper');
const lock=JSON.parse(readFileSync(join(root,'scripts/koko-v8-lock.json'),'utf8'));
const args=process.argv.slice(2);
const modeArg=args[0]?.startsWith('--mode=')?args.shift().slice(7):'release';
const mode=modeArg;
if(!['debug','release'].includes(mode)) throw Error('mode must be debug or release');
const step=args.shift()||'dev';
if(!['verify','dev','check','test','run','benchmark','install','deps','engine-build','engine-smoke'].includes(step)) throw Error('unsupported step: '+step);
const split=args.indexOf('--');
const buildArgs=split===-1?args:args.slice(0,split);
if(buildArgs.some(x=>/^(-D(?:target|cpu|dynamic-linker|optimize|deps-optimize|dev|prebuilt_v8_path|snapshot_path|strict-prebuilt-v8|v8_enable_pointer_compression|v8_missing_shims|asan|tsan|csan)(?:=|$)|-f(?:no-)?incremental)/.test(x))) throw Error('prebuilt profile flags are managed by this command; use source build for custom targets, snapshots, sanitizers or incremental mode');
const p=platform(), id=identity(wrapper), asset=assetName(p,mode);
if(lock.repository!=='ivanUri/koko-v8'||!/^v[0-9]+\.[0-9]+\.[0-9]+$/.test(lock.tag)||!(/^[a-f0-9]{40}$/).test(lock.producerCommit)) throw Error('invalid koko-v8 release lock');
const pinnedDigest=lock.assets?.[asset];
if(!pinnedDigest||!(/^[a-f0-9]{64}$/).test(pinnedDigest)) throw Error('No published pinned V8 artifact for '+asset+'; use a source build or publish and pin this profile.');
const zig=process.env.ZIG||'zig';
const version=spawnSync(zig,['version'],{encoding:'utf8'});
if(version.status!==0||version.stdout.trim()!==id.zigVersion) throw Error('required Zig '+id.zigVersion);
const cache=join(root,'.koko-cache','prebuilt-v8',lock.tag,lock.producerCommit,id.wrapperSha256,p.os+'-'+p.arch+'-'+mode);
const archive=join(cache,'libc_v8.a');
async function check(a) {
  const m=JSON.parse(readFileSync(a+'.abi.json','utf8'));
  if(m.producerCommit!==lock.producerCommit) throw Error('unexpected producer commit');
  await verify(wrapper,a,m,p,mode);
}
if(existsSync(cache)) {
  await check(archive);
} else {
  const parent=resolve(cache,'..'); mkdirSync(parent,{recursive:true});
  const tmp=mkdtempSync(join(parent,'.download-'));
  try {
    const url='https://github.com/'+lock.repository+'/releases/download/'+lock.tag+'/'+asset;
    const sum=await fetch(url+'.sha256');
    if(!sum.ok) throw Error('Koko V8 release asset unavailable ('+sum.status+'). Publish the tested release and update scripts/koko-v8-lock.json; source build remains available.');
    const expected=(await sum.text()).trim().match(/^([a-f0-9]{64})\s+\*?(\S+)$/);
    if(!expected||expected[2]!==asset) throw Error('invalid asset checksum');
    if(expected[1]!==pinnedDigest) throw Error('release checksum differs from pinned asset digest');
    const response=await fetch(url);
    if(!response.ok||!response.body) throw Error('asset download failed: '+response.status);
    const tar=join(tmp,asset);
    await pipeline(Readable.fromWeb(response.body),createWriteStream(tar,{flags:'wx'}));
    if(await sha256(tar)!==expected[1]) throw Error('asset checksum mismatch');
    // Extract only named members to fixed filenames, never arbitrary archive paths.
    for(const name of ['libc_v8.a','libc_v8.a.abi.json','args.gn']) {
      const fd=openSync(join(tmp,name),'wx');
      try {
        const result=spawnSync('tar',['-xJOf',tar,name],{stdio:['ignore',fd,'inherit']});
        if(result.error||result.status!==0) throw result.error||Error('archive extraction failed: '+name);
      } finally {closeSync(fd);}
    }
    await check(join(tmp,'libc_v8.a'));
    rmSync(tar);
    try {renameSync(tmp,cache);} catch(e) {if(!existsSync(cache)) throw e; await check(archive);}
  } finally {rmSync(tmp,{recursive:true,force:true});}
}
console.error('[koko-v8] verified '+archive);
if(step==='verify') process.exit(0);
const opt=mode==='debug'?'debug':'fast';
const engineArgs=step==='engine-build'||step==='engine-smoke'?['-Dengine-only=true']:[];
const result=spawnSync(zig,['build',step,...engineArgs,'-Doptimize=debug','-Ddeps-optimize='+opt,'-Ddev=true','-Dprebuilt_v8_path='+archive,'-Dstrict-prebuilt-v8=true','-Dv8_enable_pointer_compression=true','-Dv8_missing_shims=false','-fno-incremental',...args],{cwd:root,stdio:'inherit'});
if(result.error) throw result.error;
process.exitCode=result.status??1;
