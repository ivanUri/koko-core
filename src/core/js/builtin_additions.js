// Web-platform and ECMAScript built-ins that the embedded V8 does not provide
// by itself. Each one behaves as specified; a member must never be installed as
// an empty placeholder, because pages rely on feature detection.
(function () {
  "use strict";

  const define = (target, members) => {
    for (const name of Object.keys(members)) {
      if (typeof target[name] === "function") continue;
      Object.defineProperty(target, name, {
        value: members[name], writable: true, configurable: true, enumerable: target === globalThis.WebAssembly,
      });
    }
  };

  // Wasm Web API. V8 only exposes the streaming entry points to embedders that
  // provide a native streaming decoder, so consume the whole body instead.
  if (typeof WebAssembly === "object" && typeof Response === "function") {
    const compile = WebAssembly.compile;
    const instantiate = WebAssembly.instantiate;
    const NativeResponse = Response;

    const wasmBytes = async (source) => {
      const response = await source;
      if (!(response instanceof NativeResponse)) throw new TypeError("WebAssembly: argument is not a Response");
      const essence = (response.headers.get("content-type") || "").split(";")[0].trim().toLowerCase();
      if (essence !== "application/wasm") {
        throw new TypeError("WebAssembly: incorrect response MIME type, expected 'application/wasm'");
      }
      if (!response.ok) throw new TypeError("WebAssembly: HTTP status code is not ok");
      return response.arrayBuffer();
    };

    define(WebAssembly, {
      async compileStreaming(source) {
        return compile(await wasmBytes(source));
      },
      async instantiateStreaming(source, importObject) {
        return instantiate(await wasmBytes(source), importObject);
      },
    });
  }

  // ECMAScript upsert methods. The captured natives keep the receiver brand check.
  for (const Collection of [Map, WeakMap]) {
    const { has, get, set } = Collection.prototype;
    define(Collection.prototype, {
      getOrInsert(key, value) {
        if (has.call(this, key)) return get.call(this, key);
        set.call(this, key, value);
        return value;
      },
      getOrInsertComputed(key, callback) {
        const present = has.call(this, key);
        if (typeof callback !== "function") throw new TypeError("getOrInsertComputed: callback is not a function");
        if (present) return get.call(this, key);
        const value = callback(key === 0 ? 0 : key);
        set.call(this, key, value);
        return value;
      },
    });
  }
})();
