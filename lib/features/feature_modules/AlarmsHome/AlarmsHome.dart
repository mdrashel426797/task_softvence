import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';



import '../../../common_widgets/widget_files/customtex_fromfield/CostomFromField.dart';
import 'AlarmsController.dart';

class AlarmsHome extends StatefulWidget {
  const AlarmsHome({super.key});

  @override
  State<AlarmsHome> createState() => _AlarmsHomeState();
}

class _AlarmsHomeState extends State<AlarmsHome> {
  DateTime? dateTime;
  TimeOfDay? timeOfDay;

  Future<void> getDate() async {
    DateTime now = DateTime.now();
    final DateTime? date = await showDatePicker(
      context: context,
      initialDate: now,
      firstDate: DateTime(now.year - 15),
      lastDate: DateTime(now.year + 2),
    );
    setState(() {
      dateTime = date;
    });
  }

  Future<void> getTime() async {
    final TimeOfDay? pickedTime = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );

    if (pickedTime != null) {
      setState(() {
        timeOfDay = pickedTime;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<AlarmsHomeController>(
      builder: (controller) {
        return Scaffold(
          appBar: AppBar(backgroundColor: Colors.deepPurpleAccent),
          backgroundColor: Colors.deepPurpleAccent,
          body: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ///++++++++++++++text++++++++++++
                Text(
                  "Selected Location",
                  style: TextStyle(
                    fontSize: 28.sp,
                    fontWeight: FontWeight.w500,
                    color: Color(0xffFFFFFF),
                  ),
                ),
                SizedBox(height: 12.h),

                /// +++++++++++custom location filed+++++++++++
                CostomFromField(
                  hintText: "Add your location",
                  prefixIcon: Icon(
                    Icons.location_on_outlined,
                    color: Color(0xffFFFFFF),
                  ),
                ),
                SizedBox(height: 24.h),
                ///++++++++++++++text++++++++++++
                Text(
                  "Alarms",
                  style: TextStyle(
                    fontSize: 28.sp,
                    fontWeight: FontWeight.w500,
                    color: Color(0xffFFFFFF),
                  ),
                ),
                SizedBox(height: 24.h),
                //+++++++++++listview+++++++++++++++
                Expanded(
                  child: ListView.separated(
                    itemCount: 3,
                    separatorBuilder: (context, index) =>
                        SizedBox(height: 12.h),
                    itemBuilder: (context, index) {
                      return Container(
                        height: 60.h,
                        width: double.maxFinite,
                        decoration: BoxDecoration(
                          color: Color(0xff201A43),
                          borderRadius: BorderRadius.circular(24),
                        ),
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: 16.w,
                            vertical: 10.w,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                controller.alarmTimes[index] != null
                                    ? "${controller.alarmTimes[index]!.format(context)}"
                                    : "7.00",
                                style: TextStyle(
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.w400,
                                  color: controller.alarmTimes == false
                                      ? Colors.white70
                                      : Color(0xffFFFFFF),
                                ),
                              ),
                              Text(
                                controller.alarmDates[index] != null
                                    ? "Date: ${controller.alarmDates[index]!.month}${controller.alarmDates[index]!.day}${controller.alarmDates[index]!.year}"
                                    : "2-11-2025",
                                style: TextStyle(
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.w400,
                                  color:
                                      controller.alarmSwitches[index] == false
                                      ? Colors.white70
                                      : Color(0xffFFFFFF),
                                ),
                              ),
                              //=========================Switch====================
                              Switch(
                                value: controller.alarmSwitches[index],
                                onChanged: (val) {
                                  controller.toggleSwitch(index, val);
                                },
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
                ///++++++++++Add Button++++++++++++++++++
                Align(
                  alignment: Alignment.bottomRight,
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: 40, horizontal: 20),
                    child: GestureDetector(
                      onTap: () {
                        // ++++++++++++showModalBottomSheet++++++++++++++
                        showModalBottomSheet(
                          context: context,
                          builder: (context) {
                            return Container(
                              height:300.h,
                              width: double.maxFinite,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.only(
                                  topLeft: Radius.circular(20),
                                  topRight: Radius.circular(20),
                                ),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(10),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Text(
                                      "New Alarm",
                                      style: TextStyle(
                                        fontSize: 25.sp,
                                        fontWeight: FontWeight.w400,
                                        color: Color(0xff000000),
                                      ),
                                    ),
                                    SizedBox(height: 30.h),
                                    ElevatedButton(
                                      onPressed: () {
                                        getDate();
                                      },
                                      child: Text("Date"),
                                    ),
                                    SizedBox(height: 30.h),
                                    ElevatedButton(
                                      onPressed: () {
                                        getTime();
                                      },
                                      child: Text("Time"),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        );
                      },
                      child: Container(
                        height: 66.h,
                        width: 66.w,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Color(0xff5200FF),
                        ),
                        child: Icon(
                          Icons.add,
                          size: 40,
                          color: Color(0xffFFFFFF),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
