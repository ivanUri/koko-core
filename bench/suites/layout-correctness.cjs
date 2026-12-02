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
  const opts = { kokoBin:process.env.KOKO_BIN || 'zig-out/bin/koko', chromeBin:process.env.CHROME_BIN || null, caseId:'all', timeoutMs:30000, waitMs:5000, waitSweep:null, output:null, allowMismatches:false };
  for (let i=0;i<argv.length;i++) {
    const key=argv[i];
    if (key==='--help') return {...opts,help:true};
    if (key==='--self-test') return {...opts,selfTest:true};
    if (key==='--allow-mismatches') { opts.allowMismatches=true; continue; }
    const names={'--koko-bin':'kokoBin','--chrome-bin':'chromeBin','--case':'caseId','--timeout-ms':'timeoutMs','--wait-ms':'waitMs','--wait-sweep':'waitSweep','--output':'output'};
    if (!names[key] || !argv[i+1] || argv[i+1].startsWith('--')) throw new Error('Unknown or incomplete option: '+key);
    opts[names[key]]=argv[++i];
  }
  opts.timeoutMs=Number(opts.timeoutMs);
  if (!Number.isSafeInteger(opts.timeoutMs) || opts.timeoutMs<15000) throw new Error('--timeout-ms must be >= 15000');
  opts.waitMs=Number(opts.waitMs);
  const validWait=ms=>Number.isSafeInteger(ms)&&ms>0&&ms<opts.timeoutMs-2000;
  if (!validWait(opts.waitMs)) throw new Error('--wait-ms must be a positive integer below the hard deadline');
  if (opts.waitSweep!==null) {
    const values=opts.waitSweep.split(',').map(Number);
    if (!values.every(validWait)||values.length>12) throw new Error('--wait-sweep requires 1–12 positive integer budgets below the hard deadline');
    opts.waitSweep=[...new Set(values)];
  }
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

// Koko logfmt timestamps are epoch milliseconds. Only use the explicit
// native app phase markers; an absent marker is unknown, not zero.
function fetchTimings(stderr, durationMs) {
  const labels=['fetch create page','fetch navigate start','fetch navigate submitted','fetch wait start','fetch wait done','fetch wait script start','fetch wait script done','fetch lifecycle outcome','fetch lifecycle budget exhausted','fetch sidecar start','fetch sidecar done','fetch dump start','fetch dump done'];
  const marks={};
  const lines=[];
  let lifecycleOutcome=null;
  for (const line of String(stderr||'').split(/\r?\n/)) {
    const match=line.match(/^\$time=(\d+)\s+\$scope=app\s+\$level=debug\s+\$msg="([^"]+)"/);
    if (!match||!labels.includes(match[2])) continue;
    if (match[2]==='fetch lifecycle outcome') lifecycleOutcome=line.match(/\boutcome=([a-z_]+)/)?.[1]??null;
    if (marks[match[2]]===undefined) marks[match[2]]=Number(match[1]);
    if (lines.length<30) lines.push(line);
  }
  function delta(start,end) {
    const a=marks[start], b=marks[end];
    return Number.isFinite(a)&&Number.isFinite(b)&&b>=a?b-a:null;
  }
  const dumpStart=marks['fetch sidecar start']===undefined?'fetch dump start':'fetch sidecar start';
  const dumpDone=marks['fetch sidecar done']===undefined?'fetch dump done':'fetch sidecar done';
  const observedMs=delta('fetch create page',dumpDone);
  return {
    source:'koko-logfmt-epoch-ms',
    lifecycleOutcome,
    pageCreationMs:delta('fetch create page','fetch navigate start'),
    navigationSubmitMs:delta('fetch navigate start','fetch navigate submitted'),
    lifecycleWaitMs:delta('fetch wait start','fetch wait done'),
    waitScriptMs:delta('fetch wait script start','fetch wait script done'),
    preDumpMs:delta('fetch wait script done',dumpStart),
    serializationMs:delta(dumpStart,dumpDone),
    observedMs,
    // Includes startup, teardown, subprocess and report processing; not an
    // isolated startup or teardown measurement. Clock skew may invalidate it.
    outsideObservedMs:observedMs!==null&&durationMs>=observedMs?durationMs-observedMs:null,
    markers:marks, lines
  };
}

