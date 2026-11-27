import '../../domain/entities/menu_item.dart';
import '../../domain/repositories/menu_repository.dart';
import '../datasources/menu_local_datasource.dart';

class MenuRepositoryImpl implements MenuRepository {
  final MenuLocalDataSource localDataSource;

  const MenuRepositoryImpl(this.localDataSource);

  @override
  Future<List<MenuItem>> getMenus() => localDataSource.getMenus();

  @override
  Future<List<MenuItem>> toggleFavorite(String id) =>
      localDataSource.toggleFavorite(id);
}
