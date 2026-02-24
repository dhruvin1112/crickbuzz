import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../routes/app_routes.dart';
import 'home_screen_controller.dart';

class HomeScreenView extends GetView<HomeScreenController> {
  HomeScreenView({super.key});

  final List<String> category = ["All", "International", "Women", "Domestic"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.teal,
        title: const Text(
          "Series",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
      body: Column(
        children: [
          SizedBox(
            height: 60,
            child: ListView.builder(
              itemCount: category.length,
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.all(10),
              itemBuilder: (context, index) {
                return Obx(() {
                  bool isSelected =
                      controller.selectedCategory.value == category[index];
                  return GestureDetector(
                    onTap: () =>
                        controller.selectedCategory.value = category[index],
                    child: Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: Chip(
                        label: Text(
                          category[index],
                          style: TextStyle(
                            color: isSelected ? Colors.white : Colors.teal,
                          ),
                        ),
                        backgroundColor: isSelected
                            ? Colors.teal
                            : Colors.teal.withValues(alpha: 0.1),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                    ),
                  );
                });
              },
            ),
          ),
          Expanded(
            child: Obx(() {
              if (controller.isLoading.value) {
                return const Center(
                  child: CircularProgressIndicator(color: Colors.teal),
                );
              }
              var list = controller.filteredSeries;
              return ListView.builder(
                itemCount: list.length,
                itemBuilder: (context, index) {
                  return Card(
                    margin: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    child: ListTile(
                      leading: const Icon(
                        Icons.emoji_events,
                        color: Colors.teal,
                      ),
                      title: Text(list[index]["name"]),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () {
                        Get.toNamed(
                          Routes.SERIES_MATCHES,
                          arguments: {
                            'seriesName': list[index]["name"],
                            'matches': list[index]["matches"],
                          },
                        );
                      },
                    ),
                  );
                },
              );
            }),
          ),
        ],
      ),
    );
  }
}
