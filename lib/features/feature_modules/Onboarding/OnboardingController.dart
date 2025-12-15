import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class OnboardingController extends GetxController {
  final PageController controller = PageController(initialPage: 0);
  int page = 0;
  Timer? timer;
//+++++++++++++++auto scroll+++++++++++++++++
  @override
  void onInit() {
    super.onInit();

    timer = Timer.periodic(const Duration(seconds: 3), (timer) {
      page++;
      if (page > 2) page =0;

      controller.animateToPage(
        page,
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    });
  }

  @override
  void onClose() {
    timer?.cancel();
    controller.dispose();
    super.onClose();
  }
}
