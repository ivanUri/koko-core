// Compiled as a function body in the stream's realm.
return (async () => {
  let abortHandler, aborted, abortPromise;
  const race = p => abortPromise ? Promise.race([abortPromise, p]) : p;
  let phase = "read";
  try {
    if (signal != null) {
      if (signal.aborted) { aborted = true; throw signal.reason; }
      abortPromise = new Promise((_, reject) => {
        abortHandler = () => { aborted = true; reject(signal.reason); };
        signal.addEventListener("abort", abortHandler, {once: true});
      });
    }
    while (true) {
      phase = "read";
      const result = await race(reader.read());
      phase = "write";
      if (result.done) {
        if (!preventClose) await race(writer.close());
        break;
      }
      await race(writer.write(result.value));
    }
  } catch (error) {
    const cleanup = [];
    if ((aborted || phase === "read") && !preventAbort) cleanup.push(writer.abort(error));
    if ((aborted || phase === "write") && !preventCancel) cleanup.push(reader.cancel(error));
    await Promise.allSettled(cleanup);
    throw error;
  } finally {
    try { if (abortHandler && signal) signal.removeEventListener("abort", abortHandler); }
    finally {
      try { reader.releaseLock(); } finally { writer.releaseLock(); }
    }
  }
})();
