import '../models/product.dart';

class ProductsData {
  static const String bannerUrl = 'https://wantapi.com/assets/banner.png';

  static const List<Map<String, dynamic>> rawJsonList = [
    {
      'id': '1',
      'name': 'Kablosuz Kulaklık',
      'category': 'Elektronik',
      'price': 1650.0,
      'rating': 4.7,
      'stock': 14,
      'badge': 'Çok Satan',
      'imageUrl':
          'https://cdn.dummyjson.com/product-images/mobile-accessories/apple-airpods-max-silver/1.webp',
      'description':
          'Aktif gürültü azaltma desteği, yumuşak kulak yastıkları ve 30 saate varan pil ömrü sunan günlük kullanım kulaklığı.',
    },
    {
      'id': '2',
      'name': 'Mekanik Klavye',
      'category': 'Elektronik',
      'price': 2150.0,
      'rating': 4.9,
      'stock': 8,
      'badge': 'Yeni',
      'imageUrl':
          'https://images.unsplash.com/photo-1587829741301-dc798b83add3?w=600&auto=format&fit=crop',
      'description':
          'Yazılım geliştirme ve uzun çalışma seansları için sessiz anahtarlı, kompakt ve dayanıklı mekanik klavye.',
    },
    {
      'id': '3',
      'name': 'Kablosuz Mouse',
      'category': 'Elektronik',
      'price': 940.0,
      'rating': 4.7,
      'stock': 16,
      'badge': 'Hafif',
      'imageUrl':
          'https://images.unsplash.com/photo-1527864550417-7fd91fc51a46?w=600&auto=format&fit=crop',
      'description':
          'Sessiz tıklama anahtarları ve hassas optik sensörü ile hem ofis hem dizüstü kullanımına uygun ergonomik fare.',
    },
    {
      'id': '4',
      'name': 'Taşınabilir Şarj Aleti 20.000 mAh',
      'category': 'Elektronik',
      'price': 1290.0,
      'rating': 4.8,
      'stock': 12,
      'badge': 'Hızlı Şarj',
      'imageUrl':
          'https://images.unsplash.com/photo-1609091839311-d5365f9ff1c5?w=600&auto=format&fit=crop',
      'description':
          'Çift çıkışlı, yüksek kapasiteli ve aynı anda telefon ile tablet besleyebilen kompakt powerbank.',
    },
    {
      'id': '5',
      'name': 'Çelik Termos 750 ml',
      'category': 'Aksesuar',
      'price': 680.0,
      'rating': 4.6,
      'stock': 22,
      'badge': 'Fırsat',
      'imageUrl':
          'https://images.unsplash.com/photo-1602143407151-7111542de6e8?w=600&auto=format&fit=crop',
      'description':
          'Paslanmaz çelik iç yapıya sahip, sıcak ve soğuk içecekleri saatlerce ideal ısıda tutan sızdırmaz termos.',
    },
    {
      'id': '6',
      'name': 'Kanvas Sırt Çantası',
      'category': 'Aksesuar',
      'price': 1120.0,
      'rating': 4.8,
      'stock': 11,
      'badge': 'Popüler',
      'imageUrl':
          'https://images.unsplash.com/photo-1553062407-98eeb64c6a62?w=600&auto=format&fit=crop',
      'description':
          '15.6 inç dizüstü bilgisayar bölmeli, suya dayanıklı kumaşlı ve ergonomik omuz askılı şehir çantası.',
    },
    {
      'id': '7',
      'name': 'Minimalist Kartlık Cüzdan',
      'category': 'Aksesuar',
      'price': 420.0,
      'rating': 4.5,
      'stock': 28,
      'badge': 'Kompakt',
      'imageUrl':
          'https://images.unsplash.com/photo-1627123424574-724758594e93?w=600&auto=format&fit=crop',
      'description':
          'Cep içinde hacim yapmayan, 6 karta kadar kapasiteli ve dikişleri güçlendirilmiş günlük kartlık.',
    },
    {
      'id': '8',
      'name': 'Polar Boyunluk & Bere Seti',
      'category': 'Aksesuar',
      'price': 540.0,
      'rating': 4.7,
      'stock': 18,
      'badge': 'Kışlık',
      'imageUrl':
          'https://images.unsplash.com/photo-1576871337632-b9aef4c17ab9?w=600&auto=format&fit=crop',
      'description':
          'Soğuk havalarda rüzgar kesen, yumuşak dokulu ve nefes alabilen ikili kış aksesuar seti.',
    },
    {
      'id': '9',
      'name': 'Masa Lambası',
      'category': 'Ev & Yaşam',
      'price': 890.0,
      'rating': 4.5,
      'stock': 19,
      'badge': 'Önerilen',
      'imageUrl':
          'https://cdn.dummyjson.com/product-images/home-decoration/table-lamp/1.webp',
      'description':
          'Üç farklı ışık sıcaklığı modu ve dokunmatik parlaklık ayarıyla çalışma masaları için göz yormayan aydınlatma.',
    },
    {
      'id': '10',
      'name': 'Seramik French Press 600 ml',
      'category': 'Ev & Yaşam',
      'price': 760.0,
      'rating': 4.8,
      'stock': 10,
      'badge': 'Yeni',
      'imageUrl':
          'https://images.unsplash.com/photo-1517668808822-9ebb02f2a0e6?w=600&auto=format&fit=crop',
      'description':
          'Filtre kahve ve bitki çaylarını ısıyı koruyarak demleyen, temizliği kolay mat yüzeyli French press.',
    },
    {
      'id': '11',
      'name': 'Kaymaz Masa Altlığı (Desk Mat)',
      'category': 'Ev & Yaşam',
      'price': 490.0,
      'rating': 4.6,
      'stock': 25,
      'badge': 'Fırsat',
      'imageUrl':
          'https://images.unsplash.com/photo-1593640408182-31c70c8268f5?w=600&auto=format&fit=crop',
      'description':
          'Klavye ve fareyi tek zeminde buluşturan, kenar dikişli ve su itici yüzeyli geniş çalışma pedi.',
    },
    {
      'id': '12',
      'name': 'Aromatik Oda Difüzörü',
      'category': 'Ev & Yaşam',
      'price': 630.0,
      'rating': 4.7,
      'stock': 15,
      'badge': 'Rahatlatıcı',
      'imageUrl':
          'https://cdn.dummyjson.com/product-images/home-decoration/plant-pot/1.webp',
      'description':
          'Sessiz çalışan ultrasonik buhar teknolojisiyle çalışma odasına veya salona ferah koku yayan difüzör.',
    },
  ];

  static List<Product> loadProducts() {
    return rawJsonList.map(Product.fromJson).toList();
  }
}