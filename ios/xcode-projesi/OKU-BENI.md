# UKD Hesaplama – iOS (Xcode) projesi

App Store / TestFlight için yerel iPhone-iPad uygulaması.

## Gerekenler
- Mac bilgisayar ve Xcode 15+
- Apple Developer hesabı (App Store / TestFlight için; yıllık ücretli).
  Kendi iPhone'unuzda denemek için ücretsiz Apple ID yeterlidir (7 gün geçerli kurulum).

## Adımlar
1. Terminal: `brew install xcodegen`
2. Bu klasörde: `xcodegen generate` → `UKDHesaplama.xcodeproj` oluşur.
3. Projeyi Xcode ile açın → Signing & Capabilities → Team seçin.
4. iPhone'u bağlayıp ▶︎ Çalıştır. App Store için: Product → Archive → Distribute App.

## Özellikler
- Program tamamen uygulama içinde, internetsiz çalışır; veriler cihazda kalıcı saklanır.
- Excel: "Dosyalar'a Kaydet" penceresi; Telefona Aktar: iOS paylaşım menüsü (WhatsApp, Mail, Drive…).
- WhatsApp, e-posta ve web bağlantıları ilgili uygulamada açılır. iPhone ve iPad desteklenir.
