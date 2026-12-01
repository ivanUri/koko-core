(function installKokoCaptchaLab(global) {
  'use strict';

  const policy = {
    allowedOrigins: new Set([
      'http://127.0.0.1:8765',
      'http://localhost:8765',
    ]),
    allowedFrameOrigins: new Set([
      'http://127.0.0.1:8765',
      'http://localhost:8765',
    ]),
    maxFrameDepth: 4,
  };

  function assertLocalOrigin(rawUrl, label) {
    const url = new URL(rawUrl, global.location.href);
    if (!policy.allowedOrigins.has(url.origin) && !policy.allowedFrameOrigins.has(url.origin)) {
      throw new Error(`${label} is outside the local lab policy: ${url.origin}`);
    }
    return url;
  }

  function frameFor(input) {
    const frame = typeof input === 'string' ? document.querySelector(input) : input;
    if (!(frame instanceof HTMLIFrameElement)) throw new Error('lab frame was not found');
    if (frame.src) assertLocalOrigin(frame.src, 'frame URL');
    return frame;
  }

  function send(frame, type) {
    const targetOrigin = new URL(frame.src || global.location.href, global.location.href).origin;
    if (!policy.allowedFrameOrigins.has(targetOrigin)) throw new Error(`frame origin is not allowed: ${targetOrigin}`);
    frame.contentWindow.postMessage({ source: 'koko-local-captcha-lab', type }, targetOrigin);
  }

  async function loadLocalModel(modelPath) {
    assertLocalOrigin(modelPath, 'model URL');
    if (!global.ort?.InferenceSession) throw new Error('onnxruntime-web is not loaded in the lab page');
    const modelUrl = new URL(modelPath, global.location.href);
    const wasmRoot = new URL('../captcha/dist/', global.location.href).href;
    if (global.ort.env?.wasm) {
      global.ort.env.wasm.wasmPaths = wasmRoot;
    }
    return global.ort.InferenceSession.create(modelUrl.href);
  }

  async function inferLocalTensor({ modelPath, inputName, data, dims }) {
    const session = await loadLocalModel(modelPath);
    if (!inputName || !Array.isArray(dims) || !(data instanceof Float32Array)) {
      throw new Error('local inference requires inputName, dims and Float32Array data');
    }
    const input = new global.ort.Tensor('float32', data, dims);
    return session.run({ [inputName]: input });
  }

  async function solve(options = {}) {
    assertLocalOrigin(global.location.href, 'page URL');
    const frame = frameFor(options.frame || '#challenge-frame');
    send(frame, 'solve-local');
    return { mode: 'local-only', frameOrigin: new URL(frame.src, global.location.href).origin };
  }

  function reset(options = {}) {
    assertLocalOrigin(global.location.href, 'page URL');
    send(frameFor(options.frame || '#challenge-frame'), 'reset-local');
  }

  global.KokoCaptchaLab = Object.freeze({
    policy,
    loadLocalModel,
    inferLocalTensor,
    solve,
    reset,
  });
})(window);
