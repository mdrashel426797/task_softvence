import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../common_widgets/widget_files/CustomText/CustomText.dart';
import '../../../constants/constants_definitions/AppImg/app_img.dart';
import '../../../constants/constants_definitions/AppString/AppStriing.dart';
import '../../../constants/constants_definitions/appcolor/appcolor.dart';
import '../../../helpers/helper_utilities/AppRoute/AppRoute.dart';



class Onboardingpage3 extends StatefulWidget {
  const Onboardingpage3({super.key});

  @override
  State<Onboardingpage3> createState() => _Onboardingpage3State();
}

class _Onboardingpage3State extends State<Onboardingpage3> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:Colors.deepPurpleAccent,
      body: Column(
        children: [
          Container(
            margin:EdgeInsets.symmetric(horizontal:1),
            height:410,
            width: double.maxFinite,
            decoration: BoxDecoration(
              borderRadius:BorderRadius.all(Radius.circular(32.r)),
              /// ++++++++++++++ image ++++++++++++++
              image: DecorationImage(
                image: AssetImage(
                  AppImages.onboarding2,
                ),
                fit: BoxFit.fill,
              ),
            ),
            //============================Skip Button===========
            child:Stack(
              children: [
                ///++++++++++++skip button +++++++++++++
                Positioned(
                  top:70,
                  right: 16,
                  child: TextButton(
                    onPressed: () {
                      Get.toNamed(AppRoute.location);
                    },
                    child: Text(
                      AppStrings.Skip,
                      style: TextStyle(
                        color: AppColor.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height:24.h),
          Padding(
            padding:EdgeInsets.symmetric(horizontal:16),

            /// ++++++++++++text field++++++++++++
            child: CustomText(
              data:AppStrings.seeTheBeauty,
              style: TextStyle(
                fontSize: 22.sp,
                fontWeight: FontWeight.w500,
                fontStyle: FontStyle.normal,
                color: AppColor.white,
              ),
            ),
          ),
          SizedBox(height:24.h),
          Padding(
            padding:EdgeInsets.symmetric(horizontal:16),

            /// ++++++++++++text field++++++++++++

            child: CustomText(
              data: "Travel made simple and exciting—discover places you’ll love and moments you’ll never forget.",
              style: TextStyle(
                fontSize:16.sp,
                fontWeight: FontWeight.w400,
                fontStyle: FontStyle.normal,
                color: AppColor.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
