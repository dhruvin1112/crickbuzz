import 'package:get/get.dart';

import '../../routes/app_routes.dart';

class SplashController extends GetxController{

  void hello(){

    Future.delayed(Duration(seconds: 2),() {
    Get.offAllNamed(Routes.HOME);
    });
  }
}