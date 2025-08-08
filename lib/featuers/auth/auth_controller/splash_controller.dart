import 'package:get/get.dart';

class SplashController extends GetxController {
  RxBool showSubtitle = false.obs;

  @override
  void onInit() {
    super.onInit();
    Future.delayed(const Duration(seconds: 3), () {
      showSubtitle.value = true;
    });
  }
}
