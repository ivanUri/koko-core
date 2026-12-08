// Read-only migration gate. Compare old/new inventories for identical inputs.
// A difference is review work, not an excuse to silently fall back.
import { buildWebIDLInventory } from "./inventory.mjs";
import { parseUpstreamFile,parseUpstream,validateUpstream } from "./upstream-parser.mjs";
import { readFile,writeFile } from "node:fs/promises";
import { resolve } from "node:path";
import { isDeepStrictEqual } from "node:util";

const [root,output="webidl-audit.json"]=process.argv.slice(2);
if(!root || process.argv.length>4) {
  console.error("Usage: npm run webidl:audit -- <idl-directory> [report.json]");
  process.exitCode=2;
} else {
  try {
    const contexts=["Window","DedicatedWorker","SharedWorker","ServiceWorker"];
    const results=[];
    let validation=[];
    for (const context of contexts) {
      const options={root,source:"webref",context};
      const old=await buildWebIDLInventory(options);
      const next=await buildWebIDLInventory({...options,parseFile:parseUpstreamFile});
      if(old.contentHash!==next.contentHash) throw new Error("Input changed during audit");
      const fields=["kind","name","interface","type","returnType","static","readonly","required","modifiers","special","arguments","default","value","extendedAttributes","includedFrom","applicable","exposure"];
      const cleanArg=a=>Object.fromEntries(Object.entries(a).filter(([k])=>k!=="typeAnnotations"));
      const project=m=>Object.fromEntries(fields.filter(k=>m[k]!==undefined).map(k=>[k,k==="arguments"?m[k].map(cleanArg):m[k]]));
      const a=new Map(old.members.map(m=>[m.id,project(m)])),b=new Map(next.members.map(m=>[m.id,project(m)]));
      const missing=[...a.keys()].filter(id=>!b.has(id)).map(id=>({id,member:a.get(id)}));
      const added=[...b.keys()].filter(id=>!a.has(id)).map(id=>({id,member:b.get(id)}));
      const changed=[...a.keys()].filter(id=>b.has(id)&&!isDeepStrictEqual(a.get(id),b.get(id))).map(id=>({id,before:a.get(id),after:b.get(id)}));
      const defs=inventory=>inventory.definitions.map(d=>Object.fromEntries(["id","kind","name","inherited","inheritanceChain","partial","applicable","exposure","extendedAttributes","values","type","returnType","default","arguments"].filter(k=>d[k]!==undefined).map(k=>[k,k==="arguments"?d[k].map(cleanArg):d[k]]))).sort((a,b)=>String(a.id).localeCompare(String(b.id)));
      const definitionsChanged=!isDeepStrictEqual(defs(old),defs(next));
      const diagnosticsChanged=!isDeepStrictEqual(old.diagnostics,next.diagnostics);
      results.push({context,contentHash:old.contentHash,oldMembers:a.size,newMembers:b.size,missing,added,changed,definitionsChanged,diagnosticsChanged});
      if(context==="Window") {
        const ast=[];
        for(const file of old.files) ast.push(...parseUpstream(await readFile(resolve(root,file),"utf8"),file).ast);
        validation=validateUpstream(ast);
      }
    }
    const equal=results.every(r=>!r.missing.length&&!r.added.length&&!r.changed.length&&!r.definitionsChanged&&!r.diagnosticsChanged);
    // Validator findings are preserved for triage: WebRef may include proposals
    // and legacy forms, so do not equate validation warnings with parser drift.
    const report={schemaVersion:1,parser:"webidl2@24.5.0",status:equal?"MATCH":"DIFFERENCES",results,validation};
    await writeFile(output,JSON.stringify(report,null,2)+"\n",{flag:"wx"});
    console.log(JSON.stringify({status:report.status,output,contexts:results.map(r=>({context:r.context,missing:r.missing.length,added:r.added.length,changed:r.changed.length,definitionsChanged:r.definitionsChanged,diagnosticsChanged:r.diagnosticsChanged})),validation:validation.length},null,2));
    process.exitCode=equal?0:1;
  } catch(error) {
    console.error(error);
    process.exitCode=2;
  }
}
