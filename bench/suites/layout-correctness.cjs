#!/usr/bin/env node
'use strict';

const assert = require('node:assert/strict');
const { execFile, spawnSync } = require('node:child_process');
const { createServer } = require('node:http');
const fs = require('node:fs/promises');
const { existsSync } = require('node:fs');
const os = require('node:os');
const path = require('node:path');
const { promisify } = require('node:util');
const { cases, documentFor, childDocument } = require('../fixtures/layout-correctness.cjs');
const exec = promisify(execFile);
const root = path.resolve(__dirname, '../..');
const tolerance = 0.5;
const rectKeys = ['x','y','width','height'];
const styleKeys = ['display','position','width','height','box-sizing','margin-top','padding-top','border-top-width'];

function parseReport(html) {
  const tag = html.match(/<output\b[^>]*\bid="layout-result"[^>]*>/i)?.[0];
  const encoded = tag?.match(/\bdata-layout-report="([^"]*)"/i)?.[1];
  if (!encoded) throw new Error('Missing completed fixture report');
  const data = JSON.parse(decodeURIComponent(encoded));
  if (data?.status !== 'ok') throw new Error('Fixture failed: ' + (data?.message || 'invalid status'));
  return data;
}

function validate(report, spec) {
  for (const phase of spec.mutation ? ['initial','updated'] : ['initial']) {
    for (const id of spec.probes) {
      const probe = report[phase]?.[id];
      for (const k of rectKeys) if (!Number.isFinite(probe?.rect?.[k])) throw new Error('Missing numeric field: ' + phase + '.' + id + '.rect.' + k);
      for (const k of styleKeys) if (typeof probe?.style?.[k] !== 'string' || !probe.style[k].length) throw new Error('Missing style field: ' + phase + '.' + id + '.style.' + k);
    }
  }
  if (spec.frame && (!Number.isFinite(report.child?.width) || !Number.isFinite(report.child?.height) || report.child.width <= 0 || report.child.height <= 0)) throw new Error('Missing child viewport');
}

function compare(reference, actual, key = '', differences = []) {
  const push = (reason, delta) => differences.push({ field:key, chromium:reference, koko:actual, reason, ...(delta === undefined ? {} : { delta }) });
  if (typeof reference === 'number' && typeof actual === 'number') {
    const delta = actual - reference;
    if (!Number.isFinite(delta) || Math.abs(delta) > tolerance) push('geometry', delta);
  } else if (reference && actual && typeof reference === 'object' && typeof actual === 'object' && !Array.isArray(reference) && !Array.isArray(actual)) {
    for (const name of new Set([...Object.keys(reference), ...Object.keys(actual)])) compare(reference[name], actual[name], key ? key + '.' + name : name, differences);
  } else if (reference !== actual) {
    push(key.includes('.style.') ? 'computed-style' : 'value');
  }
  return differences;
}

function parseArgs(argv) {
  const opts = { kokoBin:process.env.KOKO_BIN || 'zig-out/bin/koko', chromeBin:process.env.CHROME_BIN || null, caseId:'all', timeoutMs:30000, output:null, allowMismatches:false };
  for (let i=0;i<argv.length;i++) {
    const key=argv[i];
    if (key==='--help') return {...opts,help:true};
    if (key==='--self-test') return {...opts,selfTest:true};
    if (key==='--allow-mismatches') { opts.allowMismatches=true; continue; }
    const names={'--koko-bin':'kokoBin','--chrome-bin':'chromeBin','--case':'caseId','--timeout-ms':'timeoutMs','--output':'output'};
    if (!names[key] || !argv[i+1] || argv[i+1].startsWith('--')) throw new Error('Unknown or incomplete option: '+key);
    opts[names[key]]=argv[++i];
  }
  opts.timeoutMs=Number(opts.timeoutMs);
  if (!Number.isSafeInteger(opts.timeoutMs) || opts.timeoutMs<15000) throw new Error('--timeout-ms must be >= 15000');
  if (opts.caseId!=='all' && !cases.some(c=>c.id===opts.caseId)) throw new Error('Unknown case: '+opts.caseId);
  return opts;
}

