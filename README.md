# Planty — Mini Katalog

Flutter ve Dart ile hazırlanmış bitki kataloğu. Ürünler uygulamadaki JSON dosyasından yüklenir. Harici servis veya üçüncü taraf paket kullanılmaz.

## Ekranlar

- **Ana sayfa:** Katalog tanıtımı ve dört ürün kartı.
- **Ürün listesi:** On iki bitki, adla arama ve kategori seçimi.
- **Ürün detayı:** Gerçek bitki fotoğrafı, ad, açıklama, örnek fiyat, ışık, sulama ve boy bilgisi.
- **Sepet:** Ürün ekleme, adet artırma/azaltma, çıkarma ve toplam tutar.

Ekranlar arasında `Navigator.push` ve `Navigator.pop` ile geçilir. Sepet `ChangeNotifier` ile yönetilir ve uygulama oturumu boyunca bellekte tutulur. Uygulama kapatıldığında sıfırlanır. Fiyatlar örnektir; ödeme ve sipariş işlemi yoktur. Gerçek fotoğraflar uygulamayla birlikte yüklenir. Fotoğrafçı ve kaynak bilgileri [fotoğraf kaynakları](docs/FOTOGRAF_KAYNAKLARI.md) dosyasındadır. Örnek fiyatlar 599–1499 TL aralığındadır.

## Çalıştırma

Flutter 3.47.0 ve Dart 3.13.0 ile kontrol edildi. Android için kurulu Android SDK ve emülatör veya fiziksel cihaz gerekir.

```sh
flutter pub get
flutter run
```

```sh
flutter test
flutter analyze
flutter build apk --debug
```

Windows üzerinde iOS derlenemez. iOS çalıştırmak için macOS ve Xcode gerekir; bu projede iOS cihaz testi yapılmadı.

## Dosya düzeni

```text
assets/products.json       12 ürünün verileri
lib/main.dart              Başlangıç ve tema
lib/models/                Ürün ve sepet
lib/screens/               Ana sayfa, katalog, detay, sepet
lib/widgets/               Ürün kartı, bitki fotoğrafı, sepet düğmesi
test/widget_test.dart      Veri, sepet ve ekran akışı testleri
docs/screenshots/          Teslim ekran görüntüleri
```

## Kontroller

- Katalog verisi, Türkçe arama ve birleşik filtreleme testi başarılı.
- Sepet miktarı, toplamı ve boş sepet testi başarılı.
- 320 ve 390 pikselde ana sayfa, liste, detay, arama ve sepet akışı testleri başarılı.
- Kod denetimi hatasız; Android debug APK derlemesi başarılı.
- Aşağıdaki görüntüler Flutter uygulamasının 390 × 844 piksel tarayıcı önizlemesinden alınmıştır.

## Ekran görüntüleri

| Ana sayfa | Ürün listesi |
| --- | --- |
| ![Ana sayfa](docs/screenshots/01_ana_sayfa.jpg) | ![Ürün listesi](docs/screenshots/02_urun_listesi.jpg) |

| Ürün detayı | Sepet |
| --- | --- |
| ![Ürün detayı](docs/screenshots/03_urun_detayi.jpg) | ![Sepet](docs/screenshots/04_sepet.jpg) |

Geliştiren: Aslı Çakır
