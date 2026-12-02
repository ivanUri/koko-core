// Structural type descriptors for planning, not WebIDL coercion code.
function splitTopLevel(text, separator) {
  let depth = 0, start = 0;
  const parts = [];
  for (let i = 0; i < text.length; i++) {
    if ("(<[".includes(text[i])) depth++;
    if (")>]".includes(text[i])) depth--;
    if (depth === 0 && text.startsWith(separator, i)) {
      parts.push(text.slice(start, i).trim());
      i += separator.length - 1;
      start = i + 1;
    }
  }
  parts.push(text.slice(start).trim());
  return parts;
}
export function describeType(input, definitions = new Map(), seen = new Set()) {
  if (typeof input !== "string" || !input.trim()) return null;
  let type = input.trim();
  const nullable = type.endsWith("?");
  if (nullable) type = type.slice(0, -1).trim();
  if (type.startsWith("(") && type.endsWith(")")) {
    return { kind:"union", nullable, members:splitTopLevel(type.slice(1,-1)," or ").map(t=>describeType(t,definitions,seen)) };
  }
  const generic = type.match(/^([A-Za-z]\w*)\s*<([\s\S]*)>$/);
  if (generic) return {kind:"generic", name:generic[1], nullable, arguments:splitTopLevel(generic[2],",").map(t=>describeType(t,definitions,seen))};
  const definition=definitions.get(type);
  if (definition?.kind==="typedef") {
    if (seen.has(type)) return {kind:"unresolved",name:type,nullable,reason:"typedef-cycle"};
    return {kind:"typedef",name:type,nullable,target:describeType(definition.type,definitions,new Set([...seen,type]))};
  }
  const builtin=/^(?:any|undefined|void|boolean|byte|octet|(?:unsigned )?(?:short|long(?: long)?)|(?:unrestricted )?(?:float|double)|DOMString|ByteString|USVString|object|symbol|bigint|ArrayBuffer|SharedArrayBuffer|DataView|(?:Uint|Int|Float|BigInt|BigUint)\w*Array|Uint8ClampedArray)$/;
  return {kind:definition?.kind??(builtin.test(type)?"builtin":"unresolved"),name:type,nullable};
}
