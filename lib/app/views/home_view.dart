import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/auth_controller.dart';
import '../routes/app_pages.dart';
import '../widgets/magic_background.dart';
import '../widgets/menu_card.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final authController = Get.find<AuthController>();

    return Scaffold(
      body: MagicBackground(
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(18, 12, 18, 8),
                child: Row(
                  children: [
                    const Icon(
                      Icons.castle,
                      color: Color(0xffD6B85A),
                      size: 30,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Obx(
                        () => Text(
                          'Welcome, ${authController.username.value.isEmpty ? 'Wizard' : authController.username.value}',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                    IconButton(
                      onPressed: authController.logout,
                      icon: const Icon(Icons.logout),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: GridView.count(
                  padding: const EdgeInsets.fromLTRB(26, 28, 26, 26),
                  crossAxisCount: 2,
                  crossAxisSpacing: 20,
                  mainAxisSpacing: 20,
                  childAspectRatio: 0.90,
                  children: [
                    MenuCard(
                      icon: Icons.menu_book,
                      title: 'Spells',
                      subtitle: 'Lihat mantra',
                      onTap: () => Get.toNamed(Routes.spells),
                    ),
                    MenuCard(
                      icon: Icons.shield,
                      title: 'Houses',
                      subtitle: 'Pilih house',
                      onTap: () => Get.toNamed(Routes.houses),
                    ),
                    MenuCard(
                      icon: Icons.person,
                      title: 'Profile',
                      subtitle: 'Lihat profil',
                      onTap: () => Get.toNamed(Routes.profile),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
