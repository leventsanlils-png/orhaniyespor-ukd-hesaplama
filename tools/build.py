#!/usr/bin/env python3
"""src/index.html dosyasından tüm sürümleri üretir:
web (tek dosya), iPhone web uygulaması, Android ve iOS uygulama içeriği."""
import base64, os
ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
SRC = os.path.join(ROOT, 'src')
page = open(os.path.join(SRC, 'index.html'), encoding='utf-8').read()
for fn, mime in [('logo.png', 'image/png'), ('poster.jpg', 'image/jpeg'), ('pieces-r.jpg', 'image/jpeg')]:
    data = base64.b64encode(open(os.path.join(SRC, fn), 'rb').read()).decode()
    page = page.replace('"%s"' % fn, '"data:%s;base64,%s"' % (mime, data))
MARK = '<script>\nwindow.onerror'
assert MARK in page, 'başlangıç betiği bulunamadı'
standalone = page.replace(MARK, '<script>window.__STANDALONE=true;\nwindow.onerror', 1)
pwa = page.replace(MARK, '<script>window.__STANDALONE=true;window.__PWA=true;\nwindow.onerror', 1)
pwa = pwa.replace('<link rel="apple-touch-icon" href="', '<link rel="manifest" href="manifest.webmanifest">\n<link rel="apple-touch-icon" href="apple-touch-icon.png" data-x="', 1)
out = {
    'web/index.html': standalone,
    'app/src/main/assets/index.html': standalone,
    'ios/xcode-projesi/UKDHesaplama/index.html': standalone,
    'ios/web-uygulama/index.html': pwa,
}
for rel, txt in out.items():
    path = os.path.join(ROOT, rel)
    os.makedirs(os.path.dirname(path), exist_ok=True)
    open(path, 'w', encoding='utf-8').write(txt)
    print('yazıldı:', rel, len(txt) // 1024, 'KB')
