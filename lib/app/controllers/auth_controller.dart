import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../routes/app_pages.dart';

class AuthController extends GetxController {
  RxString username = ''.obs;

  final String nimPassword = '123230201';

  @override
  void onInit() {
    super.onInit();
    loadUser();
  }

  Future<void> loadUser() async {
    final prefs = await SharedPreferences.getInstance();
    username.value = prefs.getString('username') ?? '';
  }

  Future<void> login(String inputUsername, String inputPassword) async {
    if (inputUsername.trim().length < 5) {
      Get.snackbar(
        'Login gagal',
        'Username minimal harus 5 karakter',
        snackPosition: SnackPosition.TOP,
      );
      return;
    }

    if (inputPassword.trim() != nimPassword) {
      Get.snackbar(
        'Login gagal',
        'Password harus menggunakan NIM',
        snackPosition: SnackPosition.TOP,
      );
      return;
    }

    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('is_logged_in', true);
    await prefs.setString('username', inputUsername.trim());

    username.value = inputUsername.trim();

    Get.snackbar(
      'Success!',
      'Login berhasil',
      snackPosition: SnackPosition.TOP,
    );

    Get.offAllNamed(Routes.home);
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setBool('is_logged_in', false);
    await prefs.remove('username');

    username.value = '';

    Get.offAllNamed(Routes.login);

    Get.snackbar(
      'Success!',
      'Logout berhasil',
      snackPosition: SnackPosition.TOP,
    );
  }
}
