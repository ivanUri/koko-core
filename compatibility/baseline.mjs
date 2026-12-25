import {execFileSync} from "node:child_process";
import {resolve,join} from "node:path";
import {buildWebIDLInventory} from "./webidl/inventory.mjs";
import {buildWebRefInventory} from "./webref/inventory.mjs";
import {buildKokoInventory} from "./inventory/koko-api-inventory.mjs";
import {buildReport,validateReport} from "./report/classify.mjs";
import {generateTasks} from "./tasks/generate.mjs";
import {renderMarkdown} from "./report/render.mjs";
import {generateBindingMetadata,renderZigMetadata} from "./webidl/binding-metadata.mjs";
import {writeJson,writeText,readJson} from "./lib/io.mjs";
import {selectProfile} from "./profile/spa.mjs";
import {verifyUpstreamLock} from "./upstream/lock.mjs";
import {generateSkeleton} from "./skeleton/generate.mjs";

function git(root,args) {
  return execFileSync("git",args,{cwd:root,encoding:"utf8",maxBuffer:8*1024*1024}).trim();
}
export async function buildBaseline({root,input,output,context="Window",source="webref",profile="full",format="webidl"}) {
  const inputPath=resolve(root,input),out=resolve(root,output);
  const full=format === "webref-curated"
    ? await buildWebRefInventory({root:inputPath,source,context})
    : await buildWebIDLInventory({root:inputPath,source,context});
  const expected=selectProfile(full,profile);
  let upstreamRevision=null,upstreamDirty=null,lockMatches=null,upstreamTreeHash=null;
  try {
    upstreamRevision=git(inputPath,["rev-parse","HEAD"]);
    upstreamDirty=!!git(inputPath,["status","--porcelain","--untracked-files=all"]);
    const lock=await readJson(join(root,"compatibility/upstream/manifest.json"));
    const entry=lock.repositories[source];
    const repoRoot=git(inputPath,["rev-parse","--show-toplevel"]);
    if(entry&&resolve(repoRoot)===resolve(root,entry.checkout)) {
      upstreamTreeHash=verifyUpstreamLock(source,entry,{commit:upstreamRevision,tree:git(inputPath,["rev-parse","HEAD^{tree}"]),dirty:upstreamDirty});
      lockMatches=true;
    } else lockMatches=false;
  } catch { /* non-Git sources may not have upstream provenance */ }
  if(source==="webref"&&lockMatches!==true) throw new Error("WebRef requires a clean checkout matching upstream manifest; run update-upstream first");
  const actual=await buildKokoInventory({root});
  const metadata={scope:"source-inventory-only",context,profile,profileHash:expected.profileHash??null,profileScope:expected.profileScope??null,upstreamRevision,upstreamDirty,lockMatches,upstreamTreeHash,idlContentHash:expected.contentHash,kokoCommit:git(root,["rev-parse","HEAD"]),kokoDirty:!!git(root,["status","--porcelain","--untracked-files=no"]),runtimeVerified:false,inventorySchema:expected.schemaVersion};
  const report=validateReport(buildReport({expected,actual,metadata}));
  report.tasks=generateTasks(report);
  const bindings=generateBindingMetadata(expected);
  for(const [name,value] of Object.entries({"webidl.json":expected,"koko-api.json":actual,"report.json":report,"tasks.json":report.tasks,"bindings.json":bindings})) await writeJson(join(out,name),value);
  await writeText(join(out,"report.md"),renderMarkdown(report));
  await writeText(join(out,"bindings.zig"),renderZigMetadata(bindings));
  const skeleton=await generateSkeleton({expected,actual,report,output:join(out,"skeleton")});
  return {output:out,metadata,metrics:report.metrics,semanticDiagnostics:expected.diagnostics.length,tasks:report.tasks.length,skeleton:skeleton.output};
}
