#!/usr/bin/env node
'use strict';

// Native HTML checkbox in a local iframe -> parent UI update -> one HTML dump.
// No CDP, external widgets, tokens or programmatic checkbox activation.
const http = require('node:http');
const { spawn } = require('node:child_process');
const { randomBytes } = require('node:crypto');
const fs = require('node:fs');
const path = require('node:path');

const root = path.resolve(__dirname, '..');
const id = randomBytes(12).toString('hex');
const args = process.argv.slice(2);
const started = Date.now();
const successText = '✓ Checkbox local đã được chọn thành công!';
const sequence = 'pointerdown,mousedown,pointerup,mouseup,click';

function log(stage, data) {
  console.log('[' + stage + ' +' + (Date.now() - started) + 'ms] ' + JSON.stringify(data));
}
function check(condition, message) {
  if (!condition) throw new Error(message);
}

const child = '<!doctype html><html><head><meta charset="utf-8"><style>' +
  'html,body{margin:0;padding:0}#local-checkbox{appearance:auto;display:block;box-sizing:border-box;width:32px;height:32px;margin:24px}' +
  '</style></head><body><input type="checkbox" id="local-checkbox" aria-label="Select local item">' +
  '<output id="child-state">unchecked</output><script>(' + function (runId) {
    const control = document.getElementById('local-checkbox');
    const initial = control.checked;
    const events = [];
    const expected = ['pointerdown','mousedown','pointerup','mouseup','click'];
    let inputs = 0, changes = 0;
    for (const type of expected) control.addEventListener(type, e => {
      events.push({type:e.type,trusted:e.isTrusted === true});
    });
    control.addEventListener('input', () => inputs++);
    control.addEventListener('change', () => {
      changes++;
      const trusted = events.length === expected.length &&
        events.every((e,i) => e.type === expected[i] && e.trusted);
      document.getElementById('child-state').textContent = control.checked ? 'checked' : 'unchecked';
      document.body.setAttribute('data-native-events',events.map(e=>e.type).join(','));
      document.body.setAttribute('data-native-trusted',String(trusted));
      document.body.setAttribute('data-input-count',String(inputs));
      document.body.setAttribute('data-change-count',String(changes));
      parent.postMessage({kind:'local-checkbox-change',id:runId,initial,checked:control.checked},location.origin);
    });
    document.body.setAttribute('data-initial-checked',String(initial));
    parent.postMessage({kind:'local-checkbox-ready',id:runId},location.origin);
  }.toString() + ')(' + JSON.stringify(id) + ');</script></body></html>';

