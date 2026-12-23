const SHELL_CACHE = 'apna-batwa-shell-v1';
const ASSET_CACHE = 'apna-batwa-assets-v1';

const SHELL_PRECACHE = [
  './',
  'index.html',
  'manifest.json',
  'version.json',
  'favicon.png',
  'icons/Icon-192.png',
  'icons/Icon-512.png',
];

const ASSET_PRECACHE = [
  'sql-wasm.js',
  'sql-wasm.wasm',
];

self.addEventListener('install', (event) => {
  self.skipWaiting();
  event.waitUntil(
    Promise.all([
      caches.open(SHELL_CACHE).then(async (cache) => {
        for (const url of SHELL_PRECACHE) {
          try {
            await cache.add(new Request(url, { cache: 'reload' }));
          } catch (_) {}
        }
      }),
      caches.open(ASSET_CACHE).then(async (cache) => {
        for (const url of ASSET_PRECACHE) {
          try {
            await cache.add(new Request(url, { cache: 'reload' }));
          } catch (_) {}
        }
      }),
    ])
  );
});

self.addEventListener('activate', (event) => {
  event.waitUntil(
    (async () => {
      const keys = await caches.keys();
      await Promise.all(
        keys.map((key) => {
          if (key !== SHELL_CACHE && key !== ASSET_CACHE) {
            return caches.delete(key);
          }
          return Promise.resolve();
        })
      );
      await self.clients.claim();
    })()
  );
});

self.addEventListener('message', (event) => {
  const data = event.data;
  if (!data || typeof data !== 'object') return;

  if (data.type === 'SKIP_WAITING') {
    self.skipWaiting();
  } else if (data.type === 'CLEAR_APP_SHELL_CACHE') {
    event.waitUntil(caches.delete(SHELL_CACHE));
  }
});

function isAppShellRequest(request, url) {
  if (request.mode === 'navigate') return true;
  const path = url.pathname;
  return (
    path.endsWith('/') ||
    path.endsWith('/index.html') ||
    path.endsWith('/flutter_bootstrap.js') ||
    path.endsWith('/main.dart.js') ||
    path.endsWith('/version.json') ||
    path.endsWith('/manifest.json') ||
    path.endsWith('/flutter.js')
  );
}

async function networkFirstWithTimeout(request, cacheName, timeoutMs) {
  const cache = await caches.open(cacheName);
  const controller = new AbortController();
  const timer = setTimeout(() => controller.abort(), timeoutMs);

  try {
    const response = await fetch(request, { signal: controller.signal });
    clearTimeout(timer);
    if (response && response.ok) {
      cache.put(request, response.clone());
      return response;
    }
    const cached = await cache.match(request, { ignoreSearch: true });
    return cached || response;
  } catch (_) {
    clearTimeout(timer);
    const cached = await cache.match(request, { ignoreSearch: true });
    if (cached) return cached;
    if (request.mode === 'navigate') {
      const fallback = await cache.match('index.html', { ignoreSearch: true });
      if (fallback) return fallback;
    }
    return Response.error();
  }
}

async function cacheFirstWithRevalidate(request, cacheName) {
  const cache = await caches.open(cacheName);
  const cached = await cache.match(request);

  const networkPromise = fetch(request)
    .then((response) => {
      if (response && response.ok) {
        cache.put(request, response.clone());
      }
      return response;
    })
    .catch(() => null);

  if (cached) {
    return cached;
  }
  const networkResponse = await networkPromise;
  return networkResponse || Response.error();
}

self.addEventListener('fetch', (event) => {
  const request = event.request;
  if (request.method !== 'GET') return;

  const url = new URL(request.url);
  if (url.origin !== self.location.origin) return;

  // Never intercept cache-busted update check requests.
  if (url.searchParams.has('_sw_bypass')) {
    return;
  }

  if (isAppShellRequest(request, url)) {
    event.respondWith(networkFirstWithTimeout(request, SHELL_CACHE, 4500));
    return;
  }

  event.respondWith(cacheFirstWithRevalidate(request, ASSET_CACHE));
});
