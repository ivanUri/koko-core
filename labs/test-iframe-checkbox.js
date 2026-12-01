#!/usr/bin/env node
'use strict';

// Generic native HTML checkbox regression. Entirely loopback, no external
// widget, CDP, verification token or programmatic checkbox activation.
const http = require('node:http');
const { spawn } = require('node:child_process');
const { randomBytes } = require('node:crypto');
const fs = require('node:fs');
const path = require('node:path');
const root = path.resolve(__dirname, '..');
const id = randomBytes(12).toString('hex');
const args = process.argv.slice(2);
const started = Date.now();
function log(stage, data) {
  console.log('[' + stage + ' +' + (Date.now() - started) + 'ms] ' + JSON.stringify(data));
}
function check(condition, message) {
  if (!condition) throw new Error(message);
}
const child = '<!doctype html><html><head><meta charset="utf-8"><style>' +
  'html,body{margin:0;padding:0}#local-checkbox{appearance:auto;display:block;box-sizing:border-box;width:32px;height:32px;margin:24px}' +
  '</style></head><body><input type="checkbox" id="local-checkbox" aria-label="Select local item">' +
  '<output id="child-state">unchecked</output><script>(' + function () {
    const control = document.getElementById('local-checkbox');
    // Observe native activation; never assign .checked or the checked attribute.
    const events = [];
    const expected = ['pointerdown','mousedown','pointerup','mouseup','click'];
    for (const type of expected) control.addEventListener(type, e => {
      events.push({type:e.type,trusted:e.isTrusted === true});
    });
    let inputs = 0, changes = 0;
    control.addEventListener('input', () => inputs++);
    control.addEventListener('change', () => {
      changes++;
      document.getElementById('child-state').textContent = control.checked ? 'checked' : 'unchecked';
      document.body.setAttribute('data-observed-checked', String(control.checked));
      document.body.setAttribute('data-input-count', String(inputs));
      document.body.setAttribute('data-change-count', String(changes));
      document.body.setAttribute('data-native-events', events.map(e=>e.type).join(','));
      document.body.setAttribute('data-native-trusted', String(events.length===expected.length &&
        events.every((e,i)=>e.type===expected[i] && e.trusted)));
    });
    document.body.setAttribute('data-initial-checked', String(control.checked));
  }.toString() + ')();</script></body></html>';
const parent = '<!doctype html><html><head><meta charset="utf-8"><style>' +
  'body{margin:24px}iframe{display:block;box-sizing:content-box;width:240px;height:120px;border:0;padding:0}' +
  '</style></head><body><h1>Local checkbox regression</h1>' +
  '<iframe id="local-frame" title="Local form" src="/child"></iframe></body></html>';