const parent = '<!doctype html><html lang="vi"><head><meta charset="utf-8"><title>Local checkbox integration</title><style>' +
  'body{margin:24px;font:16px system-ui,sans-serif;background:#f1f5f9;color:#172033}' +
  'main{max-width:560px;margin:32px auto;padding:28px;border:1px solid #cbd5e1;border-radius:12px;background:white}' +
  'iframe{display:block;box-sizing:content-box;width:240px;height:120px;border:0;padding:0}' +
  'main[data-state="passed"]{background:#f0fdf4;border-color:#15803d}' +
  'main[data-state="passed"] #status{color:#166534;font-weight:700;font-size:22px}' +
  '[hidden]{display:none!important}</style></head><body>' +
  '<main id="panel" data-state="loading"><h1>Kiểm thử checkbox trong iframe</h1>' +
  '<p id="status" role="status">Đang tải iframe...</p><p id="details" hidden></p></main><script>(' + function (runId, message) {
    const panel = document.getElementById('panel');
    const status = document.getElementById('status');
    const details = document.getElementById('details');
    const frame = document.createElement('iframe');
    frame.id = 'local-frame';
    frame.title = 'Local form';
    let parentEvents = 0;
    for (const type of ['pointerdown','mousedown','pointerup','mouseup','click']) {
      document.addEventListener(type, () => parentEvents++, true);
    }
    window.addEventListener('message', e => {
      if (e.origin !== location.origin || e.source !== frame.contentWindow || e.data?.id !== runId) return;
      const doc = frame.contentDocument;
      const control = doc?.getElementById('local-checkbox');
      const body = doc?.body;
      if (e.data.kind === 'local-checkbox-ready') {
        if (panel.getAttribute('data-state') !== 'loading' || control?.checked !== false ||
            body?.getAttribute('data-initial-checked') !== 'false') return;
        panel.setAttribute('data-state','ready');
        frame.setAttribute('data-ready','true');
        status.textContent = 'Sẵn sàng kiểm thử';
        return;
      }
      if (e.data.kind !== 'local-checkbox-change') return;
      const valid = panel.getAttribute('data-state') === 'ready' && e.data.initial === false &&
        e.data.checked === true && control?.checked === true && parentEvents === 0 &&
        body?.getAttribute('data-initial-checked') === 'false' &&
        body?.getAttribute('data-native-events') === 'pointerdown,mousedown,pointerup,mouseup,click' &&
        body?.getAttribute('data-native-trusted') === 'true' &&
        body?.getAttribute('data-input-count') === '1' && body?.getAttribute('data-change-count') === '1';
      if (!valid) {
        panel.setAttribute('data-state','failed');
        status.textContent = 'Kiểm thử checkbox không đạt';
        return;
      }
      // Store only observations made from the actual child DOM. Update the
      // parent's UI at runtime, not by post-processing the exported file.
      panel.setAttribute('data-run',runId);
      panel.setAttribute('data-checked',String(control.checked));
      panel.setAttribute('data-events',body.getAttribute('data-native-events'));
      panel.setAttribute('data-parent-events',String(parentEvents));
      panel.setAttribute('data-state','passed');
      status.textContent = message;
      details.textContent = 'Native input, change và callback từ iframe đã được xác nhận.';
      details.removeAttribute('hidden');
      // No live iframe remains in the result page; the single export works
      // offline without a server or an additional child HTML file.
      frame.remove();
    });
    frame.src = '/child';
    panel.appendChild(frame);
  }.toString() + ')(' + JSON.stringify(id) + ',' + JSON.stringify(successText) + ');</script></body></html>';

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
function run(bin,argv){
  return new Promise((resolve,reject)=>{
    log('spawn',{bin,argv});
    const proc=spawn(bin,argv,{cwd:root,stdio:['ignore','pipe','pipe']});
    let timedOut=false;
    const timer=setTimeout(()=>{timedOut=true;proc.kill('SIGKILL');},45000);
    for(const stream of [proc.stdout,proc.stderr])stream.on('data',c=>process.stderr.write(c));
    proc.once('error',e=>{clearTimeout(timer);reject(e);});
    proc.once('close',(code,signal)=>{
      clearTimeout(timer);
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
  const result={scope:'LOCAL_HTML_CHECKBOX_PARENT_UI',finalHtml:raw};
  try{
    const port=await listen();
    const predicate='(() => {const p=document.getElementById("panel"),s=document.getElementById("status");'+
      'return !!p && !!s && p.getAttribute("data-state")==="passed" && p.getAttribute("data-run")==='+JSON.stringify(id)+
      ' && p.getAttribute("data-checked")==="true" && p.getAttribute("data-events")==='+JSON.stringify(sequence)+
      ' && p.getAttribute("data-parent-events")==="0" && s.textContent==='+JSON.stringify(successText)+
      ' && !document.getElementById("local-frame");})()';
    const exit=await run(bin,['fetch','--wait-until','load','--wait-ms','10000','--wait-selector','#local-frame[data-ready="true"]',
      '--click-selector','#local-frame','--click-offset-x','40','--click-offset-y','40',
      '--wait-script',predicate,'--strip-mode','js','--dump-html-file',raw,
      '--terminate-ms','30000','http://127.0.0.1:'+port+'/']);
    result.coreExit=exit;
    check(exit.code===0&&!exit.signal&&!exit.timedOut,'Core did not meet native activation and parent UI predicate');
    check(requests.includes('/')&&requests.includes('/child'),'Missing document requests');
    check(fs.existsSync(raw),'Missing DOM dump');
    const html=fs.readFileSync(raw,'utf8');
    const mainTag=[...html.matchAll(/<main\b[^>]*>/gi)].find(m=>attrs(m[0]).get('id')==='panel');
    check(mainTag,'Missing parent panel');
    const state=attrs(mainTag[0]);
    check(state.get('data-state')==='passed'&&state.get('data-run')===id&&state.get('data-checked')==='true'&&
      state.get('data-events')===sequence&&state.get('data-parent-events')==='0','Final HTML is missing verified local observations');
    const status=[...html.matchAll(/(<p\b[^>]*>)([\s\S]*?)<\/p\s*>/gi)].find(m=>attrs(m[1]).get('id')==='status');
    check(status&&!attrs(status[1]).has('hidden')&&status[2].replace(/&#(?:10003|x2713);/gi,'✓').trim()===successText,
      'Final HTML is missing the visible parent success text');
    check(!/<iframe\b/i.test(html),'Final HTML still depends on an iframe');
    check(!/<script\b/i.test(html),'Final HTML unexpectedly contains executable scripts');
    result.result='PASS';
    console.log(successText);
  }catch(error){
    result.result='FAIL';
    result.reason=error.message;
    process.exitCode=1;
  }finally{
    log('summary',result);
    server.closeAllConnections?.();
    await new Promise(resolve=>server.close(resolve));
  }
}
main().catch(error=>{log('error',{message:error.message});process.exitCode=1;});
