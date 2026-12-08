// Adapter from the pinned upstream WebIDL2 AST to the existing inventory model.
// No Zig bindings or API implementations are fabricated here.
import { parse, validate, write } from "webidl2";
import { readFile } from "node:fs/promises";
import { basename, relative } from "node:path";
import { sourceRef } from "../lib/model.mjs";

function firstLine(node, includeAttrs = true) {
  const tokens = Object.values(node.tokens ?? {}).filter(t => t && Number.isInteger(t.line));
  if (includeAttrs) {
    for (const a of node.extAttrs ?? []) {
      const line = firstLine(a, false);
      if (Number.isInteger(line)) tokens.push({line});
    }
  }
  // Return-type tokens may precede the operation name on another line.
  if (node.idlType && typeof node.idlType === "object") {
    for (const type of Array.isArray(node.idlType) ? node.idlType : [node.idlType]) {
      if (type.tokens) tokens.push({line:firstLine(type,includeAttrs)});
    }
  }
  return tokens.length ? Math.min(...tokens.map(t => t.line)) : 1;
}
function attrs(list = []) {
  return Array.from(list, a => {
    const result = {name:a.name};
    if (a.rhs) {
      if (Array.isArray(a.rhs.value)) {
        result.values = a.rhs.value.map(v => v.value);
        result.value = "(" + result.values.join(",") + ")";
      } else result.value = a.rhs.type === "*" ? "*" : a.rhs.value;
    }
    if (a.arguments?.length || (a.params?.tokens?.open && !a.params.rhsIsList)) {
      result.arguments = a.arguments.map(arg => write([arg]).trim().replace(/,$/, "")).join(",");
    }
    return result;
  });
}
function typeText(t) {
  if (!t) throw new Error("Missing WebIDL type");
  const inner = t.union ? "(" + t.idlType.map(typeText).join(" or ") + ")"
    : t.generic ? t.generic + "<" + t.idlType.map(typeText).join(",") + ">" : t.idlType;
  if (typeof inner !== "string") throw new Error("Unsupported WebIDL type shape");
  return inner + (t.nullable ? "?" : "");
}
// Keep type-position annotations separately; flattening them would change
// conversion semantics. The legacy resolver can ignore this optional evidence.
function typeAnnotations(t) {
  return {extendedAttributes:attrs(t?.extAttrs), ...(Array.isArray(t?.idlType)
    ? {children:t.idlType.map(typeAnnotations)} : {})};
}
function defaultText(d) {
  if (!d) return null;
  if (d.expression) return d.expression.map(t => t.value).join("");
  if (d.type === "null") return "null";
  if (d.type === "sequence") return "[]";
  if (d.type === "dictionary") return "{}";
  if (d.type === "string") return JSON.stringify(d.value);
  if (d.type === "Infinity") return d.negative ? "-Infinity" : "Infinity";
  if (d.type === "NaN") return "NaN";
  return String(d.value);
}
function argument(a) {
  return {name:a.name,type:typeText(a.idlType),extendedAttributes:attrs(a.extAttrs),
    typeAnnotations:typeAnnotations(a.idlType),optional:!!a.optional,variadic:!!a.variadic,
    default:defaultText(a.default)};
}
function member(m,file) {
  const modifiers = [];
  if (m.special) modifiers.push(m.special);
  if (m.readonly) modifiers.push("readonly");
  if (m.required) modifiers.push("required");
  if (m.async) modifiers.push("async");
  const result = {raw:write([m]).trim().replace(/;$/, ""),extendedAttributes:attrs(m.extAttrs),
    source:sourceRef(file,firstLine(m)),static:m.special==="static",modifiers:[...new Set(modifiers)].sort()};
  const typed = () => ({type:typeText(m.idlType),typeAnnotations:typeAnnotations(m.idlType)});
  switch(m.type) {
    case "attribute": return {...result,kind:"attribute",name:m.name,...typed(),readonly:!!m.readonly};
    case "const": return {...result,kind:"constant",name:m.name,...typed(),value:m.tokens?.value?.value??defaultText(m.value)};
    case "field": return {...result,kind:"dictionary-member",name:m.name,...typed(),required:!!m.required,default:defaultText(m.default)};
    case "constructor": return {...result,kind:"constructor",name:"constructor",arguments:m.arguments.map(argument)};
    case "operation": {
      if(m.special==="stringifier" && !m.idlType) return {...result,kind:"stringifier",name:"toString",returnType:"DOMString"};
      const special = ["getter","setter","deleter","legacycaller"].includes(m.special) ? m.special : null;
      return {...result,kind:!m.name&&special?"special-operation":"operation",name:m.name||special||"toString",
        ...(special?{special}:{}),returnType:typeText(m.idlType),typeAnnotations:typeAnnotations(m.idlType),
        arguments:m.arguments.map(argument)};
    }
    case "iterable": case "async_iterable": case "maplike": case "setlike": {
      const kind=m.type==="async_iterable"||m.async?"async-iterable":m.type;
      return {...result,kind,name:kind,type:m.idlType.map(typeText).join(","),
        typeAnnotations:m.idlType.map(typeAnnotations),arguments:(m.arguments??[]).map(argument)};
    }
    default: throw new Error(file+": unsupported AST member "+m.type);
  }
}
function definition(d,file) {
  const kind=d.type.replaceAll(" ","-");
  const common={kind,name:d.name,extendedAttributes:attrs(d.extAttrs),source:sourceRef(file,firstLine(d,false))};
  switch(kind) {
    case "interface": case "interface-mixin": case "callback-interface": case "namespace": case "dictionary":
      return {...common,partial:!!d.partial,inherited:d.inheritance??null,members:d.members.map(m=>member(m,file))};
    case "enum": return {...common,values:d.values.map(v=>v.value)};
    case "typedef": return {...common,type:typeText(d.idlType),typeAnnotations:typeAnnotations(d.idlType)};
    case "callback": return {...common,returnType:typeText(d.idlType),typeAnnotations:typeAnnotations(d.idlType),
      arguments:d.arguments.map(argument),default:null};
    default: throw new Error(file+": unsupported AST definition "+d.type);
  }
}
export function parseUpstream(source,file="inline.idl") {
  const ast=parse(source,{sourceName:file});
  return {ast,definitions:ast.filter(d=>d.type!=="includes").map(d=>definition(d,file)),
    includes:ast.filter(d=>d.type==="includes").map(d=>({target:d.target,mixin:d.includes,source:sourceRef(file,firstLine(d,false))}))};
}
export function validateUpstream(ast) {
  return validate(ast).map(d=>({rule:d.ruleName??null,level:d.level??null,message:d.message,sourceName:d.sourceName??null,line:d.line??null}));
}
export async function parseUpstreamFile(file,root=process.cwd()) {
  const name=relative(root,file)||basename(file);
  const {definitions,includes}=parseUpstream(await readFile(file,"utf8"),name);
  return {file:name,definitions,includes};
}
