import 'package:get/get.dart';
import '../../../helpers/helper_utilities/AppRoute/AppRoute.dart';

class SplashScreenController extends GetxController {
  @override
  void onInit() {
    super.onInit();
    navigate();
  }

  navigate() async {
    await Future.delayed(const Duration(seconds: 3));
    Get.offNamed(AppRoute.onboardingHome); // ✅ Splash → Onboarding
  }
}
