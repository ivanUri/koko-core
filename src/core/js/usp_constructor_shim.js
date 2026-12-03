(function () {
  const Native = URLSearchParams;
  function isSequenceSequenceStrings(value) {
    if (!Array.isArray(value)) return false;
    for (const pair of value) {
      if (!Array.isArray(pair) || pair.length !== 2) return true;
    }
    return false;
  }
  function validateInit(init) {
    if (init === null || init === undefined) return;
    if (typeof init === "function") return;
    if (typeof DOMException !== "undefined" && init === DOMException.prototype) {
      throw new TypeError();
    }
    if (Array.isArray(init) && isSequenceSequenceStrings(init)) {
      throw new TypeError();
    }
  }
  function USP() {
    if (new.target) {
      if (arguments.length) validateInit(arguments[0]);
      // Passing an explicit undefined should select the same empty-init arm
      // as omitting the optional constructor argument. The native bridge
      // treats a one-argument undefined call differently on this path.
      if (arguments.length === 0 || (arguments.length === 1 && arguments[0] === undefined)) {
        // Build through a non-empty branded path, then remove the temporary
        // pair. The native bridge's empty-init path loses the receiver brand.
        const empty = Reflect.construct(Native, ["__koko_empty__="], new.target);
        empty.delete("__koko_empty__");
        return empty;
      }
      return Reflect.construct(Native, arguments, new.target);
    }
    return Native.apply(this, arguments);
  }
  Object.defineProperty(USP, "prototype", {
    value: Native.prototype,
    writable: false,
    enumerable: false,
    configurable: false,
  });
  Object.defineProperty(USP, "name", { value: "URLSearchParams", configurable: true });
  Object.defineProperty(USP, "length", { value: Native.length, configurable: true });
  Object.defineProperty(USP.prototype, "constructor", {
    value: USP,
    writable: true,
    enumerable: false,
    configurable: true,
  });
  Object.defineProperty(USP.prototype, Symbol.iterator, {
    value: Native.prototype.entries,
    writable: true,
    enumerable: false,
    configurable: true,
  });
  globalThis.URLSearchParams = USP;
})();
