// Both branches share one source reader. Only one read may be in flight.
let controllers = [], canceled = [false, false], reasons = [], reading = null, ended = false;
let settleCancel, rejectCancel;
const cancellation = new Promise((resolve, reject) => { settleCancel = resolve; rejectCancel = reject; });
function pull() {
  if (ended) return;
  if (reading) return reading;
  reading = reader.read().then(({done, value}) => {
    reading = null;
    if (ended) return;
    if (done) {
      ended = true;
      for (let i = 0; i < 2; i++) if (!canceled[i]) controllers[i].close();
      reader.releaseLock();
      settleCancel();
    } else {
      for (let i = 0; i < 2; i++) if (!canceled[i]) controllers[i].enqueue(value);
    }
  }, error => {
    reading = null;
    if (ended) return;
    ended = true;
    for (let i = 0; i < 2; i++) if (!canceled[i]) controllers[i].error(error);
    reader.releaseLock();
    settleCancel();
  });
  return reading;
}
function cancel(i, reason) {
  canceled[i] = true;
  reasons[i] = reason;
  if (canceled[0] && canceled[1] && !ended) {
    ended = true;
    reader.cancel(reasons).then(
      () => { reader.releaseLock(); settleCancel(); },
      error => { reader.releaseLock(); rejectCancel(error); }
    );
  }
  return cancellation;
}
return [0, 1].map(i => new ReadableStream({
  start(controller) { controllers[i] = controller; },
  pull,
  cancel(reason) { return cancel(i, reason); }
}));
