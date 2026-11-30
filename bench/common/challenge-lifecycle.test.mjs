import test from "node:test";
import assert from "node:assert/strict";
import {ChallengeLifecycle} from "./challenge-lifecycle.mjs";
test("challenge waits for explicit host completion",()=>{const l=new ChallengeLifecycle();const e=l.begin(0,100);assert.equal(l.observe(e,{status:"challenge_likely"},1),"awaiting_manual");assert.equal(l.observe(e,{status:"not_detected"},2),"awaiting_manual");assert.equal(l.complete(e,3),"completed");});
test("timeout and stale epochs cannot complete new navigation",()=>{const l=new ChallengeLifecycle();const old=l.begin(0,10);const e=l.begin(1,10);assert.equal(l.complete(old,2),"navigating");assert.equal(l.complete(e,11),"timed_out");});
test("widget presence is not a blocked navigation",()=>{const l=new ChallengeLifecycle();const e=l.begin(0,10);assert.equal(l.observe(e,{status:"captcha_present"},1),"navigating");assert.equal(l.cancel(e),"cancelled");assert.equal(l.complete(e,2),"cancelled");});
