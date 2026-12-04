# Orhaniyespor Satranç Kulübü – UKD Hesaplama Programı

Turnuvalarda tur tur UKD değişimini hesaplayan kulüp programı.
Formül: **Yeni UKD = Mevcut UKD + K × (Gerçek Skor − Beklenen Skor)**

## Kullanım
| Nasıl | Nerede |
|---|---|
| 🌐 Web (bilgisayar, telefon, tablet) | https://leventsanlils-png.github.io/orhaniyespor-ukd-hesaplama/ |
| 🤖 Android | **Releases** bölümündeki `UKD-Hesaplama-....apk` |
| 🍎 iPhone / iPad | Web adresini Safari'de açın → Paylaş → **Ana Ekrana Ekle** |

## Otomatik kayıt
- **İşlem Kaydı:** Her işlem (sporcu ekleme, turnuva kaydı, silme, UKD güncelleme…) tarih ve saatiyle tutulur.
- **Otomatik Yedekler:** Veriler her gün ve her büyük değişiklikte cihazda yedeklenir (son 15 kopya), tek tuşla geri yüklenir.
- **GitHub'a Otomatik Kayıt:** Program, her değişikliği GitHub'daki bir veri dosyasına kendiliğinden yazar;
  başka cihazda **GitHub'dan Yükle** ile aynı kayıtlar gelir.
  Ayar: *Hızlı, Kolay ve Güvenilir → GitHub'a Otomatik Kayıt*.
  Sporcu bilgileri için **özel (private)** bir veri deposu ve yalnızca o depoya *Contents: Read and write* izinli bir erişim anahtarı kullanın.

## Klasörler
| Klasör | İçerik |
|---|---|
| `src/` | **Programın kaynağı** (`index.html` + görseller). Değişiklikler burada yapılır. |
| `tools/build.py` | `src/`'den tüm sürümleri üretir |
| `web/index.html` | Tek dosyalık sürüm (internetsiz açılır) |
| `ios/web-uygulama/` | Web sitesi / iPhone web uygulaması |
| `ios/xcode-projesi/` | App Store / TestFlight için Xcode projesi |
| `app/` + Gradle dosyaları | Android uygulaması |

## Otomatik işlemler (GitHub Actions)
`main` dalına her gönderimde:
1. **APK Oluştur** → yeni APK'yı Releases'e ekler.
2. **Web Sitesini Yayımla** → siteyi `gh-pages` dalına yayımlar.

Yetkili: Levent Şanlı
