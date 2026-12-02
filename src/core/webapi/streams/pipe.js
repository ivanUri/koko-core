// Compiled as a function body in the stream's realm.
return (async () => {
  let abortHandler, aborted;
  const abortPromise = signal == null ? null : new Promise((_, reject) => {
    abortHandler = () => { aborted = true; reject(signal.reason); };
    if (signal.aborted) abortHandler();
    else signal.addEventListener("abort", abortHandler, {once: true});
  });
  const race = p => abortPromise ? Promise.race([abortPromise, p]) : p;
  let phase = "read";
  try {
    if (aborted) throw signal.reason;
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
    if (abortHandler && signal) signal.removeEventListener("abort", abortHandler);
    reader.releaseLock();
    writer.releaseLock();
  }
})();
