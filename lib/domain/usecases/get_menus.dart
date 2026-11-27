import '../entities/menu_item.dart';
import '../repositories/menu_repository.dart';

class GetMenus {
  final MenuRepository repository;

  const GetMenus(this.repository);

  Future<List<MenuItem>> call() => repository.getMenus();
}
