import '../entities/menu_item.dart';

abstract class MenuRepository {
  Future<List<MenuItem>> getMenus();
  Future<List<MenuItem>> toggleFavorite(String id);
}
