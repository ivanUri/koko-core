import { readJson } from "../lib/io.mjs";

export function evaluateGate(baseline, current) {
  const regressions=[];
  function check(kind,before,after,protectedStatus) {
    const currentById=new Map();
    for(const item of after) {
      if(!item.id||currentById.has(item.id)) throw new Error("Duplicate or missing "+kind+" id: "+item.id);
      currentById.set(item.id,item);
    }
    for(const previous of before) {
      if(previous.status!==protectedStatus) continue;
      const next=currentById.get(previous.id);
      if(!next||next.status!==protectedStatus) regressions.push({kind,id:previous.id,from:previous.status,to:next?.status??"NOT_REPORTED"});
    }
  }
  for(const key of ["inventorySchema","context","idlContentHash","profile","profileHash"]) {
    if(baseline.metadata?.[key]!==undefined&&baseline.metadata[key]!==current.metadata?.[key]) regressions.push({kind:"baseline-scope",id:key,from:baseline.metadata[key],to:current.metadata?.[key]??null});
  }
  check("api",baseline.apis??[],current.apis??[],"IMPLEMENTED_VERIFIED");
  check("test",baseline.tests??[],current.tests??[],"PASS");
  return {pass:regressions.length===0,regressions};
}

if (import.meta.url === `file://${process.argv[1]}`) {
  const result = evaluateGate(await readJson(process.argv[2]), await readJson(process.argv[3]));
  process.stdout.write(`${JSON.stringify(result, null, 2)}\n`);
  if (!result.pass) process.exitCode = 1;
}
