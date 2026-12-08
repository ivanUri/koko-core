// Read-only migration gate. No coverage baselines are overwritten.
import { buildWebIDLInventory } from "./inventory.mjs";
import { parseUpstreamFile,parseUpstream,validateUpstream } from "./upstream-parser.mjs";
import { compareInventories } from "./audit-model.mjs";
import { selectProfile } from "../profile/spa.mjs";
import { verifyUpstreamLock } from "../upstream/lock.mjs";
import { readFile,writeFile,realpath } from "node:fs/promises";
import { resolve,join } from "node:path";
import { fileURLToPath } from "node:url";
import { execFileSync } from "node:child_process";

const repoRoot=fileURLToPath(new URL("../../",import.meta.url));
const args=process.argv.slice(2),fixture=args[0]==="--fixture";
if(fixture) args.shift();
const [root,output="webidl-audit.json"]=args;
const git=(cwd,...cmd)=>execFileSync("git",cmd,{cwd,encoding:"utf8",maxBuffer:8*1024*1024}).trim();
async function provenance(input) {
  if(fixture) return {source:"fixture",locked:false};
  const manifest=JSON.parse(await readFile(join(repoRoot,"compatibility/upstream/manifest.json"),"utf8"));
  const lock=manifest.repositories.webref;
  const checkout=await realpath(resolve(repoRoot,lock.checkout));
  if(await realpath(input)!==await realpath(join(checkout,"ed/idl"))) throw new Error("Audit requires the locked WebRef ed/idl directory; use --fixture for non-upstream inputs");
  const commit=git(checkout,"rev-parse","HEAD");
  const tree=verifyUpstreamLock("webref",lock,{commit,tree:git(checkout,"rev-parse","HEAD^{tree}"),dirty:!!git(checkout,"status","--porcelain","--untracked-files=all")});
  return {source:"webref",locked:true,commit,tree};
}
if(!root||args.length>2) {
  console.error("Usage: npm run webidl:audit -- [--fixture] <idl-directory> [report.json]");
  process.exitCode=2;
} else {
  try {
    const origin=await provenance(root);
    const contexts=["Window","DedicatedWorker","SharedWorker","ServiceWorker"];
    const results=[];
    let validation=[],contentHash=null;
    for(const context of contexts) {
      const options={root,source:origin.source,context};
      const old=await buildWebIDLInventory(options);
      const next=await buildWebIDLInventory({...options,parseFile:parseUpstreamFile});
      if(contentHash!==null&&contentHash!==old.contentHash) throw new Error("Input changed during audit");
      contentHash=old.contentHash;
      const full=compareInventories(old,next);
      const profiles=context==="Window"?["spa-core","spa-extended"].map(profile=>({profile,...compareInventories(selectProfile(old,profile),selectProfile(next,profile))})):[];
      results.push({context,full,profiles,equal:full.equal&&profiles.every(p=>p.equal)});
      if(context==="Window") {
        const ast=[];
        for(const file of old.files) ast.push(...parseUpstream(await readFile(resolve(root,file),"utf8"),file).ast);
        validation=validateUpstream(ast);
      }
    }
    const finalOrigin=await provenance(root);
    if(JSON.stringify(origin)!==JSON.stringify(finalOrigin)) throw new Error("Upstream provenance changed during audit");
    const equal=results.every(r=>r.equal);
    const report={schemaVersion:2,parser:"webidl2@24.5.0",origin,contentHash,status:equal?"MATCH":"DIFFERENCES",results,validation};
    await writeFile(output,JSON.stringify(report,null,2)+"\n",{flag:"wx"});
    const counts=d=>({equal:d.equal,missing:d.missing.length,added:d.added.length,changed:d.changed.length});
    console.log(JSON.stringify({status:report.status,output,origin,contexts:results.map(r=>({context:r.context,equal:r.equal,members:counts(r.full.members),definitions:counts(r.full.definitions),profiles:r.profiles.map(p=>({profile:p.profile,members:counts(p.members),equal:p.equal})),includesChanged:r.full.includesChanged,diagnosticsChanged:r.full.diagnosticsChanged})),validation:validation.length},null,2));
    process.exitCode=equal?0:1;
  } catch(error) {
    console.error(error);
    process.exitCode=2;
  }
}
