import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'SplashScreenController.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<SplashScreenController>(
      init: SplashScreenController(),
      builder: (controller) {
        return Scaffold(
          body: Center(
            child: Text(
              "Softvance Task",
              style: TextStyle(fontSize: 24,fontWeight: FontWeight.bold),
            ),
          ),
        );
      },
    );
  }
}
