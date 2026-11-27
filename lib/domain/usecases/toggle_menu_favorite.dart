import '../entities/menu_item.dart';
import '../repositories/menu_repository.dart';

class ToggleMenuFavorite {
  final MenuRepository repository;

  const ToggleMenuFavorite(this.repository);

  Future<List<MenuItem>> call(String id) => repository.toggleFavorite(id);
}
