import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import '../../../common_widgets/widget_files/CustomButton/customButton.dart';
import '../../../helpers/helper_utilities/AppRoute/AppRoute.dart';
import 'OnboardingController.dart';
import 'OnboardingPage1.dart';
import 'OnboardingPage2.dart';
import 'OnboardingPage3.dart';

class OnboardingHome extends StatefulWidget {
  const OnboardingHome({super.key});

  @override
  State<OnboardingHome> createState() => _OnboardingHomeState();
}

class _OnboardingHomeState extends State<OnboardingHome> {
  @override
  Widget build(BuildContext context) {
    return GetBuilder<OnboardingController>(
      init: OnboardingController(),
      builder: (controller) {
        return Scaffold(
          backgroundColor: Colors.deepPurpleAccent,
          body: Stack(
            children: [
              Column(
                children: [
                  Expanded(
                    child: PageView(
                      controller: controller.controller,
                      children: const [
                        Page1(),
                        Onboardingpage2(),
                        Onboardingpage3(),
                      ],
                    ),
                  ),
                  SizedBox(height: 20.h),
                  SmoothPageIndicator(
                    controller: controller.controller,
                    count: 3,
                    effect: ExpandingDotsEffect(
                      activeDotColor: Colors.grey,
                      dotColor: Colors.indigo,
                      dotHeight: 12,
                      dotWidth: 12,

                    ),
                  ),
                  SizedBox(height: 140.h),
                ],
              ),

///++++++++++ custtom button degine+++++++++++
              Positioned(
                left: 41.w,
                right: 41.w,
                bottom: 40.h,
                child: CustomButton(
                  height: 56.h,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(69),
                    color: const Color(0xff5200FF),
                  ),
                  text: "Next",
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 16.sp,
                    color: Colors.white,
                  ),
                  onTap: () {
                    Get.toNamed(AppRoute.location);
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
