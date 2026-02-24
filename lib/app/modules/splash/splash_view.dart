import 'package:crickbuzz/app/modules/splash/splash_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SplashView extends GetView<SplashController> {
  @override
  Widget build(BuildContext context) {
    controller.hello();
    return Scaffold(
      body: SizedBox.expand(
        child: Image.asset("assets/images/c1.png", fit: BoxFit.fill),
      ),
    );
  }
}
