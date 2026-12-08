// Translate actual WPT completion callback payloads, not process exit codes.
const harnessStatus = ["PASS","HARNESS_ERROR","TIMEOUT","HARNESS_ERROR"];
const subtestStatus = ["PASS","FAIL","TIMEOUT","HARNESS_ERROR","UNSUPPORTED"];
export function verdict(id, raw) {
  if (!raw || !Number.isInteger(raw.status) || !harnessStatus[raw.status] ||
      !Array.isArray(raw.tests) || raw.tests.length === 0) return {id,status:"HARNESS_ERROR",subtests:[]};
  const subtests=[];
  for (const t of raw.tests) {
    if (typeof t?.name !== "string" || !Number.isInteger(t.status) || !subtestStatus[t.status])
      return {id,status:"HARNESS_ERROR",subtests:[]};
    subtests.push({name:t.name,status:subtestStatus[t.status],message:t.message??null});
  }
  let status=harnessStatus[raw.status];
  if (status==="PASS") {
    for(const candidate of ["HARNESS_ERROR","TIMEOUT","FAIL","UNSUPPORTED"]) {
      if(subtests.some(t=>t.status===candidate)){status=candidate;break;}
    }
  }
  return {id,status,subtests};
}

// testharness.js exposes the function before constructing its Tests object.
// Register on the following microtask (and on first read if needed).
export function completionHook(key) {
  return "(" + function(key) {
    if (window !== window.top) return;
    let callback, registered=false;
    function register() {
      if (registered || typeof callback !== "function") return;
      try {
        callback((tests,status)=>{
          Object.defineProperty(window,key,{value:{
            status:status.status,
            tests:tests.map(t=>({name:t.name,status:t.status,message:t.message??null}))
          },configurable:true});
        });
        registered=true;
      } catch (_) {
        // During testharness initialization the tests object may not exist.
        // Retry at the microtask checkpoint, never synthesize a verdict.
      }
    }
    Object.defineProperty(window,"add_completion_callback",{
      configurable:true,enumerable:true,
      get(){register();return callback;},
      set(value){callback=value;queueMicrotask(register);}
    });
  }.toString() + ")(" + JSON.stringify(key) + ");";
}
