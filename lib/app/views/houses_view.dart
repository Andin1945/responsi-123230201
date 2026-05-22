import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/house_controller.dart';
import '../widgets/magic_background.dart';

class HousesView extends StatelessWidget {
  const HousesView({super.key});

  @override
  Widget build(BuildContext context) {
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
                    const Icon(Icons.shield, color: Color(0xffD6B85A)),
                    const SizedBox(width: 10),
                    const Expanded(
                      child: Text(
                        'Harry Potter Houses',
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
                  if (houseController.isLoading.value) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  return ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: houseController.houses.length,
                    itemBuilder: (context, index) {
                      final house = houseController.houses[index];

                      return Obx(() {
                        final selected =
                            houseController.selectedHouse.value == house.house;

                        return Card(
                          margin: const EdgeInsets.only(bottom: 14),
                          child: ListTile(
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 10,
                            ),
                            leading: Text(
                              house.emoji,
                              style: const TextStyle(fontSize: 34),
                            ),
                            title: Text(
                              house.house,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            subtitle: Text(
                              'Founder: ${house.founder}',
                              style: const TextStyle(color: Colors.white60),
                            ),
                            trailing: Icon(
                              selected
                                  ? Icons.check_circle
                                  : Icons.radio_button_unchecked,
                              color: selected
                                  ? Colors.greenAccent
                                  : Colors.white38,
                            ),
                            onTap: () {
                              houseController.selectHouse(house);
                            },
                          ),
                        );
                      });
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
