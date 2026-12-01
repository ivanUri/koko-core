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
let ws, sessionId, seq = 0;
const pending = new Map();

function send(method, params = {}, session = sessionId) {
  const id = ++seq;
  return new Promise((resolve, reject) => {
    const timer = setTimeout(() => {
      pending.delete(id);
      reject(new Error(`${method}: response timeout`));
    }, timeout);
    pending.set(id, {resolve, reject, timer, method});
    try { ws.send(JSON.stringify({id, method, params, ...(session ? {sessionId: session} : {})})); }
    catch (error) { clearTimeout(timer); pending.delete(id); reject(error); }
  });
}
async function evaluate(expression) {
  const result = await send('Runtime.evaluate', {expression, returnByValue: true}).catch(error => { throw new Error(error.message + ' | expression: ' + expression.slice(0, 180)); });
  if (result.exceptionDetails) throw new Error(result.exceptionDetails.exception?.description || result.exceptionDetails.text || 'JS exception');
  return result.result?.value;
}
async function poll(expression, ms = 25000) {
  const deadline = Date.now() + ms;
  do {
    const value = await evaluate(expression);
    if (value) return value;
    await sleep(250);
  } while (Date.now() < deadline);
  throw new Error('Timed out waiting for fixture/iframe: ' + expression);
}
async function main() {
  const response = await fetch('http://127.0.0.1:9222/json/version', {signal: AbortSignal.timeout(5000)});
  if (!response.ok) throw new Error('CDP discovery: HTTP ' + response.status);
  const {webSocketDebuggerUrl} = await response.json();
  if (!webSocketDebuggerUrl) throw new Error('Missing webSocketDebuggerUrl');
  ws = new WebSocket(webSocketDebuggerUrl);
  ws.addEventListener('message', event => {
    const msg = JSON.parse(String(event.data));
    if (msg.id && pending.has(msg.id)) {
      const p = pending.get(msg.id); pending.delete(msg.id); clearTimeout(p.timer);
      if (msg.error) p.reject(new Error(`${p.method}: ${JSON.stringify(msg.error)}`));
      else p.resolve(msg.result || {});
    } else if (msg.method === 'Runtime.exceptionThrown') {
      console.error('[JS exception]', msg.params?.exceptionDetails?.exception?.description || msg.params?.exceptionDetails?.text);
    } else if (msg.method === 'Page.frameNavigated') {
      console.log('[frame]', msg.params?.frame?.url);
    }
  });
  ws.addEventListener('close', () => {
    for (const p of pending.values()) { clearTimeout(p.timer); p.reject(new Error('CDP connection closed')); }
    pending.clear();
  });
  await new Promise((resolve, reject) => {
    const timer = setTimeout(() => reject(new Error('WebSocket connection timeout')), 5000);
    ws.addEventListener('open', () => {clearTimeout(timer); resolve();}, {once: true});
    ws.addEventListener('error', () => {clearTimeout(timer); reject(new Error('WebSocket connection failed'));}, {once: true});
  });
  const {targetId} = await send('Target.createTarget', {url:'about:blank'}, null);
  ({sessionId} = await send('Target.attachToTarget', {targetId, flatten:true}, null));
  await send('Page.enable');
  await send('Runtime.enable');
  console.log('[navigate]', url);
  const nav = await send('Page.navigate', {url});
  if (nav.errorText) throw new Error(nav.errorText);
  await poll(`location.href === ${JSON.stringify(url)} && document.readyState !== 'loading'`);
  if (!local) {
    const key = await evaluate(`document.querySelector('.g-recaptcha')?.getAttribute('data-sitekey')`);
    if (key !== testKey) throw new Error('Refusing to click: not the official test-key fixture.');
  }
  const point = await poll(local ? `(() => {
    const f = document.querySelector('#challenge-frame');
    const b = f?.contentDocument?.querySelector('[data-lab-tile="0"]');
    if (!b) return null;
    const r = f.getBoundingClientRect(), t = b.getBoundingClientRect();
    if (!r.width || !t.width) return null;
    const describe = v => ({type:typeof v,value:String(v)});
    const cx = t.left + t.width / 2, cy = t.top + t.height / 2;
    const hit = f.contentDocument.elementFromPoint(cx, cy);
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
  const x = option('--x') === undefined ? point.x : Number(option('--x'));
  const y = option('--y') === undefined ? point.y : Number(option('--y'));
  const r = point.rect;
  if (local) console.log('[geometry]', JSON.stringify(point.geometry, null, 2));
  console.log('[candidate]', JSON.stringify({x,y,rect:r}));
  if (!Number.isFinite(x) || !Number.isFinite(y) || x < r.left || x >= r.left+r.width || y < r.top || y >= r.top+r.height) throw new Error('Click must be inside the local fixture iframe bounds.');
  console.log('[iframe]', point.rect, '[click]', {x,y});
  console.log('[top document hit]', await evaluate(`(() => {const e=document.elementFromPoint(${x},${y});return e?{tag:e.tagName,id:e.id}:null})()`));
  const state = local ? `document.querySelector('#challenge-frame')?.contentDocument?.querySelector('[data-lab-tile="0"]')?.getAttribute('aria-pressed') === 'true'` : `document.querySelector('main')?.getAttribute('data-state')`;
  const before = await evaluate(state);
  console.log('[before]', before);
  if (local ? before : before === 'verified') throw new Error('Fixture already active before click; cannot attribute result.');
  // One ordinary CDP mouse press and release, not HTMLElement.click().
  await send('Input.dispatchMouseEvent', {type:'mousePressed', x,y,button:'left',buttons:1,clickCount:1});
  await sleep(100);
  await send('Input.dispatchMouseEvent', {type:'mouseReleased', x,y,button:'left',buttons:0,clickCount:1});
  console.log('[CDP] mousePressed / mouseReleased acknowledged');
  const deadline = Date.now() + (local ? 5000 : 15000);
  let after;
  do {
    after = await evaluate(state);
    if (local ? after : after === 'verified') break;
    await sleep(250);
  } while (Date.now() < deadline);
  console.log('[after]', after);
  if (local ? after : after === 'verified') {
    console.log('PASS: observable fixture state changed after the CDP click.');
  } else {
    console.log(local ? 'FAIL: local button did not change state.' : 'INCONCLUSIVE: no test verification callback; click routing or widget initialization may have failed.');
    process.exitCode = 2;
  }
}
main().catch(error => {console.error('[ERROR]', error.message); process.exitCode = 1;}).finally(() => {if (ws) ws.close();});
