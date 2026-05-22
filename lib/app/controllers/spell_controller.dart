import 'package:get/get.dart';

import '../models/spell_model.dart';
import '../services/api_service.dart';

class SpellController extends GetxController {
  final ApiService apiService = ApiService();

  RxBool isLoading = false.obs;
  RxList<SpellModel> spells = <SpellModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    fetchSpells();
  }

  Future<void> fetchSpells() async {
    try {
      isLoading.value = true;
      spells.value = await apiService.getSpells();
    } catch (e) {
      Get.snackbar(
        'Error',
        'Gagal mengambil data spells',
        snackPosition: SnackPosition.TOP,
      );
    } finally {
      isLoading.value = false;
    }
  }
}
