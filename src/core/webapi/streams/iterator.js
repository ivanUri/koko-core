// Serializes concurrent next/return calls and releases the native reader
// on completion, rejection or early iterator return.
let finished = false;
let tail = Promise.resolve();
const queue = fn => {
  const task = tail.then(fn);
  tail = task.then(() => undefined, () => undefined);
  return task;
};
return {
  [Symbol.asyncIterator]() { return this; },
  next() {
    return queue(async () => {
      if (finished) return {done: true, value: undefined};
      try {
        const result = await reader.read();
        if (result.done) { finished = true; reader.releaseLock(); }
        return result;
      } catch (error) {
        finished = true;
        reader.releaseLock();
        throw error;
      }
    });
  },
  return(value) {
    return queue(async () => {
      if (!finished) {
        finished = true;
        try { if (!preventCancel) await reader.cancel(value); }
        finally { reader.releaseLock(); }
      }
      return {done: true, value};
    });
  }
};
