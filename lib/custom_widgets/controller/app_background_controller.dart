
import 'package:get/get.dart';
import 'package:flutter/material.dart';

class AppBackgroundController extends GetxController {
  final RxBool isSearching = false.obs;
  final TextEditingController searchController = TextEditingController();

  void startSearch() {
    isSearching.value = true;
  }

  void stopSearch() {
    isSearching.value = false;
    searchController.clear();
  }

  void onSearchChanged(String value) {
    print('Search text: $value');
  }
}
