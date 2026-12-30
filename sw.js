// bump VERSION on every release
const VERSION = 'truearc-v11';
const CORE = ['./', './index.html', './manifest.json'];
const OPTIONAL = ['./vendor/three.min.js', './vendor/OrbitControls.js', './og.png'];
const FONT_HOSTS = ['fonts.googleapis.com', 'fonts.gstatic.com'];

self.addEventListener('install', (e) => {
  e.waitUntil(
    caches.open(VERSION).then(async (c) => {
      await c.addAll(CORE);
      await Promise.all(OPTIONAL.map(u =>
        fetch(u).then(r => { if (r.ok) return c.put(u, r); }).catch(() => {})
      ));
    }).then(() => self.skipWaiting())
  );
});

self.addEventListener('activate', (e) => {
  e.waitUntil(
    caches.keys()
      .then(keys => Promise.all(keys.filter(k => k !== VERSION).map(k => caches.delete(k))))
      .then(() => self.clients.claim())
  );
});

self.addEventListener('fetch', (e) => {
  const { request } = e;
  if (request.method !== 'GET') return;
  const url = new URL(request.url);

  if (FONT_HOSTS.includes(url.hostname)) {
    e.respondWith(caches.match(request).then(cached => cached || fetch(request).then(resp => {
      if (resp.ok || resp.type === 'opaque') {
        const copy = resp.clone();
        caches.open(VERSION).then(c => c.put(request, copy));
      }
      return resp;
    }).catch(() => cached)));
    return;
  }

  if (url.origin !== location.origin) return;

  if (request.mode === 'navigate') {
    e.respondWith(fetch(request).then(resp => {
      if (resp.ok) {
        const copy = resp.clone();
        caches.open(VERSION).then(c => c.put('./index.html', copy));
      }
      return resp;
    }).catch(() => caches.match('./index.html').then(r => r || caches.match('./'))));
    return;
  }

  e.respondWith(caches.match(request).then(cached => cached || fetch(request).then(resp => {
    if (resp.ok) {
      const copy = resp.clone();
      caches.open(VERSION).then(c => c.put(request, copy));
    }
    return resp;
  }).catch(() => cached)));
});