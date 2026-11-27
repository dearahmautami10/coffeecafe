import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../data/datasources/menu_local_datasource.dart';
import '../../domain/entities/menu_item.dart';
import '../providers/menu_catalog_provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<MenuCatalogProvider>();
    final state = provider.state;
    final items = state.filteredMenus;

    return Scaffold(
      backgroundColor: const Color(0xFFF7F4EF),
      appBar: AppBar(
        backgroundColor: const Color(0xFF3E2723),
        foregroundColor: Colors.white,
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'CoffeeCafe',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Text(
              'Katalog Menu & Favorit',
              style: TextStyle(fontSize: 12, color: Color(0xFFD7CCC8)),
            ),
          ],
        ),
        actions: [_FavoriteCount(count: state.favoriteCount)],
      ),
      body: state.isLoading
          ? const Center(child: CircularProgressIndicator())
          : state.errorMessage != null
          ? Center(
              child: Text(state.errorMessage!, textAlign: TextAlign.center),
            )
          : Column(
              children: [
                _Banner(),
                _SearchField(provider: provider),
                const SizedBox(height: 10),
                _FilterRow(provider: provider),
                const SizedBox(height: 8),
                Expanded(
                  child: items.isEmpty
                      ? _EmptyResult(provider: provider)
                      : ListView.builder(
                          padding: const EdgeInsets.fromLTRB(16, 4, 16, 20),
                          itemCount: items.length,
                          itemBuilder: (context, index) => _MenuCard(
                            menu: items[index],
                            onToggleFavorite: () =>
                                provider.toggleFavorite(items[index].id),
                          ),
                        ),
                ),
              ],
            ),
    );
  }
}

class _FavoriteCount extends StatelessWidget {
  final int count;

  const _FavoriteCount({required this.count});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(right: 12),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.favorite, color: Color(0xFFFF8A80), size: 16),
          const SizedBox(width: 4),
          Text(
            '$count',
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
          ),
        ],
      ),
    );
  }
}

class _Banner extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 10),
      child: SizedBox(
        height: 148,
        width: double.infinity,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Stack(
            fit: StackFit.expand,
            children: [
              Image.asset(
                DummyMenuLocalDataSource.bannerAssetPath,
                fit: BoxFit.cover,
                errorBuilder: (_, _, _) => Container(
                  color: const Color(0xFF5D4037),
                  alignment: Alignment.center,
                  child: const Icon(
                    Icons.local_cafe,
                    color: Colors.white70,
                    size: 40,
                  ),
                ),
              ),
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.black.withValues(alpha: 0.22),
                      Colors.black.withValues(alpha: 0.74),
                    ],
                  ),
                ),
              ),
              const Positioned(
                left: 14,
                right: 14,
                bottom: 12,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'CoffeeCafe Catalog',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 2),
                    Text(
                      'Cari menu, filter kategori, dan simpan favoritmu.',
                      style: TextStyle(color: Color(0xFFEDE0D4), fontSize: 12),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SearchField extends StatelessWidget {
  final MenuCatalogProvider provider;

  const _SearchField({required this.provider});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: TextField(
        onChanged: provider.updateSearchQuery,
        decoration: InputDecoration(
          filled: true,
          fillColor: Colors.white,
          hintText: 'Cari kopi, makanan, atau dessert...',
          hintStyle: const TextStyle(fontSize: 14, color: Colors.grey),
          prefixIcon: const Icon(Icons.search, color: Color(0xFF5D4037)),
          suffixIcon: provider.state.searchQuery.isNotEmpty
              ? IconButton(
                  icon: const Icon(Icons.clear, color: Colors.grey),
                  onPressed: () => provider.updateSearchQuery(''),
                )
              : null,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }
}

class _FilterRow extends StatelessWidget {
  final MenuCatalogProvider provider;

  const _FilterRow({required this.provider});

  @override
  Widget build(BuildContext context) {
    final state = provider.state;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          Expanded(
            child: SizedBox(
              height: 38,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: provider.categories.length,
                separatorBuilder: (_, _) => const SizedBox(width: 8),
                itemBuilder: (_, index) {
                  final category = provider.categories[index];
                  final selected = state.selectedCategory == category;
                  return ChoiceChip(
                    label: Text(category),
                    selected: selected,
                    selectedColor: const Color(0xFF3E2723),
                    backgroundColor: Colors.white,
                    labelStyle: TextStyle(
                      color: selected ? Colors.white : const Color(0xFF3E2723),
                      fontWeight: FontWeight.w600,
                    ),
                    onSelected: (_) => provider.selectCategory(category),
                  );
                },
              ),
            ),
          ),
          const SizedBox(width: 8),
          FilterChip(
            avatar: Icon(
              state.onlyFavorites ? Icons.favorite : Icons.favorite_border,
              size: 16,
              color: state.onlyFavorites
                  ? Colors.white
                  : const Color(0xFFD32F2F),
            ),
            label: const Text('Favorit'),
            selected: state.onlyFavorites,
            selectedColor: const Color(0xFFD32F2F),
            onSelected: (_) => provider.toggleOnlyFavorites(),
          ),
        ],
      ),
    );
  }
}

class _EmptyResult extends StatelessWidget {
  final MenuCatalogProvider provider;

  const _EmptyResult({required this.provider});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.search_off, size: 46, color: Colors.grey),
          const SizedBox(height: 8),
          const Text(
            'Menu tidak ditemukan',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          TextButton(
            onPressed: () {
              provider.updateSearchQuery('');
              provider.selectCategory('Semua');
              if (provider.state.onlyFavorites) {
                provider.toggleOnlyFavorites();
              }
            },
            child: const Text('Reset Filter'),
          ),
        ],
      ),
    );
  }
}

class _MenuCard extends StatelessWidget {
  final MenuItem menu;
  final VoidCallback onToggleFavorite;

  const _MenuCard({required this.menu, required this.onToggleFavorite});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 2,
      color: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: SizedBox(
                width: 88,
                height: 88,
                child: Image.asset(
                  menu.assetPath,
                  fit: BoxFit.cover,
                  errorBuilder: (_, _, _) => Container(
                    color: const Color(0xFFEFEBE9),
                    alignment: Alignment.center,
                    child: const Icon(Icons.fastfood, color: Color(0xFF5D4037)),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    menu.category,
                    style: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    menu.name,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    menu.description,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontSize: 12, color: Colors.black54),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    _formatRupiah(menu.price),
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFFD97706),
                    ),
                  ),
                ],
              ),
            ),
            IconButton(
              onPressed: onToggleFavorite,
              icon: Icon(
                menu.isFavorite ? Icons.favorite : Icons.favorite_border,
                color: menu.isFavorite ? const Color(0xFFD32F2F) : Colors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _formatRupiah(int amount) {
    final digits = amount.toString();
    final buffer = StringBuffer();
    var count = 0;
    for (var i = digits.length - 1; i >= 0; i--) {
      buffer.write(digits[i]);
      count++;
      if (count == 3 && i != 0) {
        buffer.write('.');
        count = 0;
      }
    }
    return 'Rp ${buffer.toString().split('').reversed.join()}';
  }
}
