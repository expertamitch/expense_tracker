import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class AddNewCategoryController extends GetxController{

  TextEditingController categoryNameController = TextEditingController();
  TextEditingController newCategoryNameController = TextEditingController();
  final RxString selectedIcon = ''.obs;

  void updateSelectedCategory({required String iconPath, required String categoryName}) {
    selectedIcon.value = iconPath;
    newCategoryNameController.text = categoryName;
  }

}