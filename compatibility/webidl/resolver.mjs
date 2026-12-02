import { createHash } from "node:crypto";
import { stableId } from "../lib/model.mjs";
import { exposureOf, exposedIn } from "./exposure.mjs";
import { describeType } from "./type-system.mjs";

function signature(member) {
  return JSON.stringify([member.kind,member.name??null,!!member.static,
    (member.modifiers??[]).filter(m=>["getter","setter","deleter","legacycaller","stringifier"].includes(m)),
    (member.arguments??[]).map(a=>[a.type,!!a.optional,!!a.variadic])]);
}
function digest(value) { return createHash("sha256").update(value).digest("hex").slice(0,24); }

export function resolveDefinitions({ definitions, includes, source, context }) {
  const groups=new Map(), diagnostics=[];
  for (const definition of definitions) {
    if (!definition.name) { diagnostics.push({kind:"unnamed-definition",source:definition.source}); continue; }
    const key=definition.kind+"/"+definition.name;
    const group=groups.get(key)??[];
    group.push(definition); groups.set(key,group);
  }
  const merged=[];
  for (const group of groups.values()) {
    const bases=group.filter(d=>!d.partial);
    const base=bases[0]??group[0];
    if (bases.length!==1) diagnostics.push({kind:bases.length?"duplicate-base":"missing-base",name:base.name,sources:group.map(d=>d.source)});
    const exposure=exposureOf(base.extendedAttributes);
    const ownMembers=group.flatMap(d=>(d.members??[]).map(m=>({...m,exposure:exposureOf(m.extendedAttributes,exposureOf(d.extendedAttributes,exposure))})));
    merged.push({...base,id:stableId([source,base.kind,base.name]),partial:false,context,exposure,
      applicable:exposedIn(exposure,context),sources:group.map(d=>d.source),members:ownMembers});
  }
  // Legacy and current specifications can reuse a name across declaration
  // kinds. Do not let a typedef overwrite an interface in the type graph.
  const byName=new Map();
  const interfaces=new Map();
  const declarationsByName=new Map();
  for (const d of merged) {
    const declarations=declarationsByName.get(d.name)??[];
    declarations.push(d);
    declarationsByName.set(d.name,declarations);
    if (d.kind==="interface") interfaces.set(d.name,d);
    if (d.kind==="interface-mixin") continue;
    if (!byName.has(d.name)||d.kind==="interface") byName.set(d.name,d);
  }
  for (const [name,declarations] of declarationsByName) {
    if (declarations.length>1) diagnostics.push({kind:"conflicting-declaration-kinds",name,kinds:declarations.map(d=>d.kind).sort(),sources:declarations.flatMap(d=>d.sources)});
  }
  const mixins=new Map(merged.filter(d=>d.kind==="interface-mixin").map(d=>[d.name,d]));
  for (const include of includes) {
    const target=interfaces.get(include.target), mixin=mixins.get(include.mixin);
    if (!target||!mixin) { diagnostics.push({kind:"unresolved-include",...include}); continue; }
    for (const member of mixin.members) {
      const exposure=exposureOf(member.extendedAttributes,member.exposure.contexts===null?{...target.exposure,secureContext:target.exposure.secureContext||member.exposure.secureContext}:member.exposure);
      target.members.push({...member,exposure,includedFrom:mixin.name,includeSource:include.source});
    }
  }
  for (const d of merged) {
    const chain=[], seen=new Set([d.name]);
    let parent=d.inherited;
    while(parent) {
      if (seen.has(parent)) { diagnostics.push({kind:"inheritance-cycle",name:d.name,parent}); break; }
      chain.push(parent); seen.add(parent);
      const ancestor=merged.find(candidate=>candidate.name===parent&&candidate.kind===d.kind)??byName.get(parent);
      if (!ancestor) { diagnostics.push({kind:"unresolved-parent",name:d.name,parent}); break; }
      parent=ancestor.inherited;
    }
    d.inheritanceChain=chain;
    const unique=new Map();
    for (const m of d.members) {
      const key=signature(m);
      if (unique.has(key)) {
        diagnostics.push({kind:"duplicate-member-signature",name:d.name,member:m.name??m.kind,sources:[unique.get(key).source,m.source]});
        continue;
      }
      // Preserve existing interface member IDs; qualify other owners by kind.
      const owner=d.kind==="interface"?[d.name]:[d.kind,d.name];
      const id=stableId([...owner,m.kind,m.name??"anonymous",digest(key)]);
      unique.set(key,{...m,id,interface:d.name,interfaceId:d.id,category:d.category,context,
        applicable:exposedIn(m.exposure,context),typeDescriptor:describeType(m.type??m.returnType,byName),
        arguments:(m.arguments??[]).map(a=>({...a,typeDescriptor:describeType(a.type,byName)}))});
    }
    d.members=[...unique.values()].sort((a,b)=>a.id.localeCompare(b.id));
    if (d.type) d.typeDescriptor=describeType(d.type,byName,new Set([d.name]));
    if (d.returnType) d.returnTypeDescriptor=describeType(d.returnType,byName);
  }
  merged.sort((a,b)=>a.id.localeCompare(b.id));
  return {definitions:merged,members:merged.flatMap(d=>d.members).sort((a,b)=>a.id.localeCompare(b.id)),diagnostics};
}
