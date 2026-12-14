const CACHE = 'aimexagro-v6';
const ARQ = ['./','index.html','manifest.json','icon-192.png','icon-512.png',
  ...['app','auth','firestore'].map(m => `https://www.gstatic.com/firebasejs/10.12.2/firebase-${m}-compat.js`),
  'https://cdnjs.cloudflare.com/ajax/libs/jspdf/2.5.1/jspdf.umd.min.js',
  'https://cdnjs.cloudflare.com/ajax/libs/jspdf-autotable/3.8.2/jspdf.plugin.autotable.min.js',
  'https://cdnjs.cloudflare.com/ajax/libs/xlsx/0.18.5/xlsx.full.min.js'];
self.addEventListener('install', e => e.waitUntil(caches.open(CACHE).then(c => Promise.allSettled(ARQ.map(a => c.add(a)))).then(() => self.skipWaiting())));
self.addEventListener('activate', e => e.waitUntil(caches.keys().then(k => Promise.all(k.filter(x => x !== CACHE).map(x => caches.delete(x)))).then(() => self.clients.claim())));
self.addEventListener('fetch', e => {
  const u = new URL(e.request.url);
  const nosso = u.origin === location.origin, lib = ARQ.includes(e.request.url);
  if (e.request.method !== 'GET' || (!nosso && !lib)) return;
  const guarda = r => { if (r.ok) { const c = r.clone(); caches.open(CACHE).then(x => x.put(e.request, c)); } return r; };
  // app: rede primeiro (atualiza sozinho); bibliotecas: cache primeiro
  e.respondWith(nosso ? fetch(e.request).then(guarda).catch(() => caches.match(e.request, {ignoreSearch:true}))
                      : caches.match(e.request).then(c => c || fetch(e.request).then(guarda)));
});
