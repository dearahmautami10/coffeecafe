import 'package:flutter/foundation.dart';

import '../../domain/entities/menu_item.dart';
import '../../domain/usecases/get_menus.dart';
import '../../domain/usecases/toggle_menu_favorite.dart';

class MenuCatalogState {
  final List<MenuItem> menus;
  final String searchQuery;
  final String selectedCategory;
  final bool onlyFavorites;
  final bool isLoading;
  final String? errorMessage;

  const MenuCatalogState({
    this.menus = const [],
    this.searchQuery = '',
    this.selectedCategory = 'Semua',
    this.onlyFavorites = false,
    this.isLoading = true,
    this.errorMessage,
  });

  int get favoriteCount => menus.where((item) => item.isFavorite).length;

  List<MenuItem> get filteredMenus {
    final query = searchQuery.trim().toLowerCase();
    return menus.where((item) {
      final matchesCategory =
          selectedCategory == 'Semua' || item.category == selectedCategory;
      final matchesQuery =
          query.isEmpty ||
          item.name.toLowerCase().contains(query) ||
          item.category.toLowerCase().contains(query) ||
          item.description.toLowerCase().contains(query);
      final matchesFavorite = !onlyFavorites || item.isFavorite;
      return matchesCategory && matchesQuery && matchesFavorite;
    }).toList();
  }

  MenuCatalogState copyWith({
    List<MenuItem>? menus,
    String? searchQuery,
    String? selectedCategory,
    bool? onlyFavorites,
    bool? isLoading,
    String? errorMessage,
  }) {
    return MenuCatalogState(
      menus: menus ?? this.menus,
      searchQuery: searchQuery ?? this.searchQuery,
      selectedCategory: selectedCategory ?? this.selectedCategory,
      onlyFavorites: onlyFavorites ?? this.onlyFavorites,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage,
    );
  }
}

class MenuCatalogProvider extends ChangeNotifier {
  final GetMenus getMenus;
  final ToggleMenuFavorite toggleMenuFavorite;

  MenuCatalogProvider({
    required this.getMenus,
    required this.toggleMenuFavorite,
  });

  final List<String> categories = const ['Semua', 'Kopi', 'Makanan', 'Dessert'];

  MenuCatalogState _state = const MenuCatalogState();
  MenuCatalogState get state => _state;

  Future<void> loadMenus() async {
    _state = _state.copyWith(isLoading: true, errorMessage: null);
    notifyListeners();
    try {
      final menus = await getMenus();
      _state = _state.copyWith(menus: menus, isLoading: false);
    } catch (error) {
      _state = _state.copyWith(
        isLoading: false,
        errorMessage: 'Gagal memuat menu: $error',
      );
    }
    notifyListeners();
  }

  void updateSearchQuery(String value) {
    _state = _state.copyWith(searchQuery: value);
    notifyListeners();
  }

  void selectCategory(String category) {
    _state = _state.copyWith(selectedCategory: category);
    notifyListeners();
  }

  void toggleOnlyFavorites() {
    _state = _state.copyWith(onlyFavorites: !_state.onlyFavorites);
    notifyListeners();
  }

  Future<void> toggleFavorite(String id) async {
    try {
      final menus = await toggleMenuFavorite(id);
      _state = _state.copyWith(menus: menus);
      notifyListeners();
    } catch (error) {
      _state = _state.copyWith(errorMessage: 'Gagal mengubah favorit: $error');
      notifyListeners();
    }
  }
}
