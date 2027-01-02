const attempt = (url) => {
  try { importScripts(url); return "ok"; } catch (error) { return error.name; }
};
const results = [
  attempt("import_ok.js"),
  attempt("missing.js"),
  attempt("import_ok.js"),
  attempt("import_throws.js"),
  attempt("import_syntax.js"),
  attempt("missing.js"),
  attempt("data:text/plain,1"),
  attempt("import_ok.js"),
];
postMessage({ results, loaded: self.loaded, before: self.before });
