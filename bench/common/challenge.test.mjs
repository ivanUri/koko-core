import test from "node:test";
import assert from "node:assert/strict";
import {classifyChallenge,summarizeChallenges} from "./challenge.mjs";
test("widget presence does not imply blocking",()=>assert.equal(classifyChallenge({html:'<div class="g-recaptcha"></div>'}).status,"captcha_present"));
test("HTTP denial alone is not CAPTCHA",()=>assert.equal(classifyChallenge({httpStatus:403}).detected,false));
test("multiple providers",()=>assert.equal(classifyChallenge({html:'<iframe src="https://hcaptcha.com/a"></iframe><div class="cf-turnstile"></div>'}).providers.length,2));
test("challenge prompt remains unconfirmed",()=>assert.equal(classifyChallenge({title:"Verify you are human"}).blockingConfirmed,false));
test("unobserved failures are counted",()=>assert.equal(summarizeChallenges([{success:false}]).statuses.unobserved,1));
