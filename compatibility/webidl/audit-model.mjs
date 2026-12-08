// Pure comparison of parser semantics. Do not discard type-position attributes.
import { isDeepStrictEqual } from "node:util";
const memberFields=["kind","name","interface","interfaceId","category","type","returnType","static","readonly","required","modifiers","special","arguments","default","value","extendedAttributes","typeAnnotations","includedFrom","applicable","exposure"];
const definitionFields=["kind","name","category","inherited","inheritanceChain","partial","applicable","exposure","extendedAttributes","values","type","returnType","default","arguments","typeAnnotations"];

function hasAnnotations(value) {
  if(Array.isArray(value)) return value.some(hasAnnotations);
  return !!value && (!!value.extendedAttributes?.length || !!value.children?.some(hasAnnotations));
}
function projectArgument(arg) {
  const {typeDescriptor,typeAnnotations,...rest}=arg;
  return {...rest,...(hasAnnotations(typeAnnotations)?{typeAnnotations}: {})};
}
function project(value,fields) {
  const out={};
  for(const field of fields) {
    if(value[field]===undefined) continue;
    if(field==="typeAnnotations"&&!hasAnnotations(value[field])) continue;
    out[field]=field==="arguments"?value[field].map(projectArgument):value[field];
  }
  // File provenance affects product profile selection; source line numbers
  // are useful evidence but not a semantic identity.
  if(value.source?.file) out.sourceFile=value.source.file;
  return out;
}
function byId(values,fields) {
  const map=new Map();
  for(const value of values) {
    if(!value.id||map.has(value.id)) throw new Error("Duplicate or absent inventory ID: "+value.id);
    map.set(value.id,project(value,fields));
  }
  return map;
}
function diff(a,b) {
  const missing=[...a.keys()].filter(id=>!b.has(id)).sort().map(id=>({id,before:a.get(id)}));
  const added=[...b.keys()].filter(id=>!a.has(id)).sort().map(id=>({id,after:b.get(id)}));
  const changed=[...a.keys()].filter(id=>b.has(id)&&!isDeepStrictEqual(a.get(id),b.get(id))).sort().map(id=>({id,before:a.get(id),after:b.get(id)}));
  return {beforeCount:a.size,afterCount:b.size,missing,added,changed,equal:!missing.length&&!added.length&&!changed.length};
}
function normalizeIncludes(includes=[]) {
  return includes.map(i=>({target:i.target,mixin:i.mixin,file:i.source?.file??null}))
    .sort((a,b)=>JSON.stringify(a).localeCompare(JSON.stringify(b)));
}
export function compareInventories(before,after) {
  for(const field of ["schemaVersion","contentHash","source","context","profileHash"]) {
    if(before[field]!==after[field]) throw new Error("Incomparable inventory "+field);
  }
  const members=diff(byId(before.members,memberFields),byId(after.members,memberFields));
  const definitions=diff(byId(before.definitions,definitionFields),byId(after.definitions,definitionFields));
  const oldIncludes=normalizeIncludes(before.includes),newIncludes=normalizeIncludes(after.includes);
  const includesChanged=!isDeepStrictEqual(oldIncludes,newIncludes);
  const diagnosticsChanged=!isDeepStrictEqual(before.diagnostics,after.diagnostics);
  return {members,definitions,includesChanged,diagnosticsChanged,
    ...(includesChanged?{includes:{before:oldIncludes,after:newIncludes}}:{}),
    ...(diagnosticsChanged?{diagnostics:{before:before.diagnostics,after:after.diagnostics}}:{}),
    equal:members.equal&&definitions.equal&&!includesChanged&&!diagnosticsChanged};
}
