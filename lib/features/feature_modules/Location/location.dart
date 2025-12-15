import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../common_widgets/widget_files/CustomButton/customButton.dart';
import '../../../constants/constants_definitions/AppImg/app_img.dart';
import '../../../helpers/helper_utilities/AppRoute/AppRoute.dart';
import 'LocationController.dart';

class Location extends StatefulWidget {
  const Location({super.key});

  @override
  State<Location> createState() => _LocationState();
}

class _LocationState extends State<Location> {
  @override
  Widget build(BuildContext context) {
    return GetBuilder<LocationController>(
      builder: (controller) {
        return Scaffold(
          backgroundColor: Colors.deepPurpleAccent,
          appBar: AppBar(backgroundColor: Colors.deepPurpleAccent),
          body: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 5),
                  child: Container(
                    child: Column(
                      children: [
                        /// +++++++++++++text++++++++++++++
                        Text(
                          textAlign: TextAlign.center,
                          "Welcome! Your Smart \nTravel Alarm",
                          style: TextStyle(
                            fontSize: 29.sp,
                            fontWeight: FontWeight.w600,
                            fontStyle: FontStyle.normal,
                            color: Color(0xffFFFFFF),
                          ),
                        ),
                        /// +++++++++++++text++++++++++++++
                        Text(
                          textAlign: TextAlign.center,
                          "Stay on schedule and enjoy every\n moment of your journey.",
                          style: TextStyle(
                            fontSize: 18.sp,
                            fontWeight: FontWeight.w400,
                            fontStyle: FontStyle.normal,
                            color: Color(0xffFFFFFF),
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 63,
                          ),

                          ///+++++++++++ image ++++++++++++++++
                          child: Container(
                            height: 205,
                            width: double.maxFinite,
                            decoration: BoxDecoration(
                              image: DecorationImage(
                                image: AssetImage(AppImages.location),
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: 30),
                        Padding(
                          padding: EdgeInsets.symmetric(vertical: 16),

                          ///++++++++++++ use current location++++++++++++++++++
                          child: CustomButton(
                            height: 56.h,
                            width: double.maxFinite,
                            decoration: BoxDecoration(
                              border: Border.all(color:controller.selectButton == 0
                                  ? Color(0xff5200FF)
                                  : Colors.grey,),
                              borderRadius: BorderRadius.circular(69),
                              color: controller.selectButton == 0
                                  ? Color(0xff5200FF)
                                  : Colors.deepPurpleAccent,
                            ),
                            text: "Use Current Location",
                            style: TextStyle(
                              fontStyle: FontStyle.normal,
                              fontWeight: FontWeight.w700,
                              fontSize: 16.sp,
                              color: controller.selectButton == 0
                                  ? Color(0xffFFFFFF)
                                  : Color(0xffFFFFFF),
                            ),
                            onTap: () {
                              controller.selectButton = 0;
                              controller.update();

                            },
                          ),
                        ),

                        ///+++++++++++++home button++++++++++++++
                        CustomButton(
                          height: 56.h,
                          width: double.maxFinite,
                          decoration: BoxDecoration(
                            border: Border.all(color:controller.selectButton == 1
                                ? Color(0xff5200FF)
                                : Colors.grey,),
                            borderRadius: BorderRadius.circular(69),
                             color: controller.selectButton == 1
                              ? Color(0xff5200FF)
                              : Colors.deepPurpleAccent,
                          ),
                          text: "Home",
                          style: TextStyle(
                            fontStyle: FontStyle.normal,
                            fontWeight: FontWeight.w700,
                            fontSize: 16.sp,
                            color: controller.selectButton == 1
                                ? Color(0xffFFFFFF)
                                : Color(0xffFFFFFF),
                          ),
                          onTap: () {
                            controller.selectButton = 1;
                            controller.update();
                             Get.toNamed(AppRoute.alarmsHome);
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      }
    );
  }
}
