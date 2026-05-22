import 'package:get/get.dart';
import '../pages/login_page.dart';
import '../pages/home_page.dart';
import '../pages/spells_page.dart';
import '../pages/favorite_spells_page.dart';
import '../pages/houses_page.dart';
import '../pages/profile_page.dart';
import '../bindings/auth_binding.dart';
import '../bindings/spells_binding.dart';
import '../bindings/houses_binding.dart';
import 'app_routes.dart';

class AppPages {
  static final pages = [
    GetPage(
      name: AppRoutes.LOGIN,
      page: () => const LoginPage(),
      binding: AuthBinding(),
    ),
    GetPage(
      name: AppRoutes.HOME,
      page: () => const HomePage(),
      binding: AuthBinding(),
    ),
    GetPage(
      name: AppRoutes.SPELLS,
      page: () => const SpellsPage(),
      binding: SpellsBinding(),
    ),
    GetPage(
      name: AppRoutes.FAVORITE_SPELLS,
      page: () => const FavoriteSpellsPage(),
      binding: SpellsBinding(),
    ),
    GetPage(
      name: AppRoutes.HOUSES,
      page: () => const HousesPage(),
      binding: HousesBinding(),
    ),
    GetPage(
      name: AppRoutes.PROFILE,
      page: () => const ProfilePage(),
    ),
  ];
}
