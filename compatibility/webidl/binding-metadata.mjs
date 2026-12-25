// Generate reviewable metadata, not fabricated native implementations.
function hasTypeAnnotations(value) {
  if (Array.isArray(value)) return value.some(hasTypeAnnotations);
  return !!value && (!!value.extendedAttributes?.length || !!value.children?.some(hasTypeAnnotations));
}
export function generateBindingMetadata(inventory) {
  if (!['webidl-inventory', 'webref-curated-inventory'].includes(inventory?.kind) || !Array.isArray(inventory.members)) throw new TypeError("Expected WebIDL inventory");
  const groups = new Map();
  for (const member of inventory.members) {
    if (!["operation", "constructor", "attribute"].includes(member.kind)) continue;
    if (!member.interface || !member.name) continue;
    const key = JSON.stringify([member.interface, member.kind, member.name, !!member.static]);
    const group = groups.get(key) ?? { interface: member.interface, kind: member.kind, name: member.name, static: !!member.static, signatures: [] };
    const args = (member.arguments ?? []).map(a => ({
      name: a.name, type: a.type, optional: !!a.optional, variadic: !!a.variadic,
      default: a.default ?? null, extendedAttributes: a.extendedAttributes ?? [],
      ...(hasTypeAnnotations(a.typeAnnotations) ? {typeAnnotations:a.typeAnnotations} : {}),
    }));
    const signature = {
      arguments: args,
      required: args.filter(a => !a.optional && !a.variadic).length,
      returnType: member.returnType ?? member.type ?? null,
      readonly: !!member.readonly,
      extendedAttributes: member.extendedAttributes ?? [],
      ...(hasTypeAnnotations(member.typeAnnotations) ? {typeAnnotations:member.typeAnnotations} : {}),
    };
    if (!group.signatures.some(s => JSON.stringify(s) === JSON.stringify(signature))) group.signatures.push(signature);
    groups.set(key, group);
  }
  const bindings = [...groups.values()].map(group => {
    group.signatures.sort((a,b) => JSON.stringify(a).localeCompare(JSON.stringify(b), "en"));
    return {...group, length: Math.min(...group.signatures.map(s=>s.required)),
      requiresManualReview: group.signatures.length > 1 || group.signatures.some(s=>hasTypeAnnotations(s.typeAnnotations) || s.arguments.some(a=>a.variadic || a.extendedAttributes.length || hasTypeAnnotations(a.typeAnnotations) || /[<(]/.test(a.type ?? "")))};
  }).sort((a,b)=>JSON.stringify([a.interface,a.kind,a.name,a.static]).localeCompare(JSON.stringify([b.interface,b.kind,b.name,b.static]),"en"));
  return {schemaVersion: 1, kind: "webidl-binding-metadata", source: inventory.source, bindings};
}

function zigString(value) {
  // Zig's string literals have a distinct escape grammar. Encode UTF-8 bytes.
  return '"' + Array.from(Buffer.from(value, "utf8"), b => b === 34 ? '\\"' : b === 92 ? '\\\\' : b >= 32 && b <= 126 ? String.fromCharCode(b) : '\\x' + b.toString(16).padStart(2, "0")).join("") + '"';
}

export function renderZigMetadata(metadata) {
  const rows = metadata.bindings.map(b => '    .{ .interface = ' + zigString(b.interface) + ', .name = ' + zigString(b.name) + ', .kind = ' + zigString(b.kind) + ', .is_static = ' + b.static + ', .length = ' + b.length + ', .manual_review = ' + b.requiresManualReview + ' },');
  return ['// Generated WebIDL metadata; not linked into production by default.',
    'pub const Binding = struct {', '    interface: []const u8,', '    name: []const u8,', '    kind: []const u8,', '    is_static: bool,', '    length: usize,', '    manual_review: bool,', '};',
    'pub const bindings = [_]Binding{', ...rows, '};', ''].join('\n');
}
