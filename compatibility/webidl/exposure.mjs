// Exposure is declaration metadata, not proof that a realm implements an API.
export function exposureOf(attrs = [], fallback = null) {
  const exposed = attrs.find(a => a.name === "Exposed");
  const contexts = exposed ? (exposed.values ?? [exposed.value]).filter(Boolean) : fallback?.contexts ?? null;
  return {
    contexts: contexts === null ? null : [...new Set(contexts)].sort(),
    secureContext: attrs.some(a => a.name === "SecureContext") || !!fallback?.secureContext,
  };
}
export function exposedIn(exposure, context) {
  if (!exposure?.contexts) return null;
  if (context === "all" || exposure.contexts.includes("*") || exposure.contexts.includes(context)) return true;
  return exposure.contexts.includes("Worker") && ["DedicatedWorker", "SharedWorker", "ServiceWorker"].includes(context);
}
