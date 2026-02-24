import 'package:get/get.dart';

class SeriesMatchesController extends GetxController {
  final String seriesName = Get.arguments['seriesName'];
  final List matches = Get.arguments['matches'];
}