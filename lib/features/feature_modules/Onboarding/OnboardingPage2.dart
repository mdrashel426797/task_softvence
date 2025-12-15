import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';


import '../../../common_widgets/widget_files/CustomText/CustomText.dart';
import '../../../constants/constants_definitions/AppImg/app_img.dart';
import '../../../constants/constants_definitions/AppString/AppStriing.dart';
import '../../../helpers/helper_utilities/AppRoute/AppRoute.dart';



class Onboardingpage2 extends StatefulWidget {
  const Onboardingpage2({super.key});

  @override
  State<Onboardingpage2> createState() => _Onboardingpage2State();
}

class _Onboardingpage2State extends State<Onboardingpage2> {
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
              ///+++++++++++++ image ++++++++++++
              image: DecorationImage(
                image: AssetImage(
                  AppImages.onboarding3,
                ),
                fit: BoxFit.fill,
              ),
            ),
            //============================Skip Button===========
            child:Stack(
              children: [
                Positioned(
                  top:70,
                  right: 16,
                  ///++++++++++ skip  button ++++++++++++
                  child: TextButton(
                    onPressed: () {
                      Get.toNamed(AppRoute.location);
                    },
                    child: Text(
                      AppStrings.Skip,
                      style: TextStyle(
                        color: Color(0xffFFFFFF),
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
            ///++++++++++custom text +++++++++++++
            child: CustomText(
              data: AppStrings.exploreNewHorizons,
              style: TextStyle(
                fontSize: 20.sp,
                fontWeight: FontWeight.w500,
                fontStyle: FontStyle.normal,
                color: Color(0xffFFFFFF),
              ),
            ),
          ),
          SizedBox(height:24.h),
          Padding(
            padding:EdgeInsets.symmetric(horizontal:16),

            /// ++++++++++++custom text ++++++++++++
            child: CustomText(
              data: "Every trip holds a story waiting to be lived. Let us guide you to experiences that inspire, connect, and last a lifetime.",
              style: TextStyle(
                fontSize:16.sp,
                fontWeight: FontWeight.w400,
                fontStyle: FontStyle.normal,
                color: Color(0xffFFFFFF),
              ),
            ),
          ) ,
        ],
      ),
    );
  }
}
