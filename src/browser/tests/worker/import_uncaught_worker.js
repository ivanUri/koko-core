let reported = 0;
self.onerror = () => { reported++; return true; };
importScripts("import_throws.js");
postMessage("continued");
