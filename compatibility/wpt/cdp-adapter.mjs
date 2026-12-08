import { connectCdp, fetchJson } from "../../bench/common/cdp.mjs";
import { verdict, completionHook } from "./cdp-verdict.mjs";
import { randomUUID } from "node:crypto";
import { setTimeout as sleep } from "node:timers/promises";

const id=process.argv[2];
const base=process.env.WPT_ADDR;
const endpoint=process.env.KOKO_CDP_HTTP??"http://127.0.0.1:9222";
const timeout=Number(process.env.WPT_TEST_TIMEOUT_MS??45000);
let client,sessionId,targetId,contextId,output;
try {
  if (!id?.startsWith("/") || id.startsWith("//") || !base || !Number.isSafeInteger(timeout) || timeout<=0)
    throw new Error("Usage: WPT_ADDR=http://localhost:8000 node compatibility/wpt/cdp-adapter.mjs /test.html");
  const url=new URL(id,base);
  if(url.origin!==new URL(base).origin || !["http:","https:"].includes(url.protocol))
    throw new Error("Invalid WPT test URL");
  const deadline=performance.now()+timeout;
  const left=()=>Math.max(1,Math.min(10000,Math.ceil(deadline-performance.now())));
  const version=await fetchJson(new URL("/json/version",endpoint),left());
  client=await connectCdp(version.webSocketDebuggerUrl,left());
  const send=(method,params={},session)=>client.send(method,params,session,left());
  ({browserContextId:contextId}=await send("Target.createBrowserContext"));
  ({targetId}=await send("Target.createTarget",{url:"about:blank",browserContextId:contextId}));
  ({sessionId}=await send("Target.attachToTarget",{targetId,flatten:true}));
  await send("Page.enable",{},sessionId);
  await send("Runtime.enable",{},sessionId);
  const key="__koko_wpt_"+randomUUID().replaceAll("-","");
  await send("Page.addScriptToEvaluateOnNewDocument",{source:completionHook(key)},sessionId);
  const navigation=await send("Page.navigate",{url:url.href},sessionId);
  if(navigation.errorText)throw new Error(navigation.errorText);
  while(performance.now()<deadline){
    const result=await send("Runtime.evaluate",{expression:"window["+JSON.stringify(key)+"]??null",returnByValue:true},sessionId);
    if(result.exceptionDetails)throw new Error("WPT result evaluation failed");
    if(result.result?.value!=null){output=verdict(id,result.result.value);break;}
    await sleep(50);
  }
  output??={id,status:"TIMEOUT",subtests:[]};
} catch(error){
  output={id:id??"",status:client?.closed?"CRASH":"HARNESS_ERROR",subtests:[],error:String(error)};
} finally {
  if(client){
    if(targetId)await client.send("Target.closeTarget",{targetId},undefined,1000).catch(()=>{});
    if(contextId)await client.send("Target.disposeBrowserContext",{browserContextId:contextId},undefined,1000).catch(()=>{});
    await client.close().catch(()=>{});
  }
}
console.log(JSON.stringify(output));
if(output.status!=="PASS")process.exitCode=1;
