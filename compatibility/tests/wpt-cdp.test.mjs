import test from "node:test";
import assert from "node:assert/strict";
import {verdict,completionHook} from "../wpt/cdp-verdict.mjs";

test("requires real nonempty harness completion and known statuses",()=>{
  for(const raw of [null,{}, {status:0,tests:[]},{status:99,tests:[{name:"x",status:0}]},{status:0,tests:[{name:"x",status:99}]}])
    assert.equal(verdict("/a",raw).status,"HARNESS_ERROR");
  for(const [status,expected] of [[0,"PASS"],[1,"FAIL"],[2,"TIMEOUT"],[3,"HARNESS_ERROR"],[4,"UNSUPPORTED"]])
    assert.equal(verdict("/a",{status:0,tests:[{name:"test",status}]}).status,expected);
  assert.equal(verdict("/a",{status:2,tests:[{name:"test",status:0}]}).status,"TIMEOUT");
});
test("completion hook registers once and only reports a genuine callback",async()=>{
  const window={};
  window.top=window;
  const pending=[];
  new Function("window","queueMicrotask",completionHook("result"))(window,fn=>pending.push(fn));
  let ready=false,registered=0,finish;
  window.add_completion_callback=fn=>{if(!ready)throw Error("not initialized");registered++;finish=fn;};
  assert.equal(window.result,undefined);
  ready=true;
  for(const fn of pending)fn();
  void window.add_completion_callback;
  assert.equal(registered,1);
  assert.equal(window.result,undefined);
  finish([{name:"one",status:1,message:"failure"}],{status:0});
  assert.equal(verdict("/a",window.result).status,"FAIL");
});
