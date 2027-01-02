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

self.addEventListener("message", async (event) => {
  if (event.data !== "broadcast") return;
  const clients = await self.clients.matchAll();
  event.source.postMessage({ from: "source", url: event.source.url, type: event.source.type });
  for (const client of clients) client.postMessage({ from: "matchAll", count: clients.length, url: client.url });
});
