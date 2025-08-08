import 'package:expence_manager/generated/assets.dart';
import 'package:expence_manager/styling/app_color.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
class ChooseCategoryController extends GetxController {
  final TextEditingController categoryController = TextEditingController(text: 'Income');
  final TextEditingController categoryNameController = TextEditingController();
  final TextEditingController newCategoryNameController = TextEditingController();
  final GlobalKey categoryFieldKey = GlobalKey();

  RxString selectedType = 'Income'.obs;

  Future<void> showCategoryPopupMenu() async {
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final renderBox = categoryFieldKey.currentContext?.findRenderObject();
      if (renderBox is! RenderBox) return;

      final Offset offset = renderBox.localToGlobal(Offset.zero);
      final Size size = renderBox.size;

      final selected = await showMenu<String>(
        context: Get.context!,
        color: Colors.white,
        position: RelativeRect.fromLTRB(0, offset.dy + size.height, 0, 0),
        items: [
          PopupMenuItem(
            value: 'Income',
            padding: EdgeInsets.zero,
            child: Container(
              padding: EdgeInsets.only(left: 20),
              width: Get.width,
              child: Text('Income'),
            ),
          ),
          PopupMenuItem(
            value: 'Expense',
            padding: EdgeInsets.zero,
            child: Container(
              padding: EdgeInsets.only(left: 20),
              width: Get.width,
              child: Text('Expense'),
            ),
          ),
        ],
      );

      if (selected != null) {
        categoryController.text = selected;
        selectedType.value = selected;
      }
    });
  }

  List<Map<String, dynamic>> incomeCategories = [
    {'title': 'Salary', 'image': Assets.iconsIcSalary, 'color': AppColor.cFFCCBC},
    {'title': 'Gifts', 'image': Assets.iconsIcGifts, 'color': AppColor.cE1BEE7},
    {'title': 'Wages', 'image': Assets.iconsIcWages, 'color': AppColor.cFFF9C4},
    {'title': 'Bonus', 'image': Assets.iconsIcHealth, 'color': AppColor.cFFE0B2},
    {'title': 'Rent', 'image': Assets.iconsIcCommute, 'color': AppColor.cC5CAE9},
    {'title': 'Food', 'image': Assets.iconsIcRestaurant, 'color': AppColor.cC8E6C9},
  ];

  List<Map<String, dynamic>> expenseCategories = [
    {'title': 'Grocery', 'image': Assets.iconsIcSalary, 'color': AppColor.cC8E6C9},
    {'title': 'Gifts', 'image': Assets.iconsIcGifts, 'color': AppColor.cE1BEE7},
    {'title': 'Bar & Cafe', 'image': Assets.iconsIcBarCafe, 'color': AppColor.cFFF9C4},
    {'title': 'Health', 'image': Assets.iconsIcHealth, 'color': AppColor.cF8BBD0},
    {'title': 'Commute', 'image': Assets.iconsIcCommute, 'color': AppColor.cB2EBF2},
    {'title': 'Electronics', 'image': Assets.iconsIcElectronics, 'color': AppColor.cFFCDD2},
    {'title': 'Laundry', 'image': Assets.iconsIcLaundry, 'color': AppColor.cB3E5FC},
    {'title': 'Liquor', 'image': Assets.iconsIcLiquor, 'color': AppColor.cDCEDC8},
    {'title': 'Restaurant', 'image': Assets.iconsIcRestaurant, 'color': AppColor.cC5CAE9},
  ];

}


/*
class ChooseCategoryController extends GetxController {
  final TextEditingController categoryController = TextEditingController();
  final TextEditingController categoryNameController = TextEditingController();
  final TextEditingController newCategoryNameController = TextEditingController();
  final GlobalKey categoryFieldKey = GlobalKey();

  RxString selectedType = ''.obs;

  Future<void> showCategoryPopupMenu() async {
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final renderBox = categoryFieldKey.currentContext?.findRenderObject();
      if (renderBox is! RenderBox) return;

      final Offset offset = renderBox.localToGlobal(Offset.zero);
      final Size size = renderBox.size;

      final selected = await showMenu<String>(
        context: Get.context!,
        color: Colors.white,
        position: RelativeRect.fromLTRB(0, offset.dy + size.height, 0, 0),
        items: [
          PopupMenuItem(
            value: 'Income',
            padding: EdgeInsets.zero,
            child: Container(
              padding: EdgeInsets.only(left: 20),
              width: Get.width,
              child: Text('Income'),
            ),
          ),
          PopupMenuItem(
            value: 'Expense',
            padding: EdgeInsets.zero,
            child:Container (
              padding: EdgeInsets.only(left: 20),
              width: Get.width,
              child: Text('Expense'),
            ),
          ),
        ],
      );

      if (selected != null) {
        categoryController.text = selected;
        selectedType.value = selected;
      }
    });
  }
}
*/
