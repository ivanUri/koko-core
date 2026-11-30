import test from "node:test";
import assert from "node:assert/strict";
import {searchWeb} from "./google-api.mjs";
test("normalizes results and rejects non-web URLs",async()=>{const r=await searchWeb("kokoio",{apiKey:"test",engineId:"test",fetchImpl:async()=>({ok:true,json:async()=>({items:[{link:"https://example.org",title:"Example"},{link:"javascript:alert(1)"}]})})});assert.equal(r.length,1);assert.equal(r[0].url,"https://example.org/");});
test("denial stops without retry",async()=>{let calls=0;await assert.rejects(searchWeb("kokoio",{apiKey:"test",engineId:"test",fetchImpl:async()=>{calls++;return {ok:false,status:429};}}),/429/);assert.equal(calls,1);});
