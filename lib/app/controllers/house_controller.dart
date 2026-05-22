import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/house_model.dart';
import '../services/api_service.dart';

class HouseController extends GetxController {
  final ApiService apiService = ApiService();

  RxBool isLoading = false.obs;
  RxList<HouseModel> houses = <HouseModel>[].obs;

  RxString selectedHouse = ''.obs;
  RxString selectedFounder = ''.obs;
  RxString selectedEmoji = ''.obs;

  @override
  void onInit() {
    super.onInit();
    loadSelectedHouse();
    fetchHouses();
  }

  Future<void> fetchHouses() async {
    try {
      isLoading.value = true;
      houses.value = await apiService.getHouses();
    } catch (e) {
      Get.snackbar(
        'Error',
        'Gagal mengambil data houses',
        snackPosition: SnackPosition.TOP,
      );
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> loadSelectedHouse() async {
    final prefs = await SharedPreferences.getInstance();

    selectedHouse.value = prefs.getString('selected_house') ?? '';
    selectedFounder.value = prefs.getString('selected_founder') ?? '';
    selectedEmoji.value = prefs.getString('selected_emoji') ?? '';
  }

  Future<void> selectHouse(HouseModel house) async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setString('selected_house', house.house);
    await prefs.setString('selected_founder', house.founder);
    await prefs.setString('selected_emoji', house.emoji);

    selectedHouse.value = house.house;
    selectedFounder.value = house.founder;
    selectedEmoji.value = house.emoji;

    Get.snackbar(
      'House Selected!',
      '${house.house} berhasil dipilih',
      snackPosition: SnackPosition.TOP,
    );
  }
}
