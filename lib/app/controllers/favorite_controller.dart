import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../models/spell_model.dart';

class FavoriteController extends GetxController {
  final Box box = Hive.box('favorite_spells');

  RxList<SpellModel> favorites = <SpellModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadFavorites();
  }

  void loadFavorites() {
    final data = box.values.map((item) {
      return SpellModel.fromMap(Map<String, dynamic>.from(item));
    }).toList();

    favorites.value = data;
  }

  bool isFavorite(String name) {
    return favorites.any((spell) => spell.name == name);
  }

  Future<void> toggleFavorite(SpellModel spell) async {
    if (isFavorite(spell.name)) {
      await box.delete(spell.name);
      loadFavorites();

      Get.snackbar(
        'Removed!',
        '${spell.name} dihapus dari favorite',
        snackPosition: SnackPosition.TOP,
      );
    } else {
      await box.put(spell.name, spell.toMap());
      loadFavorites();

      Get.snackbar(
        'Added!',
        '${spell.name} ditambahkan ke favorite',
        snackPosition: SnackPosition.TOP,
      );
    }
  }

  Future<void> removeFavorite(SpellModel spell) async {
    await box.delete(spell.name);
    loadFavorites();

    Get.snackbar(
      'Deleted!',
      '${spell.name} berhasil dihapus dari favorite',
      snackPosition: SnackPosition.TOP,
    );
  }
}
