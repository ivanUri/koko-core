import { test } from 'node:test';
import { createRequire } from 'node:module';
const require = createRequire(import.meta.url);
const { selfTest } = require('../suites/layout-correctness.cjs');

test('layout correctness fixtures, wait sweep and timing parser', () => {
  selfTest();
});
