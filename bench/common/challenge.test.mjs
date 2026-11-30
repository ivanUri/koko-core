import test from "node:test";
import assert from "node:assert/strict";
import {classifyChallenge,summarizeChallenges} from "./challenge.mjs";
test("widget presence does not imply blocking",()=>assert.equal(classifyChallenge({html:'<div class="g-recaptcha"></div>'}).status,"captcha_present"));
test("HTTP denial alone is not CAPTCHA",()=>assert.equal(classifyChallenge({httpStatus:403}).detected,false));
test("multiple providers",()=>assert.equal(classifyChallenge({html:'<iframe src="https://hcaptcha.com/a"></iframe><div class="cf-turnstile"></div>'}).providers.length,2));
test("provider evidence does not claim a subtype",()=>{
  const result=classifyChallenge({html:'<div class="cf-turnstile"></div><script src="https://www.google.com/recaptcha/api.js"></script>'});
  assert.deepEqual(result.providers.map(({provider,type})=>({provider,type})),[
    {provider:"recaptcha",type:"unspecified"},
    {provider:"cloudflare",type:"unspecified"},
  ]);
});
test("challenge prompt remains unconfirmed",()=>assert.equal(classifyChallenge({title:"Verify you are human"}).blockingConfirmed,false));
test("script bodies are not treated as resource evidence",()=>assert.equal(classifyChallenge({html:'<script>const copy="https://hcaptcha.com/widget";</script>'}).detected,false));
test("unobserved failures are counted",()=>assert.equal(summarizeChallenges([{success:false}]).statuses.unobserved,1));

test("Google unusual traffic is reported without claiming verification",()=>{const r=classifyChallenge({visibleText:"Our systems have detected unusual traffic from your computer network."});assert.equal(r.status,"suspected_challenge");assert.equal(r.blockingConfirmed,false);});
test("Google sorry URL is passive evidence",()=>{assert.equal(classifyChallenge({finalUrl:"https://www.google.com/sorry/index"}).detected,true);assert.equal(classifyChallenge({finalUrl:"https://google.com.example.org/sorry/index"}).detected,false);});
