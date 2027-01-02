#!/usr/bin/env node
// List the Window APIs WebRef defines that a running Koko does not expose.
//
//   node compatibility/coverage.mjs full --output <dir>
//   node compatibility/missing-apis.mjs <dir> <koko binary> <out.md>
//
// The source inventory only reads declarations and misses some of them, so each
// entry is checked in the binary instead. Presence says nothing about behavior.
import { spawn } from 'node:child_process';
import { readFileSync, writeFileSync } from 'node:fs';
import { createServer } from 'node:http';

const [reportDir, binary, output] = process.argv.slice(2);
if (!output) {
  console.error('usage: missing-apis.mjs REPORT_DIR KOKO_BINARY OUT_MD');
  process.exit(2);
}

const KINDS = new Set(['interface', 'attribute', 'operation', 'constant']);
const readReport = (name) => JSON.parse(readFileSync(`${reportDir}/${name}.json`, 'utf8'));
const report = readReport('report');
// Browsers give these no global name, so their absence is not a gap.
const unnamed = new Set(readReport('webidl').definitions
  .filter((d) => d.kind === 'interface-mixin' || d.kind === 'callback-interface' ||
    d.extendedAttributes?.some((a) => a.name === 'LegacyNoInterfaceObject'))
  .map((d) => d.name));
const seen = new Set();
const entries = [];
for (const api of report.apis) {
  if (!KINDS.has(api.kind) || api.status === 'NOT_APPLICABLE' || api.status === 'UNKNOWN') continue;
  const member = api.kind === 'interface' ? '' : String(api.name ?? '').split('.').pop();
  if (api.kind !== 'interface' && !member) continue;
  const owner = api.kind === 'interface' ? api.name : api.interface;
  if (unnamed.has(owner)) continue;
  const key = owner + ' ' + member;
  if (seen.has(key)) continue;
  seen.add(key);
  entries.push([owner, member, api.category, api.status === 'STUB']);
}

// Runs in the page. 1 present, 0 absent, 2 cannot be checked without an instance.
const probe = (list) => list.map(([name, member]) => {
  const owner = globalThis[name];
  if (!member) return owner !== undefined ? 1 : 0;
  const targets = [];
  if (name === 'Window') targets.push(globalThis);
  if (owner !== undefined) {
    targets.push(owner);
    if (owner.prototype) targets.push(owner.prototype);
  }
  const instances = { Document: 'document', Navigator: 'navigator', Location: 'location', History: 'history', Screen: 'screen', Performance: 'performance', Crypto: 'crypto' };
  if (instances[name]) targets.push(globalThis[instances[name]]);
  if (!targets.length) return 2;
  return targets.some((target) => target != null && member in target) ? 1 : 0;
});

const server = createServer((request, response) => {
  response.setHeader('content-type', 'text/html');
  response.end('<!doctype html><title>probe</title>');
});
await new Promise((resolve) => server.listen(0, '127.0.0.1', resolve));

const koko = spawn(binary, ['mcp', '--storage-engine', 'none'], { stdio: ['pipe', 'pipe', 'ignore'] });
let buffer = '';
let nextId = 0;
const waiting = new Map();
koko.stdout.on('data', (data) => {
  buffer += data;
  for (let end; (end = buffer.indexOf('\n')) >= 0;) {
    const line = buffer.slice(0, end);
    buffer = buffer.slice(end + 1);
    try {
      const message = JSON.parse(line);
      waiting.get(message.id)?.(message);
    } catch { /* not a response */ }
  }
});
const call = (name, args) => new Promise((resolve, reject) => {
  const id = ++nextId;
  waiting.set(id, (message) => {
    if (message.error || message.result.isError) reject(new Error(JSON.stringify(message).slice(0, 500)));
    else resolve(message.result.content[0].text);
  });
  koko.stdin.write(JSON.stringify({ jsonrpc: '2.0', id, method: 'tools/call', params: { name, arguments: args } }) + '\n');
});

await call('goto', { url: `http://127.0.0.1:${server.address().port}/` });
const results = [];
for (let start = 0; start < entries.length; start += 500) {
  const batch = entries.slice(start, start + 500).map(([name, member]) => [name, member]);
  results.push(...JSON.parse(await call('evaluate', { script: `JSON.stringify((${probe})(${JSON.stringify(batch)}))` })));
}
koko.kill('SIGKILL');
server.close();

const absentInterfaces = new Set(entries.filter((e, i) => !e[1] && results[i] === 0).map((e) => e[0]));
const group = (filter) => {
  const map = new Map();
  entries.forEach((entry, i) => {
    if (!filter(entry, results[i])) return;
    const [name, member, category] = entry;
    if (!map.has(category)) map.set(category, new Map());
    if (!map.get(category).has(name)) map.get(category).set(name, []);
    if (member) map.get(category).get(name).push(member);
  });
  return [...map].sort((a, b) => a[0].localeCompare(b[0]));
};
const count = (value) => results.filter((result) => result === value).length;
const orphaned = entries.filter((entry, i) => entry[1] && results[i] === 2 && absentInterfaces.has(entry[0])).length;

const lines = [
  '# Web API còn thiếu so với WebRef',
  '',
  `Kiểm tra trên Koko đang chạy (trang Window, HTTP localhost). Tạo lại bằng \`compatibility/missing-apis.mjs\`.`,
  '',
  `- Đã kiểm tra: ${entries.length} mục (interface, thuộc tính, phương thức, hằng số).`,
  `- Có: ${count(1)}. Thiếu: ${count(0)}, trong đó ${absentInterfaces.size} interface thiếu hẳn.`,
  `- Thành viên của interface thiếu hẳn (không liệt kê riêng): ${orphaned}.`,
  `- Không kiểm được vì không có tên toàn cục để hỏi: ${count(2) - orphaned}.`,
  '- "Có" chỉ nghĩa là tên tồn tại, không nghĩa là chạy đúng.',
  '- Danh sách gồm cả API thử nghiệm hoặc ít trình duyệt hỗ trợ; Chrome cũng không có một phần trong số này.',
];
const section = (title, grouped, members) => {
  lines.push('', `## ${title}`);
  for (const [category, names] of grouped) {
    lines.push('', `### ${category}`, '');
    if (members) {
      for (const [name, list] of [...names].sort((a, b) => b[1].length - a[1].length)) {
        lines.push(`- **${name}** (${list.length}): ${list.sort().join(', ')}`);
      }
    } else {
      lines.push([...names.keys()].sort().join(', '));
    }
  }
};
section('Interface có nhưng thiếu thành viên', group((e, r) => e[1] && r === 0 && !absentInterfaces.has(e[0])), true);
section('Thiếu cả interface', group((e, r) => !e[1] && r === 0), false);
section('Có tên nhưng là stub theo mã nguồn', group((e, r) => e[3] && r === 1), true);
writeFileSync(output, lines.join('\n') + '\n');
console.log(`checked ${entries.length}, present ${count(1)}, missing ${count(0)}, unchecked ${count(2)}`);
process.exit(0);
