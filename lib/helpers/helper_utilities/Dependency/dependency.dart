import 'package:get/get.dart';

import '../../../features/feature_modules/AlarmsHome/AlarmsController.dart';
import '../../../features/feature_modules/Location/LocationController.dart';
import '../../../features/feature_modules/Onboarding/OnboardingController.dart';


class DependencyInjection extends Bindings{
  @override
  void dependencies() {

    ///================ Auth Controller =================

   // Get.lazyPut(() => SplashScreenController(), fenix: true);
    Get.lazyPut(() => OnboardingController(), fenix: true);
    Get.lazyPut(() => LocationController(), fenix: true);
    Get.lazyPut(() => AlarmsHomeController(), fenix: true);

  }
}