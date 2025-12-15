import 'package:get/get.dart';

import '../../../features/feature_modules/AlarmsHome/AlarmsHome.dart';
import '../../../features/feature_modules/Location/location.dart';
import '../../../features/feature_modules/Onboarding/OnboardingHome.dart';
import '../../../features/feature_modules/SplashScreen/SplashScreen.dart';


class AppRoute{

 static const String splashScreen = "/splashScreen";
  static const String onboardingHome = "/onboardingHome";
  static const String location = "/location";
  static const String alarmsHome = "/alarmsHome";


  static List<GetPage>routes=[
    GetPage(name: splashScreen, page: () => SplashScreen()),
    GetPage(name: onboardingHome, page: () => OnboardingHome()),
    GetPage(name: location, page: () => Location()),
    GetPage(name: alarmsHome, page: () => AlarmsHome()),
];
}