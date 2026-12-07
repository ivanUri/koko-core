// Member-level runtime evidence. Source inventory remains an independent metric.
export function buildMemberPlan(inventory) {
  const owners = new Map(inventory.definitions.filter(d => ["interface","namespace"].includes(d.kind) && d.applicable !== false).map(d => [d.id,d]));
  const plan = [];
  for (const m of inventory.members) {
    const owner = owners.get(m.interfaceId);
    if (!owner || m.applicable === false) continue;
    const supported = ["attribute","operation","constant"].includes(m.kind) && typeof m.name === "string" && !!m.name;
    const unforgeable = (m.extendedAttributes ?? []).some(a => a.name === "LegacyUnforgeable");
    plan.push({id:m.id, owner:owner.name, name:m.name??null, kind:m.kind,
      slot:owner.kind==="namespace" || m.static || m.kind==="constant" ? "static" : "prototype",
      supported, unforgeable, secureContext:!!m.exposure?.secureContext});
  }
  if (new Set(plan.map(m=>m.id)).size!==plan.length) throw new Error("Duplicate member IDs");
  return plan;
}

// This function is serialized to execute inside the fresh target Window.
// Inspect descriptors, not property values. The only instance reads are the
// known Window/Document objects; do not instantiate interfaces or invoke API getters.
function inspectMembers(plan) {
  const own = (o,k) => o == null ? undefined : Object.getOwnPropertyDescriptor(o,k);
  const objectLike = o => o !== null && (typeof o === "object" || typeof o === "function");
  const shape = d => ({
    kind:"value" in d ? (typeof d.value === "function" ? "function" : "data") : "accessor",
    configurable:!!d.configurable, enumerable:!!d.enumerable,
    writable:"writable" in d ? !!d.writable : null,
    getter:typeof d.get==="function", setter:typeof d.set==="function",
    length:typeof d.value==="function" ? d.value.length : null,
  });
  const label = o => {
    const c=own(o,"constructor");
    return c && typeof c.value==="function" ? c.value.name : null;
  };
  function lookup(o,key,location,limit=32) {
    const seen=new Set();
    for(let depth=0;objectLike(o);depth++,o=Object.getPrototypeOf(o)){
      if(depth>=limit || seen.has(o)) throw new Error("Prototype traversal limit");
      seen.add(o);
      const d=own(o,key);
      if(d) return {location,depth,owner:label(o),descriptor:shape(d)};
    }
    return null;
  }
  const result = [];
  for(const m of plan) {
    const base={id:m.id};
    if(!m.supported) {result.push({...base,state:"UNSUPPORTED_PROBE"});continue;}
    try {
      // Global constructors and namespace objects are normally data properties.
      // An accessor global is unknown, not a missing interface.
      let gd, g=globalThis;
      for(let i=0;g && i<32;i++,g=Object.getPrototypeOf(g)){
        gd=own(g,m.owner);if(gd)break;
      }
      const value=gd && "value" in gd ? gd.value : undefined;
      const pd=objectLike(value)?own(value,"prototype"):null;
      const prototype=pd && "value" in pd ? pd.value : null;
      const instance=m.slot==="prototype" ? (m.owner==="Window"?globalThis:m.owner==="Document"?globalThis.document:null) : null;
      const target=m.slot==="static"?value:prototype;
      const declared=objectLike(target)?lookup(target,m.name,m.slot):null;
      const live=objectLike(instance)?lookup(instance,m.name,"instance"):null;
      if(declared || live) result.push({...base,state:"PRESENT",declared,live});
      else if(m.unforgeable && !objectLike(instance) || gd && !("value" in gd) ||
        gd && !objectLike(target) && !objectLike(instance)) result.push({...base,state:"UNKNOWN",declared,live});
      else result.push({...base,state:"ABSENT",declared,live});
    } catch(error) {result.push({...base,state:"UNKNOWN",error:String(error).slice(0,250)});}
  }
  return result;
}
export const memberExpression = plan => "(" + inspectMembers.toString() + ")(" + JSON.stringify(plan) + ")";

export async function collectMembers(evaluate, plan, batchSize=100) {
  if(!Number.isInteger(batchSize)||batchSize<1) throw new Error("Invalid batch size");
  const rows=[];
  for(let i=0;i<plan.length;i+=batchSize){
    const batch=plan.slice(i,i+batchSize);
    const result=await evaluate(memberExpression(batch));
    if(!Array.isArray(result)||result.length!==batch.length||result.some((r,j)=>r?.id!==batch[j].id||
      !["PRESENT","ABSENT","UNKNOWN","UNSUPPORTED_PROBE"].includes(r.state))) throw new Error("Incomplete runtime member capture");
    rows.push(...result);
  }
  return rows;
}

