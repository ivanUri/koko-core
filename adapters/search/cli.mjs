import {searchWeb} from "./google-api.mjs";
try {
 const results=await searchWeb(process.argv.slice(2).join(" "),{apiKey:process.env.GOOGLE_SEARCH_API_KEY,engineId:process.env.GOOGLE_SEARCH_ENGINE_ID});
 process.stdout.write(JSON.stringify(results,null,2)+"\n");
} catch(e){console.error(e.message);process.exitCode=1;}
