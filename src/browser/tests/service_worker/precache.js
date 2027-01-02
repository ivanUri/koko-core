self.oninstall = (event) => event.waitUntil(
  caches.open("precache").then((cache) => cache.addAll(["blank.html", "sw.js"])),
);
