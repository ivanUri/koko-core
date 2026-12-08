import {readFile,writeFile} from "node:fs/promises";
import {execFileSync} from "node:child_process";
import {resolve} from "node:path";
import {runWptBatch} from "./runner.mjs";

const root=resolve(process.env.WPT_ROOT??"compatibility/upstream/wpt");
const output=process.argv[2]??"webidl-wpt-results.json";
const manifest=JSON.parse(await readFile(new URL("./webidl-smoke.json",import.meta.url),"utf8"));
const git=(...args)=>execFileSync("git",args,{cwd:root,encoding:"utf8"}).trim();
if(git("rev-parse","HEAD")!==manifest.wptCommit || git("rev-parse","HEAD^{tree}")!==manifest.wptTree ||
   git("status","--porcelain","--untracked-files=all"))
  throw new Error("WPT checkout must match the pinned clean revision in webidl-smoke.json");
if(!process.env.WPT_ADDR)throw new Error("Serve this exact WPT checkout and set WPT_ADDR");
const adapter=new URL("./cdp-adapter.mjs",import.meta.url);
const results=await runWptBatch({ids:manifest.ids,command:process.execPath,
  args:[decodeURIComponent(adapter.pathname),"{test}"],timeoutMs:120000,engine:"koko-cdp"});
await writeFile(output,JSON.stringify({schemaVersion:1,wptCommit:manifest.wptCommit,scope:manifest.scope,
  // Checkout is verified; server correspondence and binary revision must be established by the operator.
  server:process.env.WPT_ADDR,binaryRevision:process.env.KOKO_BUILD_SHA??null,results},null,2)+"\n",{flag:"wx"});
if(results.some(r=>r.status!=="PASS"))process.exitCode=1;
