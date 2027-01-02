const seen = [];

self.addEventListener("install", (event) => {
  seen.push("install:" + (event instanceof ExtendableEvent));
  self.skipWaiting();
  event.waitUntil(new Promise((resolve) => setTimeout(() => {
    seen.push("install-done");
    resolve();
  }, 20)));
});

self.onactivate = (event) => {
  seen.push("activate");
  event.waitUntil(self.clients.claim().then(() => seen.push("claimed")));
};

self.onmessage = (event) => {
  event.ports[0].postMessage({
    echo: event.data,
    seen,
    scope: self.registration.scope,
    global: self.constructor.name,
    isServiceWorker: self instanceof ServiceWorkerGlobalScope,
    hasWindow: typeof window !== "undefined",
  });
};
