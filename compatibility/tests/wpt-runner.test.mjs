import assert from "node:assert/strict";
import test from "node:test";
import {runWptTest,parseWptOutput,runWptBatch} from "../wpt/runner.mjs";

test("WPT parser requires matching explicit terminal and preserves subtest failure",()=>{
  assert.equal(parseWptOutput("/a",""),null);
  assert.equal(parseWptOutput("/a",'{"id":"/b","status":"PASS"}'),null);
  const lines=[{action:"test_status",test:"/a",subtest:"one",status:"FAIL"},{action:"test_end",test:"/a",status:"OK"}].map(JSON.stringify).join("\n");
  assert.equal(parseWptOutput("/a",lines).status,"FAIL");
});
test("runner distinguishes actual verdict from zero exit, missing executable and timeout",async()=>{
  const base={id:"/a",command:process.execPath,timeoutMs:1000};
  assert.equal((await runWptTest({...base,args:["-e",'console.log(JSON.stringify({id:"/a",status:"PASS"}))']})).status,"PASS");
  assert.equal((await runWptTest({...base,args:["-e",""]})).status,"HARNESS_ERROR");
  assert.equal((await runWptTest({...base,command:"/no-such-koko-wpt-runner"})).status,"UNSUPPORTED");
  assert.equal((await runWptTest({...base,args:["-e","setInterval(()=>{},1000)"],timeoutMs:100})).status,"TIMEOUT");
});
test("batch substitutes each ID without shell interpolation",async()=>{
  const results=await runWptBatch({ids:["/a","/b"],command:process.execPath,args:["-e",'console.log(JSON.stringify({id:process.argv[1],status:"PASS"}))',"{test}"],timeoutMs:1000});
  assert.deepEqual(results.map(r=>[r.id,r.status]),[["/a","PASS"],["/b","PASS"]]);
});
