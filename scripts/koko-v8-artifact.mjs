import { createHash } from 'node:crypto';
import { createReadStream } from 'node:fs';

export function identity(lock) {
  const source = lock?.source;
  if (!source?.version || !source?.revision || !source?.zigVersion || !source?.wrapperSha256) {
    throw Error('missing pinned Koko V8 source identity');
  }
  return {
    version: source.version,
    revision: source.revision,
    zigVersion: source.zigVersion,
    wrapperSha256: source.wrapperSha256,
  };
}
export async function sha256(file) {
  const hash = createHash('sha256');
  for await (const chunk of createReadStream(file)) hash.update(chunk);
  return hash.digest('hex');
}
export function platform(os=process.platform, arch=process.arch) {
  const targetOs = {linux:'linux',darwin:'macos'}[os];
  const targetArch = {x64:'x86_64',arm64:'aarch64'}[arch];
  if (!((targetOs==='linux' && targetArch==='x86_64') || (targetOs==='macos' && targetArch==='aarch64'))) throw Error('unsupported prebuilt host: '+os+'/'+arch);
  return {os:targetOs,arch:targetArch,targetAbi:targetOs==='linux'?'gnu':'none'};
}
export function assetName(p,mode) {
  if (!['debug','release'].includes(mode)) throw Error('invalid mode');
  return 'koko-v8-'+p.os+'-'+p.arch+'-'+mode+'.tar.xz';
}
export async function verify(lock, archive, manifest, p, mode) {
  const expected = {schema:2,...identity(lock),...p,debug:mode==='debug',pointerCompression:true,asan:false,tsan:false,sandbox:false,intl:true,icu4x:false,temporal:false,rust:false,snapshotSha256:null,archiveSha256:await sha256(archive)};
  for (const [key,value] of Object.entries(expected)) if(manifest[key]!==value) throw Error('V8 artifact mismatch: '+key);
}
