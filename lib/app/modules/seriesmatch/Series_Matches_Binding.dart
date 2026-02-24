import 'package:get/get.dart';
import 'series_matches_controller.dart';

class SeriesMatchesBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SeriesMatchesController>(() => SeriesMatchesController());
  }
}