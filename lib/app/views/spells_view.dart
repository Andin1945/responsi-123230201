import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/favorite_controller.dart';
import '../controllers/spell_controller.dart';
import '../routes/app_pages.dart';
import '../widgets/magic_background.dart';

class SpellsView extends StatelessWidget {
  const SpellsView({super.key});

  @override
  Widget build(BuildContext context) {
    final spellController = Get.put(SpellController());
    final favoriteController = Get.find<FavoriteController>();

    return Scaffold(
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: const Color(0xffD6B85A),
        foregroundColor: Colors.black,
        onPressed: () => Get.toNamed(Routes.favorites),
        icon: const Icon(Icons.favorite),
        label: const Text('Favorite'),
      ),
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
                    const Icon(Icons.menu_book, color: Color(0xffD6B85A)),
                    const SizedBox(width: 10),
                    const Expanded(
                      child: Text(
                        'Harry Potter Spells',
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
                child: Obx(() {
                  if (spellController.isLoading.value) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  return ListView.builder(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 90),
                    itemCount: spellController.spells.length,
                    itemBuilder: (context, index) {
                      final spell = spellController.spells[index];

                      return Card(
                        margin: const EdgeInsets.only(bottom: 14),
                        child: ListTile(
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 10,
                          ),
                          leading: Container(
                            width: 46,
                            height: 46,
                            decoration: BoxDecoration(
                              color: const Color(0xff2D2446),
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: const Icon(
                              Icons.bolt,
                              color: Color(0xffD6B85A),
                            ),
                          ),
                          title: Text(
                            spell.name,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          subtitle: Text(
                            spell.use,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(color: Colors.white60),
                          ),
                          trailing: Obx(() {
                            final isFav = favoriteController.favorites
                                .any((item) => item.name == spell.name);

                            return IconButton(
                              onPressed: () {
                                favoriteController.toggleFavorite(spell);
                              },
                              icon: Icon(
                                isFav ? Icons.favorite : Icons.favorite_border,
                                color: isFav ? Colors.redAccent : Colors.white54,
                              ),
                            );
                          }),
                        ),
                      );
                    },
                  );
                }),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
