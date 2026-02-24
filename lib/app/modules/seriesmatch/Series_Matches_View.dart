import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../routes/app_routes.dart';
import 'series_matches_controller.dart';
import '../../routes/app_pages.dart';

class SeriesMatchesView extends GetView<SeriesMatchesController> {
  const SeriesMatchesView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.teal,
        title: Text(
          controller.seriesName,
          style: const TextStyle(color: Colors.white, fontSize: 16),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: ListView.builder(
        itemCount: controller.matches.length,
        padding: const EdgeInsets.all(10),
        itemBuilder: (context, index) {
          final match = controller.matches[index];
          return Card(
            child: ListTile(
              title: Text(
                "${match.team1} vs ${match.team2}",
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    match.status,
                    style: const TextStyle(color: Colors.teal),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    "Score: ${match.team1Score} | ${match.team2Score}",
                    style: const TextStyle(fontSize: 12),
                  ),
                ],
              ),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => Get.toNamed(Routes.MATCH_DETAIL, arguments: match),
            ),
          );
        },
      ),
    );
  }
}