function findChrome(explicit) {
  const paths = explicit ? [path.resolve(explicit)] : [
    '/Applications/Google Chrome.app/Contents/MacOS/Google Chrome',
    '/Applications/Chromium.app/Contents/MacOS/Chromium',
    ...((process.env.PATH || '').split(path.delimiter).flatMap(dir=>['google-chrome','chromium','chromium-browser'].map(bin=>path.join(dir,bin)))),
  ];
  const binary=paths.find(p=>existsSync(p));
  if (!binary) throw new Error('Chrome not found; supply --chrome-bin');
  return binary;
}

async function serve() {
  const routes=new Map(cases.map(c=>['/'+c.id,documentFor(c)]));
  routes.set('/frame-child',childDocument);
  const server=createServer((req,res)=>{
    const body=req.method==='GET' ? routes.get(req.url) : null;
    if (!body) { res.writeHead(404);res.end();return; }
    res.writeHead(200,{
      'content-type':'text/html; charset=utf-8',
      'cache-control':'no-store',
      'content-security-policy':"default-src 'none'; style-src 'unsafe-inline'; script-src 'unsafe-inline'; frame-src 'self'; connect-src 'none'; form-action 'none'",
    });
    res.end(body);
  });
  await new Promise((resolve,reject)=>{server.once('error',reject);server.listen(0,'127.0.0.1',resolve);});
  return {origin:'http://127.0.0.1:'+server.address().port,close:()=>new Promise(resolve=>{server.closeAllConnections?.();server.close(resolve);})};
}

function version(binary,args) {
  const r=spawnSync(binary,args,{encoding:'utf8',timeout:5000,cwd:root});
  return r.status===0 ? r.stdout.trim() : null;
}

function layoutDiagnostics(stderr) {
  const lines=String(stderr||'').split(/\r?\n/).filter(line=>line.startsWith('[koko-layout-diag] '));
  const limit=2000;
  return {lines:lines.slice(0,limit),total:lines.length,truncated:lines.length>limit};
}

async function runOne(engine, binary, url, spec, directory, timeoutMs) {
  const started=performance.now();
  try {
    let html;
    let diagnostics;
    const common={cwd:root,timeout:timeoutMs,maxBuffer:8*1024*1024,killSignal:'SIGKILL'};
    if (engine==='chromium') {
      const profile=await fs.mkdtemp(path.join(directory,'chrome-'));
      const r=await exec(binary,['--headless=new','--disable-background-networking','--disable-component-update','--no-first-run','--no-default-browser-check','--user-data-dir='+profile,'--virtual-time-budget=3000','--dump-dom',url],common);
      html=r.stdout;
    } else {
      const dump=path.join(directory,spec.id+'-koko.html');
      const wait='!!document.getElementById("layout-result")?.getAttribute("data-layout-report")';
      const r=await exec(binary,['fetch','--wait-until','load','--wait-ms','5000','--wait-script',wait,'--dump-html-file',dump,'--terminate-ms',String(timeoutMs-2000),url],common);
      if (process.env.KOKO_LAYOUT_DIAGNOSTICS==='1') diagnostics=layoutDiagnostics(r.stderr);
      html=await fs.readFile(dump,'utf8');
    }
    const report=parseReport(html);
    validate(report,spec);
    return {status:'ok',durationMs:Math.round(performance.now()-started),report,...(diagnostics?{diagnostics}:{})};
  } catch(e) {
    const diagnostics=engine==='koko'&&process.env.KOKO_LAYOUT_DIAGNOSTICS==='1'?layoutDiagnostics(e.stderr):undefined;
    return {status:'error',durationMs:Math.round(performance.now()-started),message:String(e.message),stderr:String(e.stderr||'').slice(-4000),...(diagnostics?{diagnostics}:{})};
  }
}

