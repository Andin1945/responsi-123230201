import 'package:get/get.dart';

import '../views/login_view.dart';
import '../views/home_view.dart';
import '../views/spells_view.dart';
import '../views/favorite_spells_view.dart';
import '../views/houses_view.dart';
import '../views/profile_view.dart';

class Routes {
  static const login = '/login';
  static const home = '/home';
  static const spells = '/spells';
  static const favorites = '/favorites';
  static const houses = '/houses';
  static const profile = '/profile';
}

class AppPages {
  static final pages = [
    GetPage(name: Routes.login, page: () => const LoginView()),
    GetPage(name: Routes.home, page: () => const HomeView()),
    GetPage(name: Routes.spells, page: () => const SpellsView()),
    GetPage(name: Routes.favorites, page: () => const FavoriteSpellsView()),
    GetPage(name: Routes.houses, page: () => const HousesView()),
    GetPage(name: Routes.profile, page: () => const ProfileView()),
  ];
}
