import '../../domain/entities/menu_item.dart';

abstract class MenuLocalDataSource {
  Future<List<MenuItem>> getMenus();
  Future<List<MenuItem>> toggleFavorite(String id);
}

class DummyMenuLocalDataSource implements MenuLocalDataSource {
  static const String bannerAssetPath = 'assets/images/1.png';

  final List<MenuItem> _menus = [
    MenuItem(
      id: 'm1',
      name: 'CoffeeCafe Signature Latte',
      category: 'Kopi',
      price: 22000,
      rating: 4.8,
      assetPath: 'assets/images/2.png',
      description: 'Espresso pilihan dengan susu segar dan sentuhan gula aren.',
      isFavorite: true,
    ),
    MenuItem(
      id: 'm2',
      name: 'Manual Brew V60',
      category: 'Kopi',
      price: 26000,
      rating: 4.9,
      assetPath: 'assets/images/3.png',
      description: 'Seduhan manual dengan aroma harum dan rasa bersih.',
    ),
    MenuItem(
      id: 'm3',
      name: 'Caramel Macchiato',
      category: 'Kopi',
      price: 27000,
      rating: 4.7,
      assetPath: 'assets/images/4.png',
      description:
          'Perpaduan susu lembut, espresso, dan saus karamel manis pas.',
    ),
    MenuItem(
      id: 'm4',
      name: 'Nasi Goreng Kecombrang',
      category: 'Makanan',
      price: 34000,
      rating: 4.8,
      assetPath: 'assets/images/5.png',
      description:
          'Nasi goreng gurih dengan kecombrang, telur, dan ayam suwir.',
    ),
    MenuItem(
      id: 'm5',
      name: 'Chicken Katsu Rice',
      category: 'Makanan',
      price: 38000,
      rating: 4.8,
      assetPath: 'assets/images/6.png',
      description: 'Katsu ayam renyah hangat dengan saus gurih pilihan.',
    ),
    MenuItem(
      id: 'm6',
      name: 'Burnt Cheesecake',
      category: 'Dessert',
      price: 28000,
      rating: 4.9,
      assetPath: 'assets/images/7.png',
      description: 'Lembut dan creamy di dalam dengan lapisan karamel tipis.',
    ),
    MenuItem(
      id: 'm7',
      name: 'Matcha Choux Pastry',
      category: 'Dessert',
      price: 24000,
      rating: 4.6,
      assetPath: 'assets/images/8.png',
      description: 'Kulit sus renyah berisi krim matcha lembut.',
    ),
  ];

  @override
  Future<List<MenuItem>> getMenus() async => List<MenuItem>.of(_menus);

  @override
  Future<List<MenuItem>> toggleFavorite(String id) async {
    final index = _menus.indexWhere((item) => item.id == id);
    if (index != -1) {
      final current = _menus[index];
      _menus[index] = current.copyWith(isFavorite: !current.isFavorite);
    }
    return List<MenuItem>.of(_menus);
  }
}
