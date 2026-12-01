import { spawn } from "node:child_process";
import { performance } from "node:perf_hooks";
import { makeTestResult, TEST_STATUSES } from "../lib/model.mjs";

const maxOutput = 2 * 1024 * 1024;
const results = new Set(TEST_STATUSES);

// Adapter protocol: emit JSON lines with {id,status,subtests}. Accept common
// mozlog test_end/test_status records as well. Never infer PASS from exit 0.
export function parseWptOutput(id, output) {
  let terminal = null;
  const subtests = [];
  for (const line of output.split(/\r?\n/)) {
    let value;
    try { value = JSON.parse(line); } catch { continue; }
    if (!value || typeof value !== "object") continue;
    const testId = value.id ?? value.test;
    if (testId !== id) continue;
    if (value.action === "test_status") {
      const status = normalizeStatus(value.status);
      if (status) subtests.push({name: value.subtest ?? "", status});
    } else if (value.action === "test_end" || (!value.action && value.status)) {
      const status = normalizeStatus(value.status);
      if (status) terminal = {status, subtests: value.subtests ?? subtests};
    }
  }
  if (!terminal || !Array.isArray(terminal.subtests)) return null;
  const normalized = terminal.subtests.map(t => ({name: String(t.name ?? t.subtest ?? ""),status:normalizeStatus(t.status)}));
  if (normalized.some(t => !t.status)) return null;
  const failed = normalized.some(t => ["FAIL","TIMEOUT","CRASH","HARNESS_ERROR"].includes(t.status));
  return {status: terminal.status === "PASS" && failed ? "FAIL" : terminal.status, subtests: normalized};
}

function normalizeStatus(value) {
  if (value === "OK") return "PASS";
  if (["ERROR","PRECONDITION_FAILED","INTERNAL-ERROR","NOTRUN"].includes(value)) return "HARNESS_ERROR";
  return results.has(value) ? value : null;
}

export async function runWptTest({id,command,args=[],cwd,timeoutMs=120000,engine=null}={}) {
  if (!id || !command || !Number.isSafeInteger(timeoutMs) || timeoutMs <= 0) throw new TypeError("Invalid WPT runner options");
  const start = performance.now();
  const result = await new Promise(resolve => {
    let child;
    try { child=spawn(command,args,{cwd,stdio:["ignore","pipe","pipe"],shell:false}); }
    catch(error){resolve({status:"HARNESS_ERROR",error:String(error)});return;}
    let stdout="",stderr="",timedOut=false,overflow=false,spawnError=null;
    let size=0, killTimer;
    const collect = (data,kind) => {
      size += data.length;
      if(size>maxOutput){overflow=true;child.kill("SIGKILL");return;}
      if(kind==="stdout") stdout+=data.toString("utf8"); else stderr+=data.toString("utf8");
    };
    child.stdout.on("data",data=>collect(data,"stdout"));
    child.stderr.on("data",data=>collect(data,"stderr"));
    child.on("error",error=>{spawnError=error;});
    const timer=setTimeout(()=>{timedOut=true;child.kill("SIGTERM");killTimer=setTimeout(()=>child.kill("SIGKILL"),1000);},timeoutMs);
    child.once("close",(code,signal)=>{
      clearTimeout(timer);clearTimeout(killTimer);
      const meta={exitCode:code,signal};
      if(spawnError) return resolve({status:spawnError.code==="ENOENT"?"UNSUPPORTED":"HARNESS_ERROR",error:String(spawnError),meta});
      if(timedOut) return resolve({status:"TIMEOUT",error:"Runner deadline exceeded",meta});
      if(overflow) return resolve({status:"HARNESS_ERROR",error:"Runner output limit exceeded",meta});
      if(signal) return resolve({status:"CRASH",error:"Runner terminated: "+signal,meta});
      const parsed=parseWptOutput(id,stdout);
      if(!parsed) return resolve({status:"HARNESS_ERROR",error:"Missing explicit test verdict; "+stderr.slice(-1000),meta});
      if(code!==0 && parsed.status==="PASS") return resolve({status:"HARNESS_ERROR",error:"Runner exited nonzero with PASS verdict",meta});
      return resolve({...parsed,meta});
    });
  });
  return makeTestResult({id,engine,status:result.status,durationMs:Math.round(performance.now()-start),subtests:result.subtests??[],error:result.error??null,command:[command,...args],metadata:result.meta??{}});
}

export async function runWptBatch({ids,command,args=[],cwd,timeoutMs,engine}) {
  const results=[];
  for(const id of ids) {
    const expanded=args.map(a=>a.replaceAll("{test}",id));
    results.push(await runWptTest({id,command,args:expanded,cwd,timeoutMs,engine}));
  }
  return results;
}
