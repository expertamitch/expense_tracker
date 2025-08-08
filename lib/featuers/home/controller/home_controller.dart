import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeController extends GetxController {
  RxBool isKeyboardOpen = false.obs;

  Rx<DateTime> selectedDate = DateTime.now().obs;

  void pickDate() async {
    final DateTime? picked = await showDatePicker(
      context: Get.context!,
      initialDate: selectedDate.value.year == 9999 ? DateTime.now() : selectedDate.value,
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
      helpText: "Select a date",

    );

    if (picked != null) {
      selectedDate.value = picked;
    }
  }
  @override
  void onInit() {
    selectedDate.value = DateTime.now();
    super.onInit();
  }
  bool get isDateFilterActive => selectedDate.value.year != 9999;

  void clearDateFilter() {
    selectedDate.value = DateTime(9999);
  }
  String get formattedMonthYear {
    final date = selectedDate.value;
    if (date.year == 9999) {
      final now = DateTime.now();
      return "${_monthName(now.month)},${now.day},${now.year}";
    } else {
      return "${_monthName(date.month)},${date.day},${date.year}";
    }
  }

  String _monthName(int month) {
    const months = [
      '',
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    return months[month];
  }
}