const requests = [];
const server = http.createServer((req,res)=>{
  requests.push(req.url);
  const body = req.url==='/' ? parent : req.url==='/child' ? child : null;
  if(req.method!=='GET'||body===null){res.writeHead(404);return res.end();}
  res.writeHead(200,{'Content-Type':'text/html; charset=utf-8','Cache-Control':'no-store',
    'Content-Security-Policy':"default-src 'none'; script-src 'unsafe-inline'; style-src 'unsafe-inline'; frame-src 'self'"});
  res.end(body);
});
function listen(){
  return new Promise((resolve,reject)=>{
    server.once('error',reject);
    server.listen(0,'127.0.0.1',()=>resolve(server.address().port));
  });
}
function run(bin,argv,logFile){
  return new Promise((resolve,reject)=>{
    log('spawn',{bin,argv});
    const proc=spawn(bin,argv,{cwd:root,stdio:['ignore','pipe','pipe']});
    const chunks=[];
    let timedOut=false;
    const timer=setTimeout(()=>{timedOut=true;proc.kill('SIGKILL');},45000);
    for(const stream of [proc.stdout,proc.stderr])stream.on('data',c=>{chunks.push(c);process.stderr.write(c);});
    proc.once('error',e=>{clearTimeout(timer);reject(e);});
    proc.once('close',(code,signal)=>{
      clearTimeout(timer);
      fs.writeFileSync(logFile,Buffer.concat(chunks));
      resolve({code,signal,timedOut});
    });
  });
}
function attrs(tag){
  const result=new Map();
  for(const m of tag.replace(/^<[\w-]+/,'').replace(/>$/,'').matchAll(/([^\s=/>]+)(?:\s*=\s*(?:"([^"]*)"|'([^']*)'|([^\s>]+)))?/g))
    result.set(m[1].toLowerCase(),m[2]??m[3]??m[4]??'');
  return result;
}
async function main(){
  if(args.includes('--help')){
    console.log('Usage: node labs/test-iframe-checkbox.js [--bin=/path/to/koko]');
    return;
  }
  for(const arg of args)check(arg.startsWith('--bin=')&&arg.length>6,'Unsupported option: '+arg);
  const bin=path.resolve(root,args.find(a=>a.startsWith('--bin='))?.slice(6)||process.env.KOKO_BIN||'zig-out/bin/koko');
  check(fs.existsSync(bin),'Core executable missing: '+bin);
  const dir=path.join(root,'artifacts','iframe-checkbox-'+id);
  fs.mkdirSync(dir,{recursive:true});
  const raw=path.join(dir,'final.html');
  const coreLog=path.join(dir,'core.log');
  const report=path.join(dir,'report.json');
  const result={scope:'LOCAL_HTML_CHECKBOX',input:'NOT_TESTED',dom:'NOT_TESTED',serialization:'NOT_TESTED',raw,coreLog};
  try{
    const port=await listen();
    const predicate='(() => {const d=document.getElementById("local-frame")?.contentDocument;'+
      'const c=d?.getElementById("local-checkbox"),b=d?.body;'+
      'return !!c && !!b && c.checked===true && b.getAttribute("data-initial-checked")==="false" && '+
      'b.getAttribute("data-native-trusted")==="true" && b.getAttribute("data-input-count")==="1" && '+
      'b.getAttribute("data-change-count")==="1" && b.getAttribute("data-observed-checked")==="true";})()';
    const exit=await run(bin,['fetch','--wait-until','load','--wait-ms','10000','--wait-selector','#local-frame',
      '--click-selector','#local-frame','--click-offset-x','40','--click-offset-y','40',
      '--wait-script',predicate,'--with-frames','--strip-mode','js','--dump-html-file',raw,
      '--terminate-ms','30000','http://127.0.0.1:'+port+'/'],coreLog);
    result.coreExit=exit;
    check(exit.code===0&&!exit.signal&&!exit.timedOut,'Core did not meet native activation predicate; inspect '+coreLog);
    check(requests.includes('/')&&requests.includes('/child'),'Missing document requests');
    result.input='PASS';
    result.dom='PASS';
    check(fs.existsSync(raw),'Missing DOM dump');
    // This is the raw Core dump with embedded frame markup; do not edit it.
    const html=fs.readFileSync(raw,'utf8');
    const childFrame=html.match(/<iframe\b[^>]*>([\s\S]*?)<\/iframe\s*>/i);
    check(childFrame,'Missing serialized child frame');
    const markup=childFrame[1].trim();
    const tag=[...markup.matchAll(/<input\b[^>]*>/gi)].find(m=>attrs(m[0]).get('id')==='local-checkbox');
    check(tag,'Missing serialized checkbox');
    const bodyTag=[...markup.matchAll(/<body\b[^>]*>/gi)].find(m=>attrs(m[0]).has('data-observed-checked'));
    check(bodyTag&&attrs(bodyTag[0]).get('data-observed-checked')==='true','Missing observed live state in serialized child');
    const childDump=path.join(dir,'child-runtime.html');
    fs.writeFileSync(childDump,markup,'utf8');
    result.childDump=childDump;
    // The HTML checked content attribute is defaultChecked, not the live
    // checked property. Record the distinction rather than claiming that
    // raw serialization restores live form state when it does not.
    const serializedChecked=attrs(tag[0]).has('checked');
    result.serialization=serializedChecked?'PASS':'FAIL_LIVE_CHECKED_NOT_MATERIALIZED';
    result.serializedChecked=serializedChecked;
    // Explicit offline visual projection of the *observed* local form state.
    // This is not a raw DOM dump and does not affect the runtime assertion.
    const preview=path.join(dir,'preview.html');
    const visual=serializedChecked?markup:markup.replace(tag[0],tag[0].replace(/(\s*\/?>)$/,' checked$1'));
    fs.writeFileSync(preview,visual,'utf8');
    result.preview=preview;
    check(serializedChecked,'Native checkbox checked=true, but raw HTML did not preserve checked state. See '+report+' and '+preview);
    result.result='PASS';
  }catch(error){
    result.result='FAIL';
    result.reason=error.message;
    process.exitCode=1;
  }finally{
    fs.writeFileSync(report,JSON.stringify(result,null,2)+'\n');
    log('summary',result);
    server.closeAllConnections?.();
    await new Promise(resolve=>server.close(resolve));
  }
}
main().catch(error=>{log('error',{message:error.message});process.exitCode=1;});
