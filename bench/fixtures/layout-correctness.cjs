'use strict';

// Local, read-only CSS fixtures. No input automation or external resources.
const base = 'html,body{margin:0;padding:0}body{font:16px Arial,sans-serif}';
const cases = [
  { id:'box-model', css:'#outer{width:240px;height:120px;margin:12px;padding:8px;border:2px solid black}#inner{width:80px;height:30px;margin:4px;padding:3px;border:1px solid black}', html:'<div id="outer"><div id="inner"></div></div>', probes:['outer','inner'] },
  { id:'inline-flow', css:'#line{width:320px;font-size:0;line-height:32px}#a,#b{display:inline-block;vertical-align:top;width:48px;height:20px}#b{margin-left:7px}', html:'<div id="line"><span id="a"></span><span id="b"></span></div>', probes:['line','a','b'] },
  { id:'relative-position', css:'#outer{width:240px;height:100px}#a,#b{width:50px;height:24px}#a{position:relative;left:12px;top:8px}', html:'<div id="outer"><div id="a"></div><div id="b"></div></div>', probes:['outer','a','b'] },
  { id:'containing-block', css:'#outer{position:relative;margin:12px;width:260px;height:140px;padding:9px;border:2px solid black}#inner{position:absolute;top:20px;left:25px;width:60px;height:30px}', html:'<div id="outer"><div id="inner"></div></div>', probes:['outer','inner'] },
  { id:'percentage-size', css:'#outer{width:280px;height:100px}#inner{width:50%;height:40%}', html:'<div id="outer"><div id="inner"></div></div>', probes:['outer','inner'] },
  { id:'display-none', css:'#outer{width:200px}#a{display:none;width:60px;height:40px}#b{width:60px;height:20px}', html:'<div id="outer"><div id="a"></div><div id="b"></div></div>', probes:['outer','a','b'] },
  { id:'flex-row', css:'#outer{display:flex;width:240px;height:60px;gap:8px}#a,#b{flex:0 0 70px;height:30px}', html:'<div id="outer"><div id="a"></div><div id="b"></div></div>', probes:['outer','a','b'] },
  { id:'grid-tracks', css:'#outer{display:grid;width:240px;height:100px;grid-template-columns:80px 120px;grid-template-rows:32px 40px;gap:6px}', html:'<div id="outer"><div id="a"></div><div id="b"></div><div id="c"></div></div>', probes:['outer','a','b','c'] },
  { id:'style-mutation', css:'#outer{width:240px}#a{height:30px;width:50px}#b{height:20px;width:50px}', html:'<div id="outer"><div id="a"></div><div id="b"></div></div>', probes:['outer','a','b'], mutation:"document.getElementById('a').style.height = '70px';" },
  { id:'frame-viewport', css:'#host{display:block;width:480px;height:240px;border:0}', html:'<iframe id="host" src="/frame-child"></iframe>', probes:['host'], frame:true },
];

function readProbes(ids) {
  const result = {};
  const props = ['display','position','width','height','box-sizing','margin-top','padding-top','border-top-width'];
  for (const id of ids) {
    const el = document.getElementById(id);
    if (!el) throw new Error('Missing probe: ' + id);
    const rect = el.getBoundingClientRect();
    const css = getComputedStyle(el);
    const values = {};
    for (const p of props) values[p] = css.getPropertyValue(p).trim();
    const geometry = {};
    for (const key of ['x','y','width','height']) {
      if (!Number.isFinite(rect[key])) throw new Error('Non-finite geometry: ' + id + '.' + key);
      geometry[key] = rect[key];
    }
    result[id] = { rect:geometry, style:values };
  }
  return result;
}

function reportScript(code) {
  return '<script>' + code + '</script>';
}

function documentFor(spec) {
  const head = '<!doctype html><meta charset="utf-8"><title>Layout correctness</title><style>' + base + spec.css + '</style>';
  const setup = 'const read=' + readProbes.toString() + ';const publish=v=>document.getElementById("layout-result").setAttribute("data-layout-report",encodeURIComponent(JSON.stringify(v)));';
  const result = '<output id="layout-result" hidden></output>';
  if (spec.frame) {
    return head + '<body>' + result + reportScript(setup + 'window.addEventListener("message",event=>{const host=document.getElementById("host");if(event.origin!==location.origin||!host||event.source!==host.contentWindow||event.data?.kind!=="layout-viewport")return;try{publish({status:"ok",initial:read(["host"]),child:event.data.viewport});}catch(e){publish({status:"error",message:String(e)});}});') + spec.html;
  }
  return head + '<body>' + spec.html + result + reportScript(setup + 'try{const initial=read(' + JSON.stringify(spec.probes) + ');' + (spec.mutation || '') + 'publish({status:"ok",initial' + (spec.mutation ? ',updated:read(' + JSON.stringify(spec.probes) + ')' : '') + '});}catch(e){publish({status:"error",message:String(e)});}');
}

const childDocument = '<!doctype html><meta charset="utf-8"><style>html,body{margin:0}</style><body><script>parent.postMessage({kind:"layout-viewport",viewport:{width:innerWidth,height:innerHeight}},location.origin);</script>';

module.exports = { cases, documentFor, childDocument };
