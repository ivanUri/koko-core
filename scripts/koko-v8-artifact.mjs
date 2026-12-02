import { createHash } from 'node:crypto';
import { createReadStream, readFileSync } from 'node:fs';
import { join } from 'node:path';

export const wrapperFiles = ['build.zig','build.zig.zon','build-tools/.gn','build-tools/BUILD.gn','src/binding.cpp','src/binding.h','src/inspector.h','src/inspector_subtypes.zig','src/v8.zig','scripts/native-v8.sh'];
export function identity(root) {
  const source = readFileSync(join(root,'build.zig'),'utf8');
  const version = source.match(/const V8_VERSION:[^=]+=[ \t]*"([^"]+)"/)?.[1];
  const revision = source.match(/const V8_REVISION:[^=]+=[ \t]*"([0-9a-f]{40})"/)?.[1];
  const zig = readFileSync(join(root,'build.zig.zon'),'utf8').match(/\.minimum_zig_version\s*=\s*"([^"]+)"/)?.[1];
  if (!version || !revision || !zig) throw Error('missing pinned wrapper identity');
  const hash = createHash('sha256');
  for (const file of wrapperFiles) {
    const bytes = readFileSync(join(root,file));
    hash.update(file + '\0' + bytes.length + '\0'); hash.update(bytes);
  }
  return {version,revision,zigVersion:zig,wrapperSha256:hash.digest('hex')};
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
export async function verify(root, archive, manifest, p, mode) {
  const expected = {schema:2,...identity(root),...p,debug:mode==='debug',pointerCompression:true,asan:false,tsan:false,sandbox:false,intl:true,icu4x:false,temporal:false,rust:false,snapshotSha256:null,archiveSha256:await sha256(archive)};
  for (const [key,value] of Object.entries(expected)) if(manifest[key]!==value) throw Error('V8 artifact mismatch: '+key);
}