async function runOne(engine, binary, url, spec, directory, timeoutMs, waitMs=5000) {
  const started=performance.now();
  let stderr='';
  try {
    let html;
    let diagnostics;
    const common={cwd:root,timeout:timeoutMs,maxBuffer:8*1024*1024,killSignal:'SIGKILL'};
    if (engine==='chromium') {
      const profile=await fs.mkdtemp(path.join(directory,'chrome-'));
      const r=await exec(binary,['--headless=new','--disable-background-networking','--disable-component-update','--no-first-run','--no-default-browser-check','--user-data-dir='+profile,'--virtual-time-budget=3000','--dump-dom',url],common);
      html=r.stdout;
    } else {
      const dump=path.join(directory,spec.id+'-koko-'+waitMs+'.html');
      await fs.rm(dump,{force:true});
      const wait='!!document.getElementById("layout-result")?.getAttribute("data-layout-report")';
      const r=await exec(binary,['fetch','--log-level','debug','--log-format','logfmt','--wait-until','load','--wait-ms',String(waitMs),'--wait-script',wait,'--dump-html-file',dump,'--terminate-ms',String(timeoutMs-2000),url],common);
      stderr=r.stderr;
      if (process.env.KOKO_LAYOUT_DIAGNOSTICS==='1') diagnostics=layoutDiagnostics(r.stderr);
      html=await fs.readFile(dump,'utf8');
    }
    const report=parseReport(html);
    validate(report,spec);
    const durationMs=Math.round(performance.now()-started);
    return {status:'ok',durationMs,report,...(engine==='koko'?{waitMs,timings:fetchTimings(stderr,durationMs)}:{}),...(diagnostics?{diagnostics}:{})};
  } catch(e) {
    stderr=e.stderr||stderr;
    const diagnostics=engine==='koko'&&process.env.KOKO_LAYOUT_DIAGNOSTICS==='1'?layoutDiagnostics(stderr):undefined;
    const durationMs=Math.round(performance.now()-started);
    return {status:'error',durationMs,message:String(e.message),stderr:String(stderr).slice(-4000),...(engine==='koko'?{waitMs,timings:fetchTimings(stderr,durationMs)}:{}),...(diagnostics?{diagnostics}:{})};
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
  assert.equal(parseArgs([]).waitMs,5000);
  assert.deepEqual(parseArgs(['--wait-sweep','500,1000,500,5000']).waitSweep,[500,1000,5000]);
  assert.throws(()=>parseArgs(['--wait-ms','0']));
  assert.throws(()=>parseArgs(['--wait-sweep','500,invalid']));
  const timing=fetchTimings([
    '$time=1000 $scope=app $level=debug $msg="fetch create page"',
    '$time=1020 $scope=app $level=debug $msg="fetch wait start"',
    '$time=6020 $scope=app $level=debug $msg="fetch wait done"',
    '$time=6021 $scope=app $level=debug $msg="fetch wait script start"',
    '$time=6022 $scope=app $level=debug $msg="fetch wait script done"',
    '$time=6030 $scope=app $level=debug $msg="fetch dump start"',
    '$time=6035 $scope=app $level=debug $msg="fetch dump done"'
  ].join('\n'),5200);
  assert.equal(timing.lifecycleWaitMs,5000);
  assert.equal(timing.waitScriptMs,1);
  assert.equal(timing.serializationMs,5);
  assert.equal(timing.outsideObservedMs,165);
  assert.equal(timing.navigationSubmitMs,null);
  assert.equal(fetchTimings('',100).lifecycleWaitMs,null);
  const sidecar=fetchTimings([
    '$time=100 $scope=app $level=debug $msg="fetch lifecycle outcome" outcome=completed',
    '$time=110 $scope=app $level=debug $msg="fetch sidecar start"',
    '$time=115 $scope=app $level=debug $msg="fetch sidecar done"'
  ].join('\n'),100);
  assert.equal(sidecar.lifecycleOutcome,'completed');
  assert.equal(sidecar.serializationMs,5);
  console.log('Layout correctness self-test PASS ('+cases.length+' fixtures)');
}

async function main() {
  const opts=parseArgs(process.argv.slice(2));
  if (opts.selfTest) return selfTest();
  if (opts.help) { console.log('node bench/suites/layout-correctness.cjs [--koko-bin PATH] [--chrome-bin PATH] [--case all|ID] [--timeout-ms N] [--wait-ms N] [--wait-sweep 500,1000,5000] [--output JSON] [--allow-mismatches] [--self-test]\nCases: '+cases.map(c=>c.id).join(', ')); return; }
  const koko=path.resolve(root,opts.kokoBin);
  if (!existsSync(koko)) throw new Error('Koko binary not found: '+koko);
  const chrome=findChrome(opts.chromeBin);
  const out=path.resolve(root,opts.output||'bench-results/layout-correctness-'+new Date().toISOString().replace(/[:.]/g,'-')+'.json');
  const tmp=await fs.mkdtemp(path.join(os.tmpdir(),'koko-layout-correctness-'));
  let server;
  const report={schemaVersion:2,waitMs:opts.waitMs,waitSweep:opts.waitSweep,startedAt:new Date().toISOString(),tolerancePx:tolerance,gitCommit:version('git',['rev-parse','HEAD']),engines:{koko:{binary:koko},chromium:{binary:chrome,version:version(chrome,['--version'])}},results:[]};
  try {
    server=await serve();
    for (const spec of cases.filter(c=>opts.caseId==='all'||c.id===opts.caseId)) {
      const url=server.origin+'/'+spec.id;
      const reference=await runOne('chromium',chrome,url,spec,tmp,opts.timeoutMs);
      const actual=await runOne('koko',koko,url,spec,tmp,opts.timeoutMs,opts.waitMs);
      const comparable=reference.status==='ok'&&actual.status==='ok';
      const differences=comparable?compare(reference.report,actual.report):[];
      const status=!comparable?'error':differences.length?'mismatch':'pass';
      const row={case:spec.id,status,chromium:reference,koko:actual,differences};
      report.results.push(row);
      console.log(spec.id+': '+status+' ('+differences.length+' differences)');
      function printTiming(result, verdict) {
        const t=result.timings||{};
        console.log('  wait='+result.waitMs+'ms '+verdict+' total='+result.durationMs+'ms lifecycle='+(t.lifecycleWaitMs??'n/a')+'ms outcome='+(t.lifecycleOutcome??'n/a')+' script='+(t.waitScriptMs??'n/a')+'ms dump='+(t.serializationMs??'n/a')+'ms outside='+(t.outsideObservedMs??'n/a')+'ms');
      }
      printTiming(actual,status);
      if (opts.waitSweep) {
        row.waitSweep=[];
        for (const budget of opts.waitSweep) {
          const sample=budget===opts.waitMs?actual:await runOne('koko',koko,url,spec,tmp,opts.timeoutMs,budget);
          const comparable=reference.status==='ok'&&sample.status==='ok';
          const differences=comparable?compare(reference.report,sample.report):[];
          const status=!comparable?'error':differences.length?'mismatch':'pass';
          row.waitSweep.push({waitMs:budget,status,koko:sample,differences});
          if (budget!==opts.waitMs) printTiming(sample,status);
        }
      }
      if (actual.diagnostics) console.log('  layout diagnostics: '+actual.diagnostics.total+' records (see JSON report)');
      if (!comparable) console.log('  '+[reference.status==='error'?'Chromium: '+reference.message:null,actual.status==='error'?'Koko: '+actual.message:null].filter(Boolean).join(' | '));
    }
  } finally {
    if(server) await server.close();
    await fs.rm(tmp,{recursive:true,force:true});
  }
  report.summary={pass:0,mismatch:0,error:0};
  for(const row of report.results) report.summary[row.status]++;
  if (opts.waitSweep) {
    report.waitSweepSummary={};
    for (const budget of opts.waitSweep) {
      const counts={pass:0,mismatch:0,error:0};
      for (const row of report.results) counts[row.waitSweep.find(sample=>sample.waitMs===budget).status]++;
      report.waitSweepSummary[budget]=counts;
    }
    console.log('Diagnostic sweep (separate from primary correctness gate): '+JSON.stringify(report.waitSweepSummary));
  }
  await fs.mkdir(path.dirname(out),{recursive:true});
  await fs.writeFile(out,JSON.stringify(report,null,2)+'\n');
  console.log(JSON.stringify({summary:report.summary,report:out}));
  if(report.summary.error||(!opts.allowMismatches&&report.summary.mismatch)) process.exitCode=1;
}

if (require.main===module) main().catch(e=>{console.error(e);process.exitCode=1;});
module.exports={parseReport,validate,compare,parseArgs,fetchTimings,selfTest};
