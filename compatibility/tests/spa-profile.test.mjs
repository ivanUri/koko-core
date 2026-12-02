import assert from "node:assert/strict";
import test from "node:test";
import {parseWebIDL} from "../webidl/parser.mjs";
import {resolveDefinitions} from "../webidl/resolver.mjs";
import {selectProfile} from "../profile/spa.mjs";
import {buildReport,validateReport} from "../report/classify.mjs";
import {evaluateGate} from "../regression/gate.mjs";
test("SPA scope limits broad interfaces and preserves the full inventory",()=>{
  const full={...resolveDefinitions({definitions:parseWebIDL(`
    [Exposed=Window] interface Window { undefined fetch(); undefined experimentalGPU(); };
    [Exposed=Window] interface NodeList { readonly attribute unsigned long length; };
    [Exposed=Window] interface GPUDevice { undefined destroy(); };
    [Exposed=Window] interface Worker { constructor(); };
    [Exposed=Worker] interface WorkerOnly { undefined f(); };
  `),includes:[],source:"fixture",context:"Window"}),source:"fixture",kind:"webidl-inventory"};
  const core=selectProfile(full,"spa-core");
  assert.equal(core.definitions.length,2);
  assert.deepEqual(core.members.map(m=>m.name).sort(),["fetch","length"]);
  assert.equal(full.definitions.length,5);
  assert.ok(selectProfile(full,"spa-extended").definitions.some(d=>d.name==="Worker"));
  assert.equal(selectProfile(full,"full"),full);
  assert.equal(core.profileHash,selectProfile(full,"spa-core").profileHash);
  assert.equal(validateReport(buildReport({expected:core,actual:{interfaces:[]}})).apis.length,4);
  assert.throws(()=>selectProfile(full,"invalid"));
  assert.equal(evaluateGate({metadata:{profile:"spa-core",profileHash:core.profileHash}},{metadata:{profile:"full"}}).pass,false);
});