function selfTest() {
  const data={status:'ok',initial:{a:{rect:{x:1,y:2,width:3,height:4},style:Object.fromEntries(styleKeys.map(k=>[k,'test']))}}};
  const html='<output id="layout-result" hidden data-layout-report="'+encodeURIComponent(JSON.stringify(data))+'"></output>';
  assert.deepEqual(parseReport(html),data);
  validate(data,{probes:['a']});
  assert.throws(()=>parseReport('<output id="layout-result"></output>'));
  assert.throws(()=>validate({status:'ok',initial:{}},{probes:['a']}));
  assert.equal(compare({x:10},{x:10.5}).length,0);
  assert.equal(compare({x:10},{x:11})[0].reason,'geometry');
  assert.equal(compare({a:{style:{display:'block'}}},{a:{style:{display:'inline'}}})[0].reason,'computed-style');
  assert.equal(compare({x:10},{}).length,1);
  assert.equal(cases.length,new Set(cases.map(c=>c.id)).size);
  assert.deepEqual(layoutDiagnostics('unrelated\n[koko-layout-diag] stage=compute inline_boxes=0\n'),{lines:['[koko-layout-diag] stage=compute inline_boxes=0'],total:1,truncated:false});
  assert.deepEqual(layoutDiagnostics('unrelated'),{lines:[],total:0,truncated:false});
  for (const spec of cases) for (const match of documentFor(spec).matchAll(/<script>([\s\S]*?)<\/script>/g)) new Function(match[1]);
  for (const match of childDocument.matchAll(/<script>([\s\S]*?)<\/script>/g)) new Function(match[1]);
  console.log('Layout correctness self-test PASS ('+cases.length+' fixtures)');
}

async function main() {
  const opts=parseArgs(process.argv.slice(2));
  if (opts.selfTest) return selfTest();
  if (opts.help) { console.log('node bench/suites/layout-correctness.cjs [--koko-bin PATH] [--chrome-bin PATH] [--case all|ID] [--timeout-ms N] [--output JSON] [--allow-mismatches] [--self-test]\nCases: '+cases.map(c=>c.id).join(', ')); return; }
  const koko=path.resolve(root,opts.kokoBin);
  if (!existsSync(koko)) throw new Error('Koko binary not found: '+koko);
  const chrome=findChrome(opts.chromeBin);
  const out=path.resolve(root,opts.output||'bench-results/layout-correctness-'+new Date().toISOString().replace(/[:.]/g,'-')+'.json');
  const tmp=await fs.mkdtemp(path.join(os.tmpdir(),'koko-layout-correctness-'));
  let server;
  const report={schemaVersion:1,startedAt:new Date().toISOString(),tolerancePx:tolerance,gitCommit:version('git',['rev-parse','HEAD']),engines:{koko:{binary:koko},chromium:{binary:chrome,version:version(chrome,['--version'])}},results:[]};
  try {
    server=await serve();
    for (const spec of cases.filter(c=>opts.caseId==='all'||c.id===opts.caseId)) {
      const url=server.origin+'/'+spec.id;
      const reference=await runOne('chromium',chrome,url,spec,tmp,opts.timeoutMs);
      const actual=await runOne('koko',koko,url,spec,tmp,opts.timeoutMs);
      const comparable=reference.status==='ok'&&actual.status==='ok';
      const differences=comparable?compare(reference.report,actual.report):[];
      const status=!comparable?'error':differences.length?'mismatch':'pass';
      report.results.push({case:spec.id,status,chromium:reference,koko:actual,differences});
      console.log(spec.id+': '+status+' ('+differences.length+' differences)');
      if (actual.diagnostics) console.log('  layout diagnostics: '+actual.diagnostics.total+' records (see JSON report)');
      if (!comparable) console.log('  '+[reference.status==='error'?'Chromium: '+reference.message:null,actual.status==='error'?'Koko: '+actual.message:null].filter(Boolean).join(' | '));
    }
  } finally {
    if(server) await server.close();
    await fs.rm(tmp,{recursive:true,force:true});
  }
  report.summary={pass:0,mismatch:0,error:0};
  for(const row of report.results) report.summary[row.status]++;
  await fs.mkdir(path.dirname(out),{recursive:true});
  await fs.writeFile(out,JSON.stringify(report,null,2)+'\n');
  console.log(JSON.stringify({summary:report.summary,report:out}));
  if(report.summary.error||(!opts.allowMismatches&&report.summary.mismatch)) process.exitCode=1;
}

if (require.main===module) main().catch(e=>{console.error(e);process.exitCode=1;});
module.exports={parseReport,validate,compare,parseArgs,selfTest};
