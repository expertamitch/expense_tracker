import 'package:expence_manager/featuers/home/model/expense_item.dart';
import 'package:expence_manager/styling/app_color.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:flutter/material.dart';
import 'package:expence_manager/generated/assets.dart';

class SearchBarController extends GetxController {
  final selectedCategories = <int>[].obs;
  final searchQuery = ''.obs;
  final hasUserInteracted = false.obs;

  RxList<String> searchHistory = <String>[].obs;
  RxBool isSearchFocused = false.obs;

  final titles = [
    "Grocery",
    "Gifts",
    "Bar & Cafe",
    "Health",
    "Commute",
    "Electronics",
    "Laundry",
    "Liquor",
    "Restaurant",
  ];

  final images = [
    Assets.iconsIcSalary,
    Assets.iconsIcGifts,
    Assets.iconsIcBarCafe,
    Assets.iconsIcHealth,
    Assets.iconsIcCommute,
    Assets.iconsIcElectronics,
    Assets.iconsIcLaundry,
    Assets.iconsIcLiquor,
    Assets.iconsIcRestaurant,
  ];

  final allExpenses = <ExpenseItem>[
    ExpenseItem(
      title: "Milk & Veggies",
      icon: Assets.iconsIcSalary,
      amount: 150,
      category: "Grocery",
      color: AppColor.cFFECB3,
      date: "2025-08-07",
    ),
    ExpenseItem(
      title: "Zomato Order",
      icon: Assets.iconsIcRestaurant,
      amount: 300,
      category: "Restaurant",
      color: AppColor.cB2EBF2,
      date: "2025-08-07",
    ),
    ExpenseItem(
      title: "Health Check",
      icon: Assets.iconsIcHealth,
      amount: 550,
      category: "Health",
      color: AppColor.cC5CAE9,
      date: "2025-08-06",
    ),
    ExpenseItem(
      title: "Metro Pass",
      icon: Assets.iconsIcCommute,
      amount: 120,
      category: "Commute",
      color: AppColor.cF8BBD0,
      date: "2025-08-07",
    ),
    ExpenseItem(
      title: "Milk & Veggies",
      icon: Assets.iconsIcSalary,
      amount: 150,
      category: "Grocery",
      color: AppColor.cC8E6C9,
      date: "2025-08-07",
    ),
    ExpenseItem(
      title: "Zomato Order",
      icon: Assets.iconsIcRestaurant,
      amount: 300,
      category: "Restaurant",
      color: AppColor.cFFF9C4,
      date: "2025-08-07",
    ),
    ExpenseItem(
      title: "Health Check",
      icon: Assets.iconsIcHealth,
      amount: 550,
      category: "Health",
      color: AppColor.cFFE0B2,
      date: "2025-08-07",
    ),
    ExpenseItem(
      title: "Metro Pass",
      icon: Assets.iconsIcCommute,
      amount: 120,
      category: "Commute",
      color: AppColor.grey200,
      date: "2025-08-07",
    ),
    ExpenseItem(
      title: "Metro Pass",
      icon: Assets.iconsIcCommute,
      amount: 120,
      category: "Commute",
      color: AppColor.cFFECB3,
      date: "2025-06-02",
    ),
    ExpenseItem(
      title: "Metro Pass",
      icon: Assets.iconsIcCommute,
      amount: 120,
      category: "Commute",
      color: AppColor.cC8E6C9,
      date: "2025-04-07",
    ),
  ];

  void toggleCategory(int index) {
    if (selectedCategories.contains(index)) {
      selectedCategories.remove(index);
    } else {
      selectedCategories.add(index);
    }
    hasUserInteracted.value =
        selectedCategories.isNotEmpty || searchQuery.value.isNotEmpty;
  }

  void onSearch(String value) {
    searchQuery.value = value;
    hasUserInteracted.value = selectedCategories.isNotEmpty || value.isNotEmpty;
  }

  bool isSelected(int index) => selectedCategories.contains(index);

  List<ExpenseItem> get filteredExpenses {
    final selectedTitles = selectedCategories.map((i) => titles[i]).toList();

    return allExpenses.where((item) {
      final matchesCategory =
          selectedTitles.isEmpty || selectedTitles.contains(item.category);
      final matchesSearch =
          searchQuery.value.isEmpty ||
          item.title.toLowerCase().contains(searchQuery.value.toLowerCase());
      return matchesCategory && matchesSearch;
    }).toList();
  }

  Map<String, List<ExpenseItem>> get groupedByDate {
    final Map<String, List<ExpenseItem>> grouped = {};
    for (var item in filteredExpenses) {
      grouped.putIfAbsent(item.date, () => []).add(item);
    }
    return grouped;
  }

  String formatDate(String rawDate) {
    final itemDate = DateTime.parse(rawDate);
    final now = DateTime.now();

    if (_isSameDate(itemDate, now)) {
      return "Today";
    } else if (_isSameDate(itemDate, now.subtract(Duration(days: 1)))) {
      return "Yesterday";
    } else {
      return "${itemDate.day} ${_getMonth(itemDate.month)}";
    }
  }

  bool _isSameDate(DateTime a, DateTime b) {
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }

  String _getMonth(int month) {
    const months = [
      "",
      "Jan",
      "Feb",
      "Mar",
      "Apr",
      "May",
      "Jun",
      "Jul",
      "Aug",
      "Sep",
      "Oct",
      "Nov",
      "Dec",
    ];
    return months[month];
  }
}
