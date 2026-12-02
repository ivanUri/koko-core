import { createHash } from "node:crypto";
import { readdir, readFile, stat, mkdir } from "node:fs/promises";
import { dirname, join, resolve } from "node:path";
import { execFile } from "node:child_process";
import { promisify } from "node:util";
import { parseArgs, writeJson } from "../lib/io.mjs";

const exec = promisify(execFile);
const root = resolve((await import("node:url")).fileURLToPath(new URL("../..", import.meta.url)));
const manifestPath = join(root, "compatibility/upstream/manifest.json");

async function git(args, cwd = root) {
  const result = await exec("git", args, { cwd, maxBuffer: 16 * 1024 * 1024 });
  return result.stdout.trim();
}

async function hashTree(directory) {
  const hash = createHash("sha256");
  async function walk(path, prefix) {
    for (const entry of (await readdir(path, { withFileTypes: true })).sort((a, b) => a.name.localeCompare(b.name))) {
      if (entry.name === ".git") continue;
      const child = join(path, entry.name);
      const relative = `${prefix}/${entry.name}`;
      if (entry.isDirectory()) await walk(child, relative);
      else if (entry.isFile()) {
        hash.update(relative);
        hash.update(await readFile(child));
      }
    }
  }
  await walk(directory, "");
  return `sha256:${hash.digest("hex")}`;
}

async function updateRepository(name, repository, locked) {
  const checkout=resolve(root,repository.checkout);
  const target=locked?repository.commit:repository.ref;
  if(locked&&(!/^[0-9a-f]{40}$/.test(target??"")||!repository.contentHash)) throw new Error("No recorded lock for "+name);
  let exists=true;
  try { await stat(join(checkout,".git")); } catch(e) { if(e.code!=="ENOENT") throw e; exists=false; }
  if(!exists) {
    await mkdir(dirname(checkout),{recursive:true});
    await git(["init",checkout]);
    await git(["remote","add","origin",repository.url],checkout);
  } else {
    if(await git(["remote","get-url","origin"],checkout)!==repository.url) throw new Error("Unexpected origin for "+name);
    if(await git(["status","--porcelain","--untracked-files=all"],checkout)) throw new Error("Dirty upstream checkout: "+checkout);
  }
  await git(["fetch","--depth=1","origin",target],checkout);
  const commit=await git(["rev-parse","FETCH_HEAD"],checkout);
  if(locked&&commit!==target) throw new Error("Revision mismatch for "+name);
  await git(["checkout","--detach",commit],checkout);
  const contentHash=await hashTree(checkout);
  if(locked&&contentHash!==repository.contentHash) throw new Error("Content hash mismatch for "+name);
  return {...repository,commit,contentHash};
}
const {options}=parseArgs(process.argv.slice(2));
const locked=options.locked===true;
const manifest=JSON.parse(await readFile(manifestPath,"utf8"));
const names=options.only?String(options.only).split(","):Object.keys(manifest.repositories).filter(n=>!manifest.repositories[n].optional||process.env.KOKO_COMPATIBILITY_INCLUDE_OPTIONAL_UPSTREAM==="1");
if(!names.length||names.some(n=>!Object.hasOwn(manifest.repositories,n))) throw new Error("Unknown upstream repository");
for(const name of names) {
  process.stderr.write((locked?"Restoring ":"Updating ")+name+"\n");
  const result=await updateRepository(name,manifest.repositories[name],locked);
  if(!locked) manifest.repositories[name]=result;
}
if(!locked) {
  manifest.status=Object.values(manifest.repositories).filter(r=>!r.optional).every(r=>r.commit&&r.contentHash)?"fetched":"partially-fetched";
  manifest.updatedAt=new Date().toISOString();
  await writeJson(manifestPath,manifest);
}
process.stdout.write(JSON.stringify(manifest,null,2)+"\n");
