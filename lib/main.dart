import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import 'data/datasources/menu_local_datasource.dart';
import 'data/repositories/menu_repository_impl.dart';
import 'domain/usecases/get_menus.dart';
import 'domain/usecases/toggle_menu_favorite.dart';
import 'presentation/providers/menu_catalog_provider.dart';
import 'presentation/screens/home_screen.dart';

void main() {
  runApp(const CoffeeCafeApp());
}

class CoffeeCafeApp extends StatelessWidget {
  const CoffeeCafeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) {
        final dataSource = DummyMenuLocalDataSource();
        final repository = MenuRepositoryImpl(dataSource);
        final provider = MenuCatalogProvider(
          getMenus: GetMenus(repository),
          toggleMenuFavorite: ToggleMenuFavorite(repository),
        );
        provider.loadMenus();
        return provider;
      },
      child: MaterialApp(
        title: 'CoffeeCafe',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF3E2723)),
          useMaterial3: true,
        ),
        home: const HomeScreen(),
      ),
    );
  }
}
