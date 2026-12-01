#!/usr/bin/env node

import { writeFileSync } from "node:fs";
const url = process.argv.at(-1);
if (url.endsWith("/slow")) setTimeout(() => {}, 10_000);
else if (url.endsWith("/fail")) process.exitCode = 7;
else {
  const output = process.argv[process.argv.indexOf("--dump-html-file") + 1];
  if (!output || !process.argv.includes("--dump-html-file")) throw new Error("Missing fixture output");
  writeFileSync(output, "<!doctype html><p>fixture output</p>");
  process.exitCode = 0;
}
