# Mini Katalog

## Kısa Açıklama

**Mini Katalog**, Flutter ve Material 3 kullanılarak geliştirilmiş çok ekranlı bir ürün kataloğu ve sepet uygulamasıdır. Kullanıcıların ürünleri kategori ve arama metnine göre filtrelemesini, fiyat sıralaması yapmasını, favori listesi oluşturmasını, ürün detay ve açıklama bilgilerini incelemesini ve sepet üzerinden adet/toplam yönetimi gerçekleştirmesini sağlar.

## Kullanılan Flutter Sürümü

- **Flutter SDK:** Kendi ortamınızdaki sürümü görmek için terminalde `flutter --version` komutunu çalıştırıp çıkan sürüm bilgisini buraya ekleyebilirsiniz.
- **UI & Tasarım:** Flutter Material 3 (`useMaterial3: true`)


- **Flutter Framework:** Revision `493b58a7f9` (`2026-12-10`)
- **Dart SDK:** `3.14.3`
- **DevTools:** `2.61.0`
- **UI & Tasarım:** Flutter Material 3 (`useMaterial3: true`)

## Temel Özellikler

- **Ana Sayfa (`CatalogHomePage`):** `CustomScrollView`, `SliverToBoxAdapter` ve `SliverGrid` ile iki sütunlu ürün grid yapısı; kategori filtreleme (`Tümü`, `Elektronik`, `Aksesuar`, `Ev & Yaşam`), arama çubuğu, fiyat sıralama ve favori filtreleme.
- **Ürün Detay Sayfası (`ProductDetailPage`):** Named route (`/product-detail`) ve `ProductDetailArguments` ile seçilen ürünün görseli (`BoxFit.contain`), kategori etiketi, puanı, stok bilgisi, ürün tanıtımı ve sepete ekleme özelliği.
- **Sepet Sayfası (`CartPage`):** Named route (`/cart`) ve `CartPageArguments` ile sepetteki ürünlerin adetini artırma/azaltma, sepeti temizleme, genel toplamı görüntüleme ve sipariş onay akışı.
- **Veri Modeli ve Kaynağı:** `Product` modeli ve `ProductsData.loadProducts()` üzerinden işlenen ürün verileri.

## Proje Klasör Yapısı

```text
mini_katalog/
├── screenshots/
│   ├── mini_katalog anasayfa.jpeg
│   ├── mini_katalog ansayfa2.jpeg
│   ├── mini_katalog faviriler.jpeg
│   ├── mini_katalog sepet.jpeg
│   └── mini_katalog ürün açıklaması.jpeg
├── lib/
│   ├── main.dart                    # MaterialApp, tema ve named route tanımları
│   ├── models/
│   │   └── product.dart             # Ürün modeli ve JSON dönüşüm yapısı
│   ├── data/
│   │   └── products_data.dart       # Örnek ürün verileri, banner görseli ve loadProducts()
│   └── screens/
│       ├── catalog_home_page.dart   # Katalog listeleme, arama, filtreleme ve sıralama ekranı
│       ├── product_detail_page.dart # Ürün detay ve açıklama ekranı
│       └── cart_page.dart           # Sepet kalemleri, adet kontrolü ve sipariş özeti ekranı
└── README.md
## Çalıştırma Adımları

1. **Ortam ve Flutter Sürümünü Kontrol Edin:**
   ```bash
   flutter --version
   flutter doctor
 2. Repoyu Klonlayın ve Proje Klasörüne Girin:
   git clone https://github.com/00Merve/mini_katalog.git
  cd mini_katalog
 3. Bağımlıkları yükleyin 
   flutter pub get
 4. Kod analizi çalıştırın 
   flutter analyze
 5. Emülatörleri listeleyin ve Android Studio üzerinden Pixel 9 emülatörünü (veya fiziksel   Android cihazı) başlatın:
   flutter emulators
   flutter emulators --launch <PIXEL_9_EMULATOR_ID>
 6. kontrol et ve başlat
   flutter devices
   flutter run
