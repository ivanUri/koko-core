#!/usr/bin/env node
'use strict';
// Node.js >= 22. No npm dependencies. Local fixture / official Google test key only.
// Start Koko CDP on 127.0.0.1:9222 and serve the repo on 127.0.0.1:8765.
const args = process.argv.slice(2);
const local = args.includes('--local');
const option = (name) => args.find(a => a.startsWith(name + '='))?.slice(name.length + 1);
const origin = 'http://127.0.0.1:8765';
const url = origin + '/labs/' + (local ? 'automation.html' : 'recaptcha.html');
const testKey = '6LeIxAcTAAAAAJcZVRqyHh71UMIEGNQ_MXjiZKhI';
const sleep = ms => new Promise(resolve => setTimeout(resolve, ms));
const timeout = 15000;
const started = Date.now();
let stage = 'startup', lastEvent = null, lastCommand = null;
const counts = {requests:0,responses:0,events:0,timeouts:0};
function log(label, value = {}) {
  console.log('[' + new Date().toISOString() + ' +' + (Date.now()-started) + 'ms] [' + label + '] ' + JSON.stringify(value));
}
function step(name) { stage = name; log('stage', {name}); }
function safeUrl(value) {
  try { const u = new URL(value); return u.origin + u.pathname; }
  catch { return String(value || '').split(/[?#]/)[0]; }
}
function safeText(value) {
  return String(value || '').replace(/https?:\/\/[^\s"'<>]+/g, safeUrl).slice(0, 600);
}
function eventLog(msg) {
  const p = msg.params || {};
  const base = {sessionId:msg.sessionId,method:msg.method};
  counts.events++;
  lastEvent = msg.method;
  switch(msg.method) {
    case 'Page.frameNavigated': log('frame', {...base,id:p.frame?.id,parentId:p.frame?.parentId,url:safeUrl(p.frame?.url),loaderId:p.frame?.loaderId}); break;
    case 'Page.frameAttached': case 'Page.frameDetached': case 'Page.lifecycleEvent':
      log('lifecycle', {...base,frameId:p.frameId,parentFrameId:p.parentFrameId,name:p.name,reason:p.reason,loaderId:p.loaderId}); break;
    case 'Page.domContentEventFired': case 'Page.loadEventFired': log('lifecycle',base); break;
    case 'Runtime.executionContextCreated': log('context', {...base,id:p.context?.id,origin:safeUrl(p.context?.origin),auxData:p.context?.auxData}); break;
    case 'Runtime.executionContextDestroyed': case 'Runtime.executionContextsCleared': log('context', {...base,id:p.executionContextId}); break;
    case 'Runtime.exceptionThrown': {
      const e=p.exceptionDetails || {};
      log('exception',{...base,text:safeText(e.text),description:safeText(e.exception?.description),url:safeUrl(e.url),line:e.lineNumber,column:e.columnNumber,contextId:e.executionContextId,stack:e.stackTrace?.callFrames?.map(x=>({functionName:x.functionName,url:safeUrl(x.url),line:x.lineNumber,column:x.columnNumber}))}); break;
    }
    case 'Runtime.consoleAPICalled': log('console',{...base,type:p.type,contextId:p.executionContextId,args:(p.args||[]).map(a=>({type:a.type,subtype:a.subtype,...(local && typeof a.value==='string'?{value:safeText(a.value)}:{})}))}); break;
    case 'Network.requestWillBeSent': log('network.request',{...base,id:p.requestId,frameId:p.frameId,type:p.type,method:p.request?.method,url:safeUrl(p.request?.url)}); break;
    case 'Network.responseReceived': log('network.response',{...base,id:p.requestId,frameId:p.frameId,type:p.type,status:p.response?.status,url:safeUrl(p.response?.url),mime:p.response?.mimeType}); break;
    case 'Network.loadingFailed': log('network.failed',{...base,id:p.requestId,type:p.type,error:safeText(p.errorText),blockedReason:p.blockedReason,canceled:p.canceled}); break;
    case 'Network.loadingFinished': log('network.finished',{...base,id:p.requestId,bytes:p.encodedDataLength}); break;
    default: log('event',base);
  }
}
let ws, sessionId, seq = 0;
const pending = new Map();

function send(method, params = {}, session = sessionId) {
  const id = ++seq;
  const t0 = Date.now();
  counts.requests++;
  lastCommand = {id,method,stage};
  log('cdp.send',{id,method,session,stage,params: method==='Runtime.evaluate' ? {expression:params.expression,returnByValue:true} : method==='Page.navigate' ? {url:safeUrl(params.url)} : params});
  return new Promise((resolve, reject) => {
    const timer = setTimeout(() => {
      pending.delete(id);
      counts.timeouts++;
      log('cdp.timeout',{id,method,stage,elapsedMs:Date.now()-t0,lastEvent,pending:[...pending.keys()]});
      reject(new Error(`${method}: response timeout (id=${id}, stage=${stage})`));
    }, timeout);
    pending.set(id, {resolve, reject, timer, method,t0});
    try { ws.send(JSON.stringify({id, method, params, ...(session ? {sessionId: session} : {})})); }
    catch (error) { clearTimeout(timer); pending.delete(id); reject(error); }
  });
}
async function evaluate(expression) {
  const result = await send('Runtime.evaluate', {expression, returnByValue: true}).catch(error => { throw new Error(error.message + ' | expression: ' + expression.slice(0, 180)); });
  if (result.exceptionDetails) {
    const e=result.exceptionDetails;
    log('evaluate.exception',{stage,text:safeText(e.text),description:safeText(e.exception?.description),url:safeUrl(e.url),line:e.lineNumber,column:e.columnNumber});
    throw new Error(safeText(e.exception?.description || e.text || 'JS exception'));
  }
  log('evaluate.result',{stage,type:result.result?.type,subtype:result.result?.subtype,hasValue:Object.prototype.hasOwnProperty.call(result.result||{},'value'),value:result.result?.value});
  return result.result?.value;
}
async function poll(expression, ms = 25000) {
  const deadline = Date.now() + ms;
  let attempt = 0;
  do {
    log('poll',{stage,attempt:++attempt,remainingMs:Math.max(0,deadline-Date.now())});
    const value = await evaluate(expression);
    if (value) return value;
    await sleep(250);
  } while (Date.now() < deadline);
  throw new Error('Timed out waiting for fixture/iframe: ' + expression);
}
async function main() {
  log('startup',{node:process.version,platform:process.platform,arch:process.arch,mode:local?'local':'official-test-key',url,networkTrace:args.includes('--network'),timeout});
  step('cdp-discovery');
  const response = await fetch('http://127.0.0.1:9222/json/version', {signal: AbortSignal.timeout(5000)});
  if (!response.ok) throw new Error('CDP discovery: HTTP ' + response.status);
  const discovery = await response.json();
  log('discovery',{status:response.status,browser:discovery.Browser,protocol:discovery['Protocol-Version'],webSocket:safeUrl(discovery.webSocketDebuggerUrl)});
  const {webSocketDebuggerUrl} = discovery;
  step('websocket-connect');
  if (!webSocketDebuggerUrl) throw new Error('Missing webSocketDebuggerUrl');
  ws = new WebSocket(webSocketDebuggerUrl);
  ws.addEventListener('message', event => {
    let msg;
    try { msg = JSON.parse(String(event.data)); }
    catch(error) { log('websocket.invalid-message',{error:error.message}); return; }
    if (msg.id && pending.has(msg.id)) {
      const p = pending.get(msg.id); pending.delete(msg.id); clearTimeout(p.timer);
      counts.responses++;
      log('cdp.recv',{id:msg.id,method:p.method,elapsedMs:Date.now()-p.t0,ok:!msg.error,error:msg.error?{code:msg.error.code,message:safeText(msg.error.message)}:undefined,resultKeys:Object.keys(msg.result||{})});
      if (msg.error) p.reject(new Error(`${p.method}: ${safeText(msg.error.message)}`));
      else p.resolve(msg.result || {});
    } else if (msg.method) eventLog(msg);
    else log('cdp.unmatched',{id:msg.id});
  });
  ws.addEventListener('close', event => {
    log('websocket.close',{code:event.code,reason:safeText(event.reason),pending:[...pending.keys()]});
    for (const p of pending.values()) { clearTimeout(p.timer); p.reject(new Error('CDP connection closed')); }
    pending.clear();
  });
  await new Promise((resolve, reject) => {
    const timer = setTimeout(() => reject(new Error('WebSocket connection timeout')), 5000);
    ws.addEventListener('open', () => {clearTimeout(timer); resolve();}, {once: true});
    ws.addEventListener('error', () => {clearTimeout(timer); reject(new Error('WebSocket connection failed'));}, {once: true});
  });
  step('create-target');
  const {targetId} = await send('Target.createTarget', {url:'about:blank'}, null);
  step('attach-target');
  ({sessionId} = await send('Target.attachToTarget', {targetId, flatten:true}, null));
  step('enable-domains');
  await send('Page.enable');
  await send('Runtime.enable');
  if (args.includes('--network')) {
    try { await send('Network.enable'); }
    catch(error) { log('optional-domain.failed',{domain:'Network',error:error.message}); }
  }
  step('navigate');
  console.log('[navigate]', url);
  const nav = await send('Page.navigate', {url});
  if (nav.errorText) throw new Error(nav.errorText);
  step('document-ready');
  await poll(`location.href === ${JSON.stringify(url)} && document.readyState !== 'loading'`);
  step('fixture-check');
  if (!local) {
    const key = await evaluate(`document.querySelector('.g-recaptcha')?.getAttribute('data-sitekey')`);
    if (key !== testKey) throw new Error('Refusing to click: not the official test-key fixture.');
  }
  if (local) {
    step('install-local-input-observer');
    await poll(`(() => {
      const f=document.querySelector('#challenge-frame');
      const d=f?.contentDocument;
      if(!d?.querySelector('[data-lab-tile="0"]')) return false;
      window.__kokoInputTrace=[];
      const watch=(doc,label)=>{
        for(const type of ['pointerdown','mousedown','pointerup','mouseup','click','focusin','change']) {
          doc.addEventListener(type,e=>{
            window.__kokoInputTrace.push({doc:label,type:e.type,tag:e.target?.tagName,id:e.target?.id,tile:e.target?.getAttribute?.('data-lab-tile'),x:e.clientX,y:e.clientY,button:e.button,buttons:e.buttons,isTrusted:e.isTrusted,time:Date.now()});
          },true);
        }
      };
      watch(document,'parent');watch(d,'child');
      return true;
    })()`);
  }
  step('geometry');
  const point = await poll(local ? `(() => {
    const f = document.querySelector('#challenge-frame');
    const b = f?.contentDocument?.querySelector('[data-lab-tile="0"]');
    if (!b) return null;
    const r = f.getBoundingClientRect(), t = b.getBoundingClientRect();
    const describe = v => ({type:typeof v,value:String(v)});
    const cx = t.left + t.width / 2, cy = t.top + t.height / 2;
    let hit=null, hitError=null;
    try { hit=f.contentDocument.elementFromPoint(cx,cy); } catch(e) { hitError=String(e); }
    const styles=el=>{try{const c=el.ownerDocument.defaultView.getComputedStyle(el);return {display:c.display,visibility:c.visibility,pointerEvents:c.pointerEvents,position:c.position,overflow:c.overflow,transform:c.transform};}catch(e){return {error:String(e)}}};
    return {
      x:r.left+f.clientLeft+cx,y:r.top+f.clientTop+cy,
      rect:{left:r.left,top:r.top,width:r.width,height:r.height},
      geometry:{
        parentRect:{left:r.left,top:r.top,width:r.width,height:r.height},
        childRect:{left:t.left,top:t.top,width:t.width,height:t.height},
        clientLeft:describe(f.clientLeft),clientTop:describe(f.clientTop),
        clientWidth:describe(f.clientWidth),clientHeight:describe(f.clientHeight),
        childViewport:{width:describe(f.contentWindow?.innerWidth),height:describe(f.contentWindow?.innerHeight)},
        childCenter:{x:describe(cx),y:describe(cy)},
        childReadyState:f.contentDocument.readyState,
        parentViewport:{width:describe(window.innerWidth),height:describe(window.innerHeight)},
        frameStyle:styles(f),targetStyle:styles(b),childHitError:hitError,
        childHit:hit?{tag:hit.tagName,tile:hit.getAttribute('data-lab-tile')}:null,
        projected:{x:describe(r.left+f.clientLeft+cx),y:describe(r.top+f.clientTop+cy)}
      }
    };
  })()` : `(() => {
    const f = document.querySelector('.g-recaptcha iframe');
    if (!f) return null;
    const r = f.getBoundingClientRect();
    if (!r.width || !r.height) return null;
    return {x:r.left+28,y:r.top+r.height/2,rect:{left:r.left,top:r.top,width:r.width,height:r.height}};
  })()`);
  // Allow time for child-frame scripts to finish initialization.
  await sleep(1500);
  step('validate-coordinates');
  const x = option('--x') === undefined ? point.x : Number(option('--x'));
  const y = option('--y') === undefined ? point.y : Number(option('--y'));
  const r = point.rect;
  if (local) console.log('[geometry]', JSON.stringify(point.geometry, null, 2));
  log('candidate',{x,y,rect:r,finiteX:Number.isFinite(x),finiteY:Number.isFinite(y),positiveRect:r.width>0&&r.height>0,insideX:x>=r.left&&x<r.left+r.width,insideY:y>=r.top&&y<r.top+r.height});
  if (local && (!(r.width>0)||!(r.height>0))) throw new Error('Invalid iframe dimensions');
  if (!Number.isFinite(x) || !Number.isFinite(y) || x < r.left || x >= r.left+r.width || y < r.top || y >= r.top+r.height) throw new Error('Click must be inside the local fixture iframe bounds.');
  console.log('[iframe]', point.rect, '[click]', {x,y});
  step('parent-hit-test');
  console.log('[top document hit]', await evaluate(`(() => {const e=document.elementFromPoint(${x},${y});return e?{tag:e.tagName,id:e.id}:null})()`));
  const state = local ? `document.querySelector('#challenge-frame')?.contentDocument?.querySelector('[data-lab-tile="0"]')?.getAttribute('aria-pressed') === 'true'` : `document.querySelector('main')?.getAttribute('data-state')`;
  step('state-before-input');
  const before = await evaluate(state);
  console.log('[before]', before);
  if (local ? before : before === 'verified') throw new Error('Fixture already active before click; cannot attribute result.');
  // One ordinary CDP mouse press and release, not HTMLElement.click().
  step('mouse-press');
  await send('Input.dispatchMouseEvent', {type:'mousePressed', x,y,button:'left',buttons:1,clickCount:1});
  await sleep(100);
  step('mouse-release');
  await send('Input.dispatchMouseEvent', {type:'mouseReleased', x,y,button:'left',buttons:0,clickCount:1});
  console.log('[CDP] mousePressed / mouseReleased acknowledged');
  step('observe-state');
  const deadline = Date.now() + (local ? 5000 : 15000);
  let after;
  do {
    after = await evaluate(state);
    if (local ? after : after === 'verified') break;
    await sleep(250);
  } while (Date.now() < deadline);
  console.log('[after]', after);
  if (local) {
    step('read-local-input-trace');
    log('input.trace',await evaluate('window.__kokoInputTrace || []'));
  }
  if (local ? after : after === 'verified') {
    console.log('PASS: observable fixture state changed after the CDP click.');
  } else {
    console.log(local ? 'FAIL: local button did not change state.' : 'INCONCLUSIVE: no test verification callback; click routing or widget initialization may have failed.');
    process.exitCode = 2;
  }
}
main().catch(error => {log('error',{stage,message:error.message,stack:error.stack,lastCommand,lastEvent}); process.exitCode = 1;}).finally(() => {
  log('summary',{stage,exitCode:process.exitCode||0,elapsedMs:Date.now()-started,...counts,lastCommand,lastEvent,pending:[...pending.keys()]});
  if (ws) ws.close();
});
