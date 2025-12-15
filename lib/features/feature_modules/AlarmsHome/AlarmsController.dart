import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AlarmsHomeController extends GetxController {
  List<bool> alarmSwitches = [false, false, false];
  List<DateTime?> alarmDates = [null, null, null];
  List<TimeOfDay?> alarmTimes = [null, null, null];

  void toggleSwitch(int index, bool val) {
    alarmSwitches[index] = val;
    update();
  }

  void setDate(int index, DateTime date) {
    alarmDates[index] = date;
    update();

  }

  void setTime(int index, TimeOfDay time) {
    alarmTimes[index] = time;
    update();
  }
}