// Deliberately small, fixture-backed semantic probes. A passing example
// proves only this case, not all WebIDL behavior of the member.
export const fixtureHtml='<!doctype html><html><head><title>Koko compatibility fixture</title><script id="compat-script" type="application/json">{}</script></head><body><form id="compat-form"></form><img id="compat-image"><a id="compat-link" href="#compat">link</a></body></html>';
export const behaviorCases = [
  ["body","document.body === document.querySelector('body') && document.body.tagName === 'BODY'"],
  ["head","document.head === document.querySelector('head') && document.head.tagName === 'HEAD'"],
  ["forms","document.forms.length === 1 && document.forms[0].id === 'compat-form'"],
  ["images","document.images.length === 1 && document.images[0].id === 'compat-image'"],
  ["links","document.links.length === 1 && document.links[0].id === 'compat-link'"],
  ["scripts","document.scripts.length === 1 && document.scripts[0].id === 'compat-script'"],
  ["location","document.location === window.location && document.location.href === document.URL"],
];
// These examples deliberately use detached DOM or local in-memory objects.
// They measure selected semantics, not full conformance or site-specific behavior.
export const extraBehaviorCases = [
  ["DOMStringMap","getter","special-operation","(() => { const e=document.createElement('div'); e.setAttribute('data-user-name','Ada'); return e.dataset.userName === 'Ada' && e.dataset.missing === undefined; })()"],
  ["DOMStringMap","setter","special-operation","(() => { const e=document.createElement('div'); e.dataset.userName='Ada'; return e.getAttribute('data-user-name') === 'Ada'; })()"],
  ["DOMStringMap","deleter","special-operation","(() => { const e=document.createElement('div'); e.dataset.userName='Ada'; delete e.dataset.userName; return !e.hasAttribute('data-user-name'); })()"],
  ["FormData","iterable","iterable","(() => { const f=new FormData(); f.append('a','1'); f.append('a','2'); const expected=[['a','1'],['a','2']]; const seen=[]; f.forEach((v,k,o)=>seen.push([k,v,o===f])); return JSON.stringify([...f])===JSON.stringify(expected) && JSON.stringify([...f.entries()])===JSON.stringify(expected) && [...f.keys()].join(',')==='a,a' && [...f.values()].join(',')==='1,2' && JSON.stringify(seen)===JSON.stringify([['a','1',true],['a','2',true]]); })()"],
  ["Headers","iterable","iterable","(() => { const h=new Headers(); h.append('b','2'); h.append('a','1'); h.append('a','3'); const expected=[['a','1, 3'],['b','2']]; const seen=[]; h.forEach((v,k,o)=>seen.push([k,v,o===h])); return JSON.stringify([...h])===JSON.stringify(expected) && JSON.stringify([...h.entries()])===JSON.stringify(expected) && [...h.keys()].join(',')==='a,b' && [...h.values()].join('|')==='1, 3|2' && JSON.stringify(seen)===JSON.stringify([['a','1, 3',true],['b','2',true]]); })()"],
  ["URLSearchParams","iterable","iterable","(() => { const p=new URLSearchParams('a=1&a=2'); const expected=[['a','1'],['a','2']]; const seen=[]; p.forEach((v,k,o)=>seen.push([k,v,o===p])); return JSON.stringify([...p])===JSON.stringify(expected) && JSON.stringify([...p.entries()])===JSON.stringify(expected) && [...p.keys()].join(',')==='a,a' && [...p.values()].join(',')==='1,2' && JSON.stringify(seen)===JSON.stringify([['a','1',true],['a','2',true]]); })()"],
  ["NodeList","iterable","iterable","(() => { const e=document.createElement('div'); e.innerHTML='<b></b><i></i>'; const n=e.querySelectorAll('*'); const tags=a=>Array.from(a,x=>x.tagName).join(','); const seen=[]; n.forEach((v,k,o)=>seen.push([k,v.tagName,o===n])); return tags(n)==='B,I' && tags(n.values())==='B,I' && [...n.keys()].join(',')==='0,1' && JSON.stringify([...n.entries()].map(([k,v])=>[k,v.tagName]))===JSON.stringify([[0,'B'],[1,'I']]) && JSON.stringify(seen)===JSON.stringify([[0,'B',true],[1,'I',true]]); })()"],
  ["ReadableStream","async-iterable","async-iterable","(async () => { const s=new ReadableStream({start(c){c.enqueue(1);c.enqueue(2);c.close();}}); const seen=[]; for await (const v of s) seen.push(v); return seen.join(',')==='1,2' && s.locked===false; })()"],
  ["HTMLInputElement","webkitdirectory","attribute","(() => { const e=document.createElement('input'); e.webkitdirectory=true; const a=e.hasAttribute('webkitdirectory'); e.webkitdirectory=false; return a && !e.hasAttribute('webkitdirectory') && e.webkitdirectory===false; })()"],
  ["InputEvent","isComposing","attribute","(() => { const e=new InputEvent('input',{isComposing:true,data:'x'}); return e.isComposing && e.data==='x' && !e.bubbles && !e.cancelable && !e.composed; })()"],
  ["HTMLInputElement","constructor","constructor","(() => { try { new HTMLInputElement(); return false; } catch(e) { return e instanceof TypeError; } })()"],
];
export async function collectBehavior(evaluate) {
  const ready=await evaluate("document.title === 'Koko compatibility fixture' && !!document.getElementById('compat-form')");
  if(ready!==true) throw new Error("Behavior fixture not loaded");
  const rows=[];
  const cases=[...behaviorCases.map(([name,expression])=>["Document",name,"attribute",expression]),...extraBehaviorCases];
  for(const [owner,name,kind,expression] of cases){
    let result;
    try {
      result=await evaluate("(async () => { try { return { status: (await ("+expression+")) === true ? 'PASS' : 'FAIL' }; } catch(e) { return {status:'FAIL',error:String(e).slice(0,250)}; } })()");
      if(!["PASS","FAIL"].includes(result?.status)) throw new Error("Invalid behavior result");
    } catch(error) {
      result={status:"HARNESS_ERROR",error:String(error).slice(0,250)};
    }
    rows.push({owner,name,kind,caseId:owner==="Document"?"document-fixture/"+name:"local-fixture/"+owner+"/"+name,...result});
  }
  return rows;
}
export function compareMembers(plan, chromium, koko, source, referenceBehavior=[], actualBehavior=[]) {
  function index(rows,label){
    if(!Array.isArray(rows)||rows.length!==plan.length) throw new Error("Incomplete "+label+" member capture");
    const map=new Map(rows.map(r=>[r.id,r]));
    if(map.size!==plan.length||plan.some(p=>!map.has(p.id))) throw new Error("Invalid "+label+" member IDs");
    return map;
  }
  const ref=index(chromium,"Chromium"), actual=index(koko,"Koko");
  const sourceById=new Map(source.apis.map(a=>[a.id,a]));
  const key=x=>x.owner+"."+x.name+"."+(x.kind??"attribute");
  const rb=new Map(referenceBehavior.map(x=>[key(x),x])), ab=new Map(actualBehavior.map(x=>[key(x),x]));
  const placement=x=>x.live??x.declared;
  const entries=plan.map(p=>{
    const c=ref.get(p.id), k=actual.get(p.id), s=sourceById.get(p.id);
    if(!s) throw new Error("Missing source member: "+p.id);
    let verdict;
    if(c.state==="UNSUPPORTED_PROBE"||k.state==="UNSUPPORTED_PROBE") verdict="UNSUPPORTED_PROBE";
    else if(c.state==="UNKNOWN"||k.state==="UNKNOWN") verdict="UNKNOWN";
    else if(c.state!=="PRESENT") verdict=k.state==="PRESENT"?"KOKO_ONLY":"ABSENT_IN_BOTH";
    else if(k.state!=="PRESENT") verdict="MISSING_IN_KOKO";
    else {
      const a=placement(c), b=placement(k);
      verdict=a.location!==b.location || a.depth!==b.depth || a.owner!==b.owner ||
        JSON.stringify(a.descriptor)!==JSON.stringify(b.descriptor) ||
        Boolean(c.declared)!==Boolean(k.declared) || Boolean(c.live)!==Boolean(k.live)
        ? "PRESENT_DESCRIPTOR_DIFFERENCE":"PRESENT_MATCH";
    }
    const behavior=rb.has(key(p)) && ab.has(key(p)) ? {
      reference:rb.get(key(p)),koko:ab.get(key(p)),
      verdict:rb.get(key(p)).status!=="PASS"||!["PASS","FAIL"].includes(ab.get(key(p)).status)?"INCONCLUSIVE":ab.get(key(p)).status==="PASS"?"CASE_PASS":"CASE_FAIL",
    }:null;
    return {...p,sourceStatus:s.status,sourcePlacementCandidate:s.evidence?.placementCandidate??null,chromium:c,koko:k,verdict,behavior,
      sourceMissingRuntimePresent:s.presence===false&&k.state==="PRESENT"};
  });
  const byVerdict={};
  for(const e of entries) byVerdict[e.verdict]=(byVerdict[e.verdict]??0)+1;
  const comparable=entries.filter(e=>e.chromium.state==="PRESENT"&&["PRESENT","ABSENT"].includes(e.koko.state));
  const present=comparable.filter(e=>e.koko.state==="PRESENT").length;
  return {requested:entries.length,comparable:comparable.length,present,
    chromiumRelativePresencePct:comparable.length?Number((100*present/comparable.length).toFixed(2)):null,
    byVerdict,sourceMissingRuntimePresent:entries.filter(e=>e.sourceMissingRuntimePresent).map(e=>e.id),
    behaviorCasesPassed:new Set(entries.filter(e=>e.behavior?.verdict==="CASE_PASS").map(e=>key(e))).size,
    behaviorCasesFailed:new Set(entries.filter(e=>e.behavior?.verdict==="CASE_FAIL").map(e=>key(e))).size,entries};
}
