if (iterable == null) throw new TypeError("Expected an iterable");
const asyncMethod = iterable[Symbol.asyncIterator];
const sync = asyncMethod == null;
const method = sync ? iterable[Symbol.iterator] : asyncMethod;
if (typeof method !== "function") throw new TypeError("Expected an iterable");
const iterator = method.call(iterable);
if (iterator == null || (typeof iterator !== "object" && typeof iterator !== "function")) throw new TypeError("Invalid iterator");
const next = iterator.next;
if (typeof next !== "function") throw new TypeError("Invalid iterator next");
let finished = false;
return new ReadableStream({
  async pull(controller) {
    const result = await next.call(iterator);
    if (result == null || (typeof result !== "object" && typeof result !== "function")) throw new TypeError("Invalid iterator result");
    if (finished) return;
    if (result.done) { finished = true; controller.close(); }
    else { const value = sync ? await result.value : result.value; if (!finished) controller.enqueue(value); }
  },
  async cancel(reason) {
    finished = true;
    const close = iterator.return;
    if (close != null) await close.call(iterator, reason);
  }
}, {highWaterMark: 0});
