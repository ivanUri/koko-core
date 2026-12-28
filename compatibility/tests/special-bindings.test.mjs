import test from "node:test";
import assert from "node:assert/strict";
import {parseWebIDL} from "../webidl/parser.mjs";
import {resolveDefinitions} from "../webidl/resolver.mjs";
import {buildReport,validateReport} from "../report/classify.mjs";
import {generateTasks} from "../tasks/generate.mjs";

test("escaped operation names, anonymous special operations, async iterable and stringifier",()=>{
  const d=parseWebIDL(`interface X {
    static X _any(sequence<X> values);
    getter DOMString (DOMString key);
    setter undefined (DOMString key, DOMString value);
    deleter undefined (DOMString key);
    getter DOMString item(unsigned long index);
    async_iterable<any>(optional boolean preventCancel = false);
    stringifier;
  };`)[0].members;
  assert.deepEqual(d.map(m=>[m.kind,m.name]),[["operation","any"],["special-operation","getter"],["special-operation","setter"],["special-operation","deleter"],["operation","item"],["async-iterable","async-iterable"],["stringifier","toString"]]);
  assert.equal(d[1].returnType,"DOMString");
  assert.equal(d[5].arguments[0].name,"preventCancel");
});
test("composite native binding evidence is partial, not verified or missing",()=>{
  const expected={source:"fixture",...resolveDefinitions({definitions:parseWebIDL("interface X { iterable<DOMString>; stringifier; getter DOMString (DOMString key); };"),includes:[],source:"fixture",context:"Window"})};
  const actual={interfaces:[{name:"X",members:[{name:"symbol_iterator",kind:"iterator"},{name:"toString",kind:"operation"},{name:"[]",kind:"namedIndexed",binding:{targets:["get","null","null"]}}]}]};
  const report=validateReport(buildReport({expected,actual}));
  assert.equal(report.apis.find(a=>a.name==="X.iterable").status,"PARTIAL");
  assert.equal(report.apis.find(a=>a.name==="X.getter").status,"PARTIAL");
  assert.equal(report.apis.find(a=>a.name==="X.toString").status,"IMPLEMENTED_UNVERIFIED");
  assert.equal(report.metrics.api.behaviorVerified,0);
});
test("indexed bridge bindings satisfy WebIDL special getter and setter identities",()=>{
  const expected={source:"fixture",...resolveDefinitions({definitions:parseWebIDL("interface X { getter DOMString (unsigned long index); setter undefined (unsigned long index, DOMString value); };"),includes:[],source:"fixture",context:"Window"})};
  const actual={interfaces:[{name:"X",members:[{name:"[int]",kind:"indexedWithSetterDeleter",binding:{factory:"bridge.indexedWithSetterDeleter",targets:["X.get", "null", "X.set", "null"]}}]}]};
  const report=validateReport(buildReport({expected,actual}));
  assert.equal(report.apis.find(a=>a.name==="X.getter").presence,true);
  assert.equal(report.apis.find(a=>a.name==="X.setter").presence,true);
});
test("task grouping does not split one interface across categories",()=>{
  const tasks=generateTasks({apis:[{id:"a",name:"X.a",interface:"X",category:"DOM",status:"MISSING"},{id:"b",name:"X.b",interface:"X",category:"OTHER",status:"STUB"}]});
  assert.equal(tasks.length,1);
  assert.deepEqual(tasks[0].statusCounts,{MISSING:1,STUB:1});
});
