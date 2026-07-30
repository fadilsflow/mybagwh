import 'package:mybagwh/features/product/data/models/product_model.dart';

abstract final class BagCatalog {
  static final List<ProductModel> products = [
    ProductModel(
      id: 'bag-aruna-tote',
      name: 'Aruna Structured Tote',
      description:
          'Tas kerja berstruktur dengan ruang laptop 14 inci, kompartemen berlapis, dan detail metal warna emas.',
      price: 749000,
      category: 'Tote',
      imageUrl: 'assets/images/mybagwh_tote.png',
      rating: 4.9,
      soldCount: 218,
      createdAt: DateTime(2026, 1, 8),
    ),
    ProductModel(
      id: 'bag-senja-work-tote',
      name: 'Senja Work Tote',
      description:
          'Tote bag lapang untuk aktivitas harian dengan siluet minimal dan tali bahu yang nyaman.',
      price: 629000,
      category: 'Tote',
      imageUrl: 'assets/images/mybagwh_tote.png',
      rating: 4.8,
      soldCount: 164,
      createdAt: DateTime(2026, 1, 15),
    ),
    ProductModel(
      id: 'bag-svara-handbag',
      name: 'Svara Top Handle',
      description:
          'Handbag burgundy berkarakter dengan bentuk klasik, penutup aman, dan tali panjang yang dapat dilepas.',
      price: 899000,
      category: 'Handbag',
      imageUrl: 'assets/images/mybagwh_handbag.png',
      rating: 4.9,
      soldCount: 121,
      createdAt: DateTime(2026, 2, 2),
    ),
    ProductModel(
      id: 'bag-mawar-satchel',
      name: 'Mawar Satchel',
      description:
          'Satchel elegan untuk tampilan formal maupun santai dengan interior lembut dan saku beritsleting.',
      price: 779000,
      category: 'Handbag',
      imageUrl: 'assets/images/mybagwh_handbag.png',
      rating: 4.7,
      soldCount: 96,
      createdAt: DateTime(2026, 2, 10),
    ),
    ProductModel(
      id: 'bag-nara-crossbody',
      name: 'Nara Crossbody',
      description:
          'Tas selempang ringkas dengan tali yang dapat disesuaikan untuk membawa ponsel, dompet, dan kebutuhan kecil.',
      price: 429000,
      category: 'Crossbody',
      imageUrl: 'assets/images/mybagwh_crossbody.png',
      rating: 4.8,
      soldCount: 287,
      createdAt: DateTime(2026, 2, 18),
    ),
    ProductModel(
      id: 'bag-rona-mini-crossbody',
      name: 'Rona Mini Crossbody',
      description:
          'Mini crossbody bernuansa rose yang ringan dan mudah dipadukan untuk acara kasual.',
      price: 349000,
      category: 'Crossbody',
      imageUrl: 'assets/images/mybagwh_crossbody.png',
      rating: 4.7,
      soldCount: 243,
      createdAt: DateTime(2026, 3, 1),
    ),
    ProductModel(
      id: 'bag-kala-backpack',
      name: 'Kala City Backpack',
      description:
          'Backpack hitam modern dengan kompartemen laptop, punggung empuk, dan material tahan percikan air.',
      price: 699000,
      category: 'Backpack',
      imageUrl: 'assets/images/mybagwh_backpack.png',
      rating: 4.9,
      soldCount: 176,
      createdAt: DateTime(2026, 3, 9),
    ),
    ProductModel(
      id: 'bag-noir-daily-backpack',
      name: 'Noir Daily Backpack',
      description:
          'Ransel harian berkapasitas besar dengan organisasi interior praktis untuk kuliah dan perjalanan singkat.',
      price: 579000,
      category: 'Backpack',
      imageUrl: 'assets/images/mybagwh_backpack.png',
      rating: 4.8,
      soldCount: 138,
      createdAt: DateTime(2026, 3, 16),
    ),
  ];
}
