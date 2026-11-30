// Passive host-side lifecycle. No page interaction, credentials or challenge tokens.
export class ChallengeLifecycle {
  #epoch=0;
  #state="idle";
  #deadline=0;
  begin(now, timeoutMs) {
    if(!Number.isFinite(now)||!Number.isFinite(timeoutMs)||timeoutMs<=0||!Number.isFinite(now+timeoutMs)) throw new RangeError("invalid deadline");
    this.#epoch++;
    this.#state="navigating";
    this.#deadline=now+timeoutMs;
    return this.#epoch;
  }
  observe(epoch, report, now) {
    if(epoch!==this.#epoch || !["navigating","awaiting_manual"].includes(this.#state)) return this.#state;
    if(!Number.isFinite(now)) throw new RangeError("invalid clock");
    if(now>=this.#deadline) this.#state="timed_out";
    else if(["challenge_likely","suspected_challenge","access_denied"].includes(report?.status)) this.#state="awaiting_manual";
    return this.#state;
  }
  complete(epoch, now) {
    this.observe(epoch,null,now);
    // Only the host may explicitly confirm its own successful navigation.
    if(epoch===this.#epoch && ["navigating","awaiting_manual"].includes(this.#state)) this.#state="completed";
    return this.#state;
  }
  cancel(epoch) {
    if(epoch===this.#epoch && ["navigating","awaiting_manual"].includes(this.#state)) this.#state="cancelled";
    return this.#state;
  }
  get state(){return this.#state;}
}
