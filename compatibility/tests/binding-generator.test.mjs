import test from "node:test";
import assert from "node:assert/strict";
import { validatePolicy, verifyInventory, renderBlock, updateSource } from "../bindings/generate.mjs";

const group = { interface: "HTMLExampleElement", zigType: "Example", file: "src/core/webapi/modules/element/html/Example.zig", members: ["charset"] };
const policy = { schemaVersion: 1, context: "Window", webrefCommit: "a".repeat(40), groups: [group] };
const member = { name: "charset", kind: "attribute", type: "DOMString", applicable: true, static: false, readonly: false, extendedAttributes: [{name:"Reflect"}, {name:"CEReactions"}] };
const inventory = m => ({kind:"webidl-inventory",context:"Window",definitions:[{kind:"interface",name:group.interface,applicable:true,members:[m]}]});
const source = 'const AttributeReflection = @import("AttributeReflection.zig");\npub const JsApi = struct {\n' + renderBlock(group) + '\n    pub const Meta = struct { pub const name = "HTMLExampleElement"; };\n};\n';

test("generates deterministic native bindings and preserves manual declarations", () => {
  assert.equal(updateSource(source, group), source);
  const changed = source.replace("AttributeReflection.String(Example", "AttributeReflection.String(Wrong");
  assert.equal(updateSource(changed, group), source);
  assert.throws(() => updateSource(source.replace("    pub const Meta", '    pub const charset = bridge.accessor(foo, bar, .{});\n    pub const Meta'), group), /Duplicate manual/);
  assert.throws(() => updateSource(source.replace("BEGIN GENERATED", "BEGIN BROKEN"), group), /Invalid generated region/);
  assert.match(renderBlock({...group,members:["align"]}), /pub const @"align"/);
});

test("requires an explicit allowlist and rejects changed IDL semantics", () => {
  assert.equal(validatePolicy(policy), policy);
  verifyInventory(policy, inventory(member));
  for (const m of [
    {...member,readonly:true}, {...member,type:"USVString"}, {...member,type:"DOMString?"},
    {...member,static:true}, {...member,applicable:false}, {...member,extendedAttributes:[]},
    {...member,extendedAttributes:[{name:"Reflect"},{name:"LegacyNullToEmptyString"}]},
    {...member,extendedAttributes:[{name:"Reflect",value:"different"}]},
  ]) assert.throws(() => verifyInventory(policy, inventory(m)), /Unsupported or changed IDL/);
  assert.throws(() => validatePolicy({...policy, groups:[{...group,file:"../../outside.zig"}]}), /Invalid/);
  assert.throws(() => validatePolicy({...policy, groups:[{...group,members:["charset","charset"]}]}), /Invalid/);
});

test("v2 emits typed reflected bindings with explicit content names",()=>{
  const g={...group,members:[{name:"noWrap",type:"boolean",attribute:"nowrap"},{name:"chOff",type:"DOMString",attribute:"charoff"}]};
  const p={...policy,schemaVersion:2,groups:[g]};
  const bool={...member,name:"noWrap",type:"boolean"};
  const alias={...member,name:"chOff",extendedAttributes:[{name:"Reflect",value:'"charoff"'},{name:"CEReactions"}]};
  const inv={...inventory(bool),definitions:[{...inventory(bool).definitions[0],members:[bool,alias]}]};
  verifyInventory(p,inv);
  assert.match(renderBlock(g),/AttributeReflection.Boolean\(Example, "nowrap"\)/);
  assert.match(renderBlock(g),/AttributeReflection.String\(Example, "charoff"\)/);
  assert.throws(()=>verifyInventory(p,{...inv,definitions:[{...inv.definitions[0],members:[bool,{...alias,extendedAttributes:[{name:"Reflect"}]}]}]}),/Unsupported or changed IDL/);
  assert.throws(()=>verifyInventory(p,{...inv,definitions:[{...inv.definitions[0],members:[bool,{...alias,typeAnnotations:{extendedAttributes:[{name:"LegacyNullToEmptyString"}]}}]}]}),/Unsupported or changed IDL/);
  assert.throws(()=>validatePolicy({...p,groups:[{...g,members:[{name:"noWrap",type:"boolean",attribute:"../invalid"}]}]}),/Invalid/);
});
