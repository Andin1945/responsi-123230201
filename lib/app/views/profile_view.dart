import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/auth_controller.dart';
import '../controllers/house_controller.dart';
import '../widgets/magic_background.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    final authController = Get.find<AuthController>();
    final houseController = Get.find<HouseController>();

    return Scaffold(
      body: MagicBackground(
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(8, 14, 20, 10),
                child: Row(
                  children: [
                    IconButton(
                      onPressed: () => Get.back(),
                      icon: const Icon(Icons.arrow_back),
                    ),
                    const Icon(Icons.person, color: Color(0xffD6B85A)),
                    const SizedBox(width: 10),
                    const Expanded(
                      child: Text(
                        'Profile',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(22),
                  child: Obx(() {
                    final username = authController.username.value.isEmpty
                        ? 'Wizard'
                        : authController.username.value;

                    final firstChar = username.substring(0, 1).toUpperCase();

                    final selectedHouse =
                        houseController.selectedHouse.value.isEmpty
                            ? 'Belum memilih house'
                            : houseController.selectedHouse.value;

                    final selectedFounder =
                        houseController.selectedFounder.value.isEmpty
                            ? '-'
                            : houseController.selectedFounder.value;

                    final selectedEmoji =
                        houseController.selectedEmoji.value.isEmpty
                            ? '??'
                            : houseController.selectedEmoji.value;

                    return Column(
                      children: [
                        Container(
                          width: 120,
                          height: 120,
                          decoration: BoxDecoration(
                            color: const Color(0xffD6B85A).withOpacity(0.2),
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: const Color(0xffD6B85A),
                              width: 2,
                            ),
                          ),
                          child: Center(
                            child: Text(
                              firstChar,
                              style: const TextStyle(
                                fontSize: 54,
                                fontWeight: FontWeight.bold,
                                color: Color(0xffD6B85A),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 18),
                        Text(
                          username,
                          style: const TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 24),
                        Card(
                          child: Padding(
                            padding: const EdgeInsets.all(20),
                            child: Column(
                              children: [
                                const Text(
                                  'House Terpilih',
                                  style: TextStyle(
                                    color: Colors.white60,
                                    fontSize: 14,
                                  ),
                                ),
                                const SizedBox(height: 10),
                                Text(
                                  selectedEmoji,
                                  style: const TextStyle(fontSize: 42),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  selectedHouse,
                                  style: const TextStyle(
                                    fontSize: 22,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xffD6B85A),
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  'Founder: $selectedFounder',
                                  style: const TextStyle(color: Colors.white60),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),
                        Card(
                          child: Padding(
                            padding: const EdgeInsets.all(20),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: const [
                                Text(
                                  'Kesan & Pesan Praktikum TPM',
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                SizedBox(height: 12),
                                Text(
                                  'Kesan saya selama mengikuti praktikum Teknologi dan Pemrograman Mobile adalah sangat bermanfaat karena saya dapat memahami pembuatan aplikasi mobile menggunakan Flutter secara langsung. Pesan saya, semoga praktikum ini terus dikembangkan agar mahasiswa semakin siap membuat aplikasi yang modern dan berguna.',
                                  style: TextStyle(
                                    color: Colors.white70,
                                    height: 1.5,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 24),
                        SizedBox(
                          width: double.infinity,
                          height: 54,
                          child: ElevatedButton.icon(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.redAccent,
                              foregroundColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(18),
                              ),
                            ),
                            onPressed: authController.logout,
                            icon: const Icon(Icons.logout),
                            label: const Text(
                              'Logout',
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                          ),
                        ),
                      ],
                    );
                  }),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
