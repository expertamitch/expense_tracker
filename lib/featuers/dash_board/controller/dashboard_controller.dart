import 'package:get/get.dart';

class DashboardController extends GetxController {
  RxInt currentIndex = 1.obs;
  RxBool isSelected = true.obs;

  void changeIndex(int index) {
    currentIndex.value = index;
  }
}
