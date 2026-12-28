// URLPattern, following https://urlpattern.spec.whatwg.org/. Component
// canonicalization is delegated to the engine's own URL parser.
(function () {
  "use strict";
  if (typeof URL !== "function" || typeof globalThis.URLPattern === "function") return;

  const NativeURL = URL;
  const COMPONENTS = ["protocol", "username", "password", "hostname", "port", "pathname", "search", "hash"];
  const SPECIAL_PORTS = { http: "80", https: "443", ws: "80", wss: "443", ftp: "21", file: "" };
  const SEGMENT = "segment-wildcard";
  const FULL = ".*";

  const fail = (message) => { throw new TypeError("URLPattern: " + message); };

  // Tokenizer. In lenient mode (constructor strings) errors become tokens.
  const isNameChar = (char, first) =>
    first ? /^[$_\p{ID_Start}]$/u.test(char) : /^[$_\u200C\u200D\p{ID_Continue}]$/u.test(char);
  const isASCII = (char) => char.codePointAt(0) < 128;

  function tokenize(chars, lenient) {
    const tokens = [];
    let i = 0;
    const add = (type, next, valueStart, valueEnd) => {
      tokens.push({ type, index: i, value: chars.slice(valueStart, valueEnd).join("") });
      i = next;
    };
    const invalid = (next, valueStart) => {
      if (!lenient) fail("invalid pattern");
      add("invalid-char", next, valueStart, next);
    };
    while (i < chars.length) {
      const char = chars[i];
      if (char === "*") add("asterisk", i + 1, i, i + 1);
      else if (char === "+" || char === "?") add("other-modifier", i + 1, i, i + 1);
      else if (char === "{") add("open", i + 1, i, i + 1);
      else if (char === "}") add("close", i + 1, i, i + 1);
      else if (char === "\\") {
        if (i === chars.length - 1) invalid(i + 1, i);
        else add("escaped-char", i + 2, i + 1, i + 2);
      } else if (char === ":") {
        let end = i + 1;
        while (end < chars.length && isNameChar(chars[end], end === i + 1)) end++;
        if (end === i + 1) invalid(i + 1, i);
        else add("name", end, i + 1, end);
      } else if (char === "(") {
        let depth = 1;
        let end = i + 1;
        const start = end;
        let broken = false;
        while (end < chars.length) {
          const c = chars[end];
          if (!isASCII(c) || (end === start && c === "?")) { broken = true; break; }
          if (c === "\\") {
            if (end === chars.length - 1 || !isASCII(chars[end + 1])) { broken = true; break; }
            end += 2;
            continue;
          }
          if (c === ")") {
            depth--;
            if (depth === 0) { end++; break; }
          } else if (c === "(") {
            depth++;
            if (end === chars.length - 1 || chars[end + 1] !== "?") { broken = true; break; }
          }
          end++;
        }
        if (broken || depth !== 0 || end - start - 1 === 0) invalid(i + 1, i);
        else add("regexp", end, start, end - 1);
      } else add("char", i + 1, i, i + 1);
    }
    add("end", i, i, i);
    return tokens;
  }

  const escapeRegExp = (text) => text.replace(/[.+*?^${}()[\]|/\\]/g, "\\$&");
  const escapePattern = (text) => text.replace(/[+*?:{}()\\]/g, "\\$&");

  const DEFAULT_OPTIONS = { delimiter: "", prefix: "", ignoreCase: false };
  const HOSTNAME_OPTIONS = { delimiter: ".", prefix: "", ignoreCase: false };
  const PATHNAME_OPTIONS = { delimiter: "/", prefix: "/", ignoreCase: false };

  const segmentRegExp = (options) =>
    options.delimiter ? "[^" + escapeRegExp(options.delimiter) + "]+?" : "[^]+?";

  function parsePattern(input, options, encode) {
    const tokens = tokenize(Array.from(input), false);
    const parts = [];
    const names = new Set();
    let index = 0;
    let pending = "";
    let numeric = 0;

    const take = (type) => (tokens[index].type === type ? tokens[index++] : null);
    const takeModifier = () => take("other-modifier") || take("asterisk");
    const takeRegExpOrWildcard = (name) => take("regexp") || (name ? null : take("asterisk"));
    const takeText = () => {
      let text = "";
      for (let token; (token = take("char") || take("escaped-char"));) text += token.value;
      return text;
    };
    const flush = () => {
      if (pending === "") return;
      parts.push({ type: "fixed", value: encode(pending), modifier: "" });
      pending = "";
    };
    const addPart = (prefix, name, matcher, suffix, modifierToken) => {
      const modifier = modifierToken ? modifierToken.value : "";
      if (!name && !matcher && modifier === "") { pending += prefix; return; }
      flush();
      if (!name && !matcher) {
        if (prefix !== "") parts.push({ type: "fixed", value: encode(prefix), modifier });
        return;
      }
      const segment = segmentRegExp(options);
      let value = !matcher ? segment : matcher.type === "asterisk" ? FULL : matcher.value;
      let type = "regexp";
      if (value === segment) { type = SEGMENT; value = ""; }
      else if (value === FULL) { type = "full-wildcard"; value = ""; }
      const partName = name ? name.value : String(numeric++);
      if (names.has(partName)) fail("duplicate group name " + partName);
      names.add(partName);
      parts.push({ type, value, modifier, name: partName, prefix: encode(prefix), suffix: encode(suffix) });
    };

    while (index < tokens.length) {
      const char = take("char");
      let name = take("name");
      let matcher = takeRegExpOrWildcard(name);
      if (name || matcher) {
        let prefix = char ? char.value : "";
        if (prefix !== "" && prefix !== options.prefix) { pending += prefix; prefix = ""; }
        flush();
        addPart(prefix, name, matcher, "", takeModifier());
        continue;
      }
      const fixed = char || take("escaped-char");
      if (fixed) { pending += fixed.value; continue; }
      if (take("open")) {
        const prefix = takeText();
        name = take("name");
        matcher = takeRegExpOrWildcard(name);
        const suffix = takeText();
        if (!take("close")) fail("missing '}'");
        addPart(prefix, name, matcher, suffix, takeModifier());
        continue;
      }
      flush();
      if (!take("end")) fail("unexpected token");
    }
    return parts;
  }

  function toRegExp(parts, options) {
    let source = "^";
    const names = [];
    for (const part of parts) {
      const mod = part.modifier;
      if (part.type === "fixed") {
        source += mod === "" ? escapeRegExp(part.value) : "(?:" + escapeRegExp(part.value) + ")" + mod;
        continue;
      }
      names.push(part.name);
      const value = part.type === SEGMENT ? segmentRegExp(options)
        : part.type === "full-wildcard" ? FULL : part.value;
      const prefix = escapeRegExp(part.prefix);
      const suffix = escapeRegExp(part.suffix);
      const single = mod === "" || mod === "?";
      if (prefix === "" && suffix === "") {
        source += single ? "(" + value + ")" + mod : "((?:" + value + ")" + mod + ")";
      } else if (single) {
        source += "(?:" + prefix + "(" + value + ")" + suffix + ")" + mod;
      } else {
        source += "(?:" + prefix + "((?:" + value + ")(?:" + suffix + prefix + "(?:" + value + "))*)" + suffix + ")";
        if (mod === "*") source += "?";
      }
    }
    return { source: source + "$", names };
  }

  function toPatternString(parts, options) {
    let out = "";
    for (let i = 0; i < parts.length; i++) {
      const part = parts[i];
      const previous = parts[i - 1];
      const next = parts[i + 1];
      if (part.type === "fixed") {
        out += part.modifier === "" ? escapePattern(part.value)
          : "{" + escapePattern(part.value) + "}" + part.modifier;
        continue;
      }
      const custom = !/^[0-9]/.test(part.name);
      let grouped = part.suffix !== "" || (part.prefix !== "" && part.prefix !== options.prefix);
      if (!grouped && custom && part.type === SEGMENT && part.modifier === "" && next
          && !next.prefix && !next.suffix) {
        grouped = next.type === "fixed"
          ? isNameChar(Array.from(next.value)[0] || " ", false)
          : /^[0-9]/.test(next.name);
      }
      if (!grouped && part.prefix === "" && previous && previous.type === "fixed"
          && options.prefix !== "" && previous.value.endsWith(options.prefix)) {
        grouped = true;
      }
      if (grouped) out += "{";
      out += escapePattern(part.prefix);
      if (custom) out += ":" + part.name;
      if (part.type === "regexp") out += "(" + part.value + ")";
      else if (part.type === SEGMENT && !custom) out += "(" + segmentRegExp(options) + ")";
      else if (part.type === "full-wildcard") {
        const bare = !custom && (!previous || previous.type === "fixed" || previous.modifier !== ""
          || grouped || part.prefix !== "");
        out += bare ? "*" : "(.*)";
      }
      if (part.type === SEGMENT && custom && part.suffix !== "" && isNameChar(Array.from(part.suffix)[0], false)) {
        out += "\\";
      }
      out += escapePattern(part.suffix);
      if (grouped) out += "}";
      out += part.modifier;
    }
    return out;
  }

  function compile(input, encode, options) {
    const parts = parsePattern(input, options, encode);
    const { source, names } = toRegExp(parts, options);
    let regexp;
    try {
      regexp = new RegExp(source, options.ignoreCase ? "vi" : "v");
    } catch (_) {
      fail("invalid regular expression group");
    }
    return {
      pattern: toPatternString(parts, options),
      regexp,
      names,
      hasRegExpGroups: parts.some((part) => part.type === "regexp"),
    };
  }

  // Canonicalization of literal text, one component at a time.
  const dummy = () => new NativeURL("https://dummy.invalid/");
  const viaSetter = (component, value) => {
    const url = dummy();
    url[component] = value;
    return url[component];
  };

  const canonical = {
    protocol(value) {
      if (value === "") return value;
      try {
        return new NativeURL(value + "://dummy.invalid/").protocol.slice(0, -1);
      } catch (_) {
        return fail("invalid protocol");
      }
    },
    username: (value) => (value === "" ? value : viaSetter("username", value)),
    password: (value) => (value === "" ? value : viaSetter("password", value)),
    hostname(value) {
      if (value === "") return value;
      if (/[\0\t\n\r #%/:<>?@[\]\\^|]/.test(value)) fail("invalid hostname");
      const result = viaSetter("hostname", value);
      // The setter leaves the URL unchanged when it rejects a host.
      if (result === "dummy.invalid" && value.toLowerCase() !== "dummy.invalid") fail("invalid hostname");
      return result;
    },
    ipv6(value) {
      if (/[^0-9a-fA-F[\]:]/.test(value)) fail("invalid IPv6 hostname");
      return value.toLowerCase();
    },
    port(value, protocol) {
      if (value === "") return value;
      const digits = value.replace(/[\t\n\r]/g, "");
      if (!/^[0-9]+$/.test(digits) || Number(digits) > 65535) fail("invalid port");
      const port = String(Number(digits));
      return SPECIAL_PORTS[protocol] === port ? "" : port;
    },
    pathname(value) {
      if (value === "") return value;
      const url = dummy();
      // A leading "/-" keeps a relative fragment from gaining a slash.
      const absolute = value[0] === "/";
      url.pathname = absolute ? value : "/-" + value;
      return absolute ? url.pathname : url.pathname.slice(2);
    },
    opaquePathname: (value) => (value === "" ? value : new NativeURL("data:" + value).pathname),
    search: (value) => (value === "" ? value : viaSetter("search", "?" + value).slice(1)),
    hash: (value) => (value === "" ? value : viaSetter("hash", "#" + value).slice(1)),
  };

  const matchesSpecial = (protocol) => Object.keys(SPECIAL_PORTS).some((s) => protocol.regexp.test(s));

  // Splits a constructor string such as "https://*.example.com/:id" into parts.
  function parseConstructorString(input) {
    const chars = Array.from(input);
    const tokens = tokenize(chars, true);
    const result = {};
    let state = "init";
    let start = 0;
    let i = 0;
    let step = 1;
    let group = 0;
    let bracket = 0;
    let special = false;

    const token = (at) => (at < tokens.length ? tokens[at] : tokens[tokens.length - 1]);
    const literal = (at, value) => {
      const t = token(at);
      return t.value === value && (t.type === "char" || t.type === "escaped-char" || t.type === "invalid-char");
    };
    const isSearchPrefix = () => {
      if (literal(i, "?")) return true;
      if (token(i).value !== "?") return false;
      if (i === 0) return true;
      return !["name", "regexp", "close", "asterisk"].includes(token(i - 1).type);
    };
    const isPathStart = () => literal(i, "/");
    const isHashPrefix = () => literal(i, "#");
    const componentString = () => chars.slice(token(start).index, token(i).index).join("");

    const change = (next, skip) => {
      if (state !== "init" && state !== "authority" && state !== "done") result[state] = componentString();
      if (state !== "init" && next !== "done") {
        const beforeHost = ["protocol", "authority", "username", "password"];
        const beforePath = beforeHost.concat("hostname", "port");
        if (beforeHost.includes(state) && ["port", "pathname", "search", "hash"].includes(next)
            && result.hostname === undefined) result.hostname = "";
        if (beforePath.includes(state) && (next === "search" || next === "hash")
            && result.pathname === undefined) result.pathname = special ? "/" : "";
        if (beforePath.concat("pathname").includes(state) && next === "hash"
            && result.search === undefined) result.search = "";
      }
      state = next;
      i += skip;
      start = i;
      step = 0;
    };
    const rewind = () => { i = start; step = 0; };
    const rewindTo = (next) => { rewind(); state = next; };
    const toTail = () => {
      if (isPathStart()) change("pathname", 0);
      else if (isSearchPrefix()) change("search", 1);
      else if (isHashPrefix()) change("hash", 1);
    };

    for (; i < tokens.length; i += step) {
      step = 1;
      const type = tokens[i].type;
      if (type === "end") {
        if (state === "init") {
          rewind();
          if (isHashPrefix()) change("hash", 1);
          else if (isSearchPrefix()) change("search", 1);
          else change("pathname", 0);
          continue;
        }
        if (state === "authority") { rewindTo("hostname"); continue; }
        change("done", 0);
        break;
      }
      if (type === "open") { group++; continue; }
      if (group > 0) {
        if (type === "close") group--;
        else continue;
      }
      switch (state) {
        case "init":
          if (literal(i, ":")) rewindTo("protocol");
          break;
        case "protocol":
          if (literal(i, ":")) {
            special = matchesSpecial(compile(componentString(), canonical.protocol, DEFAULT_OPTIONS));
            if (literal(i + 1, "/") && literal(i + 2, "/")) change("authority", 3);
            else change(special ? "authority" : "pathname", 1);
          }
          break;
        case "authority":
          if (literal(i, "@")) rewindTo("username");
          else if (isPathStart() || isSearchPrefix() || isHashPrefix()) rewindTo("hostname");
          break;
        case "username":
          if (literal(i, ":")) change("password", 1);
          else if (literal(i, "@")) change("hostname", 1);
          break;
        case "password":
          if (literal(i, "@")) change("hostname", 1);
          break;
        case "hostname":
          if (literal(i, "[")) bracket++;
          else if (literal(i, "]")) bracket--;
          else if (literal(i, ":") && bracket === 0) change("port", 1);
          else toTail();
          break;
        case "port":
          toTail();
          break;
        case "pathname":
          if (isSearchPrefix()) change("search", 1);
          else if (isHashPrefix()) change("hash", 1);
          break;
        case "search":
          if (isHashPrefix()) change("hash", 1);
          break;
      }
    }
    if (result.hostname !== undefined && result.port === undefined) result.port = "";
    return result;
  }

  function readInit(value) {
    const init = {};
    for (const key of ["baseURL", ...COMPONENTS]) {
      if (value[key] !== undefined) init[key] = String(value[key]).toWellFormed();
    }
    return init;
  }

  // Applies baseURL inheritance. "pattern" keeps pattern syntax for compiling;
  // "url" canonicalizes values that will be matched.
  function processInit(init, type) {
    const result = {};
    if (type === "url") for (const key of COMPONENTS) result[key] = "";

    let base = null;
    if (init.baseURL !== undefined) {
      try {
        base = new NativeURL(init.baseURL);
      } catch (_) {
        fail("invalid base URL");
      }
      const inherit = (key, blockers, value) => {
        if (blockers.some((b) => init[b] !== undefined)) return;
        result[key] = type === "pattern" ? escapePattern(value) : value;
      };
      const origin = ["protocol", "hostname", "port"];
      inherit("protocol", ["protocol"], base.protocol.slice(0, -1));
      if (type === "url") {
        inherit("username", [...origin, "username"], base.username);
        inherit("password", [...origin, "username", "password"], base.password);
      }
      inherit("hostname", ["protocol", "hostname"], base.hostname);
      inherit("port", origin, base.port);
      inherit("pathname", [...origin, "pathname"], base.pathname);
      inherit("search", [...origin, "pathname", "search"], base.search.slice(1));
      inherit("hash", [...origin, "pathname", "search", "hash"], base.hash.slice(1));
    }

    const url = type === "url";
    if (init.protocol !== undefined) {
      const value = init.protocol.replace(/:$/, "");
      result.protocol = url ? canonical.protocol(value) : value;
    }
    for (const key of ["username", "password", "hostname"]) {
      if (init[key] !== undefined) result[key] = url ? canonical[key](init[key]) : init[key];
    }
    if (init.port !== undefined) {
      result.port = url ? canonical.port(init.port, result.protocol) : init.port;
    }
    if (init.pathname !== undefined) {
      let value = init.pathname;
      const absolute = value[0] === "/"
        || (!url && value.length > 1 && (value[0] === "\\" || value[0] === "{") && value[1] === "/");
      if (base && !absolute && base.pathname[0] === "/") {
        const directory = base.pathname.slice(0, base.pathname.lastIndexOf("/") + 1);
        value = (url ? directory : escapePattern(directory)) + value;
      }
      if (url) {
        const hierarchical = !result.protocol || SPECIAL_PORTS[result.protocol] !== undefined || value[0] === "/";
        value = hierarchical ? canonical.pathname(value) : canonical.opaquePathname(value);
      }
      result.pathname = value;
    }
    if (init.search !== undefined) {
      const value = init.search.replace(/^\?/, "");
      result.search = url ? canonical.search(value) : value;
    }
    if (init.hash !== undefined) {
      const value = init.hash.replace(/^#/, "");
      result.hash = url ? canonical.hash(value) : value;
    }
    return result;
  }

  const slots = new WeakMap();
  const slot = (pattern) => slots.get(pattern) || fail("illegal invocation");

  function match(pattern, input, baseURL) {
    const { components } = slot(pattern);
    const inputs = [input];
    let values;
    if (typeof input === "object" && input !== null) {
      if (baseURL !== undefined) fail("baseURL cannot accompany an object input");
      const init = readInit(input);
      try {
        values = processInit(init, "url");
      } catch (_) {
        return null;
      }
    } else {
      input = inputs[0] = String(input).toWellFormed();
      let url;
      try {
        if (baseURL !== undefined) {
          baseURL = String(baseURL);
          inputs.push(baseURL);
          url = new NativeURL(input, new NativeURL(baseURL));
        } else {
          url = new NativeURL(input);
        }
      } catch (_) {
        return null;
      }
      values = {
        protocol: url.protocol.slice(0, -1),
        username: url.username,
        password: url.password,
        hostname: url.hostname,
        port: url.port,
        pathname: url.pathname,
        search: url.search.slice(1),
        hash: url.hash.slice(1),
      };
    }

    const result = { inputs };
    for (const key of COMPONENTS) {
      const component = components[key];
      const found = component.regexp.exec(values[key]);
      if (!found) return null;
      const groups = {};
      component.names.forEach((name, i) => { groups[name] = found[i + 1]; });
      result[key] = { input: values[key], groups };
    }
    return result;
  }

  class URLPattern {
    constructor(input = {}, baseOrOptions, options) {
      let init;
      if (typeof input === "object" && input !== null) {
        if (typeof baseOrOptions === "string") fail("baseURL cannot accompany an object input");
        options = baseOrOptions;
        init = readInit(input);
      } else {
        input = String(input).toWellFormed();
        let baseURL;
        if (typeof baseOrOptions === "object" && baseOrOptions !== null) options = baseOrOptions;
        else if (baseOrOptions !== undefined) baseURL = String(baseOrOptions);
        init = parseConstructorString(input);
        if (baseURL === undefined && init.protocol === undefined) fail("a relative pattern needs a base URL");
        if (baseURL !== undefined) init.baseURL = baseURL;
      }
      const ignoreCase = !!(options && options.ignoreCase);

      const processed = processInit(init, "pattern");
      for (const key of COMPONENTS) if (processed[key] === undefined) processed[key] = "*";
      if (SPECIAL_PORTS[processed.protocol] !== undefined && processed.port === SPECIAL_PORTS[processed.protocol]) {
        processed.port = "";
      }

      const components = {};
      components.protocol = compile(processed.protocol, canonical.protocol, DEFAULT_OPTIONS);
      components.username = compile(processed.username, canonical.username, DEFAULT_OPTIONS);
      components.password = compile(processed.password, canonical.password, DEFAULT_OPTIONS);
      const ipv6 = /^(\[|\{\[|\\\[)/.test(processed.hostname);
      components.hostname = compile(processed.hostname, ipv6 ? canonical.ipv6 : canonical.hostname, HOSTNAME_OPTIONS);
      components.port = compile(processed.port, (value) => canonical.port(value), DEFAULT_OPTIONS);
      components.pathname = matchesSpecial(components.protocol)
        ? compile(processed.pathname, canonical.pathname, { ...PATHNAME_OPTIONS, ignoreCase })
        : compile(processed.pathname, canonical.opaquePathname, { ...DEFAULT_OPTIONS, ignoreCase });
      components.search = compile(processed.search, canonical.search, { ...DEFAULT_OPTIONS, ignoreCase });
      components.hash = compile(processed.hash, canonical.hash, { ...DEFAULT_OPTIONS, ignoreCase });

      slots.set(this, {
        components,
        hasRegExpGroups: COMPONENTS.some((key) => components[key].hasRegExpGroups),
      });
    }

    test(input = {}, baseURL) {
      return match(this, input, baseURL) !== null;
    }

    exec(input = {}, baseURL) {
      return match(this, input, baseURL);
    }

    get hasRegExpGroups() {
      return slot(this).hasRegExpGroups;
    }
  }

  const prototype = URLPattern.prototype;
  for (const key of COMPONENTS) {
    Object.defineProperty(prototype, key, {
      get() { return slot(this).components[key].pattern; },
      enumerable: true,
      configurable: true,
    });
  }
  for (const key of ["test", "exec", "hasRegExpGroups"]) {
    Object.defineProperty(prototype, key, { enumerable: true });
  }
  Object.defineProperty(prototype, Symbol.toStringTag, { value: "URLPattern", configurable: true });
  Object.defineProperty(globalThis, "URLPattern", { value: URLPattern, writable: true, configurable: true });
})();
