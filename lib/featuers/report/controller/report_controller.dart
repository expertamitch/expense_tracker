import 'package:expence_manager/generated/assets.dart';
import 'package:expence_manager/styling/app_color.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

import '../../home/model/home_item_model.dart';

import 'package:fl_chart/fl_chart.dart';

import '../model/report_model.dart';

class ReportController extends GetxController {
  Rx<DateTime> selectedDate = DateTime.now().obs;

  final List<ReportModel> homeItems = [

    ReportModel(
      icon: Assets.iconsIcCommute,
      title: 'Transportation',
      amount: '- ₹250',
      color: AppColor.cB2EBF2,
      date: DateTime(2025, 8, 1),
    ),

    ReportModel(
      icon: Assets.iconsIcCommute,
      title: 'Transportation',
      amount: '- ₹250',
      color: AppColor.cB2EBF2,
      date: DateTime(2025, 8, 1),
    ),
    ReportModel(
      icon: Assets.iconsIcHealth,
      title: 'Health',
      amount: '- ₹500',
      color: AppColor.cF8BBD0,
      date: DateTime(2025, 8, 7),
    ),
    ReportModel(
      icon: Assets.iconsIcGrocery,
      title: 'Personal',
      amount: '- ₹375',
      color: AppColor.cC8E6C9,
      date: DateTime(2025, 8, 7),
    ),
    ReportModel(
      icon: Assets.iconsIcGrocery,
      title: 'Personal',
      amount: '- ₹375',
      color: AppColor.cC8E6C9,
      date: DateTime(2025, 8, 7),
    ),   ReportModel(
      icon: Assets.iconsIcGrocery,
      title: 'Personal',
      amount: '- ₹375',
      color: AppColor.cC8E6C9,
      date: DateTime(2025, 8, 7),
    ),   ReportModel(
      icon: Assets.iconsIcGrocery,
      title: 'Personal',
      amount: '- ₹375',
      color: AppColor.cC8E6C9,
      date: DateTime(2025, 8, 7),
    ),
    ReportModel(
      icon: Assets.iconsIcGifts,
      title: 'Gifts',
      amount: '- ₹375',
      color: AppColor.cC8E6C9,
      date: DateTime(2025, 8, 7),
    ),   ReportModel(
      icon: Assets.iconsIcGifts,
      title: 'Gifts',
      amount: '- ₹375',
      color: AppColor.cC8E6C9,
      date: DateTime(2025, 8, 7),
    ),
    ReportModel(
      icon: Assets.iconsIcElectronics,
      title: 'Electronics',
      amount: '- ₹375',
      color: AppColor.cC8E6C9,
      date: DateTime(2025, 8, 7),
    ),
    ReportModel(
      icon: Assets.iconsIcBarCafe,
      title: 'Caffe & bar',
      amount: '- ₹375',
      color: AppColor.cC8E6C9,
      date: DateTime(2025, 8, 7),
    ), ReportModel(
      icon: Assets.iconsIcBarCafe,
      title: 'Caffe & bar',
      amount: '- ₹375',
      color: AppColor.cC8E6C9,
      date: DateTime(2025, 8, 7),
    ), ReportModel(
      icon: Assets.iconsIcBarCafe,
      title: 'Caffe & bar',
      amount: '- ₹375',
      color: AppColor.cC8E6C9,
      date: DateTime(2025, 8, 7),
    ),

  ];
  double _parseAmount(String amount) {

    return double.tryParse(
      amount.replaceAll(RegExp(r'[^0-9\-]'), ''),
    ) ?? 0;
  }
  List<ReportModel> get filteredHomeItems {
    return homeItems.where((item) =>
    item.date.year == selectedDate.value.year &&
        item.date.month == selectedDate.value.month &&
        item.date.day == selectedDate.value.day
    ).toList();
  }
  List<BarChartGroupData> get barChartData {
    final Map<String, double> categoryTotalMap = {};

    for (var item in filteredHomeItems) {
      final amount = _parseAmount(item.amount).abs();
      categoryTotalMap[item.title] = (categoryTotalMap[item.title] ?? 0) + amount;
    }

    final double total = categoryTotalMap.values.fold(0.0, (sum, value) => sum + value);

    final List<String> uniqueTitles = categoryTotalMap.keys.toList();

    return List.generate(uniqueTitles.length, (index) {
      final title = uniqueTitles[index];
      final value = categoryTotalMap[title]!;
      double percentage = total == 0 ? 0 : (value / total) * 100;

      final color = filteredHomeItems.firstWhere((item) => item.title == title).color;

      return BarChartGroupData(
        x: index,
        barRods: [
          BarChartRodData(
            fromY: 0,
            toY: percentage,
            color: color,
            width: 22,
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(4),
              topRight: Radius.circular(4),
            ),
          )
        ],
        showingTooltipIndicators: [0],
      );
    });
  }
  void pickDate() async {
    final DateTime? picked = await showDatePicker(
      context: Get.context!,
      initialDate: selectedDate.value,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
      helpText: "Select a month and date",
    );

    if (picked != null) {
      selectedDate.value = picked;
    }
  }

  String get formattedMonthYear {
    final date = selectedDate.value;
    return "${_monthName(date.month)},${date.day},${date.year}";
  }

  String _monthName(int month) {
    const months = [
      '',
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
    ];
    return months[month];
  }


  List<Map<String, dynamic>> get detailedItemList {
    final Map<String, List<ReportModel>> groupedItems = {};

    // Group items by title
    for (var item in filteredHomeItems) {
      groupedItems.putIfAbsent(item.title, () => []).add(item);
    }

    final double total = filteredHomeItems
        .map((item) => _parseAmount(item.amount).abs())
        .fold(0.0, (sum, value) => sum + value);

    return groupedItems.entries.map((entry) {
      final models = entry.value;
      final firstItem = models.first;
      final categoryAmount = models
          .map((item) => _parseAmount(item.amount).abs())
          .fold(0.0, (sum, value) => sum + value);

      final percentage = total == 0 ? 0 : (categoryAmount / total * 100);

      return {
        'icon': firstItem.icon,
        'title': entry.key,
        'amount': '- ₹${categoryAmount.toStringAsFixed(0)}',
        'color': firstItem.color,
        'percentage': '${percentage.toStringAsFixed(0)}%',
        'subtitle': '${models.length} transactions',
      };
    }).toList();
  }


}



