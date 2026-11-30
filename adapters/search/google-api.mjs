// Explicit, authorized search API only. No HTML scraping or challenge retries.
export async function searchWeb(query, {apiKey, engineId, signal, fetchImpl=fetch}={}) {
  if(typeof query!=="string" || !query.trim()) throw new Error("Search query required");
  if(!apiKey || !engineId) throw new Error("Google Custom Search API credentials required");
  const url=new URL("https://www.googleapis.com/customsearch/v1");
  url.searchParams.set("key",apiKey);
  url.searchParams.set("cx",engineId);
  url.searchParams.set("q",query);
  let response;
  try { response=await fetchImpl(url,{signal:signal??AbortSignal.timeout(15000),redirect:"error"}); }
  catch { throw new Error("Search API request failed"); }
  if(!response.ok) throw new Error("Search API HTTP "+response.status);
  const data=await response.json();
  return (Array.isArray(data.items)?data.items:[]).flatMap(item=>{
    try {const u=new URL(item.link);if(!["http:","https:"].includes(u.protocol)||u.username||u.password)return [];return [{url:u.href,title:String(item.title??""),snippet:String(item.snippet??"")}];}catch{return [];}
  });
}
