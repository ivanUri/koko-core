// Passive reporting only. No challenge interaction or additional requests.
export function classifyChallenge({html="", title="", visibleText="", httpStatus=null, finalUrl=null}={}) {
  const providers = [
    ["recaptcha", /(?:google\.com|recaptcha\.net)\/recaptcha|g-recaptcha/i],
    ["cloudflare", /challenges\.cloudflare\.com|cf-turnstile|\/cdn-cgi\/challenge-platform/i],
    ["hcaptcha", /hcaptcha\.com|h-captcha/i],
    ["arkose", /arkoselabs\.com|funcaptcha\.com/i],
    ["geetest", /geetest\.com|geetest_captcha/i],
    ["datadome", /captcha-delivery\.com/i],
    ["aws_waf", /awswaf\.com/i],
    ["human", /perimeterx\.net|px-captcha/i],
    ["tencent", /captcha\.qq\.com|turing\.captcha\.qcloud\.com/i],
  ];
  const markup = String(html).replace(/<!--[\s\S]*?-->/g,"").replace(/(<script\b[^>]*>)[\s\S]*?<\/script\s*>/gi,"$1</script>");
  const tags = markup.match(/<(?:iframe|script|div|input)\b[^>]*>/gi) ?? [];
  const matches = [];
  for (const [provider, pattern] of providers) {
    const evidence = [];
    if(tags.some(t=>/^<iframe\b/i.test(t)&&pattern.test(t))) evidence.push("iframe_markup");
    if(tags.some(t=>/^<script\b/i.test(t)&&pattern.test(t))) evidence.push("script_markup");
    if(tags.some(t=>/^<(?:div|input)\b/i.test(t)&&pattern.test(t))) evidence.push("widget_markup");
    // Provider presence is passive evidence only. Do not infer a CAPTCHA
    // subtype from a URL, class name, or serialized widget markup.
    if(evidence.length) matches.push({provider,type:"unspecified",evidence});
  }
  const prompt = /verify (?:that )?you are human|complete (?:the )?(?:captcha|security check)|checking your browser|just a moment|security verification/i;
  const denied = /access denied|request blocked|forbidden/i;
  let googleSorry = false;
  try { const u = new URL(finalUrl); googleSorry = u.protocol === 'https:' && (u.hostname === 'google.com' || u.hostname.endsWith('.google.com')) && /^\/sorry(?:\/|$)/.test(u.pathname); } catch {}
  const unusualTraffic = /our systems have detected unusual traffic from your computer network/i.test(visibleText);
  const titlePrompt = prompt.test(title);
  const textPrompt = prompt.test(visibleText);
  const deniedTitle = denied.test(title);
  const statusDenied = httpStatus===403 || httpStatus===429;
  let status = "not_detected";
  if (titlePrompt || textPrompt) status="suspected_challenge";
  else if(matches.length) status="captcha_present";
  else if(statusDenied || deniedTitle) status="access_denied";
  if (googleSorry || unusualTraffic) status = 'suspected_challenge';
  if ((titlePrompt || textPrompt || googleSorry || unusualTraffic) && matches.length && (titlePrompt || statusDenied || googleSorry || unusualTraffic)) status="challenge_likely";
  return {status, detected:matches.length>0 || titlePrompt || textPrompt || googleSorry || unusualTraffic, providers:matches, confidence:status==="challenge_likely"?"medium":matches.length?"medium":status==="suspected_challenge"?"low":null, evidence:[...(googleSorry?['google_sorry_url']:[]),...(unusualTraffic?['unusual_traffic_text']:[]),...(titlePrompt?["challenge_title"]:[]),...(textPrompt?["challenge_text"]:[]),...(statusDenied?["http_denial"]:[])], coverage:"serialized_markup_and_page_text", blockingConfirmed:false};
}
export function summarizeChallenges(results) {
  const statuses={}, providers={};
  for(const r of results){
    const status=r.challenge?.status??"unobserved";
    statuses[status]=(statuses[status]??0)+1;
    for(const p of r.challenge?.providers??[]) providers[p.provider]=(providers[p.provider]??0)+1;
  }
  return {statuses,providers};
}
