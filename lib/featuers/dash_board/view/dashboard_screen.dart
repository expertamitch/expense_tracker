import 'package:expence_manager/custom_widgets/image_view.dart';
import 'package:expence_manager/featuers/auth/view/splash_screen.dart';
import 'package:expence_manager/featuers/dash_board/controller/dashboard_controller.dart';
import 'package:expence_manager/featuers/home/view/home_screen.dart';
import 'package:expence_manager/featuers/report/view/report_screen.dart';
import 'package:expence_manager/featuers/setting/view/setting_screen.dart';
import 'package:expence_manager/generated/assets.dart';
import 'package:expence_manager/routes/route_strings.dart';
import 'package:expence_manager/styling/app_color.dart';
import 'package:expence_manager/styling/app_font_anybody.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DashboardScreen extends StatelessWidget {
  DashboardScreen({super.key});

  final DashboardController controller = Get.put(DashboardController());

  final List<Widget> pages = [
   ReportScreen(),
    HomeScreen(),
    SettingScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Obx(
          () => Scaffold(
        body: pages[controller.currentIndex.value],
        bottomNavigationBar: Container(
          decoration:  BoxDecoration(
            color: AppColor.white,
            border: Border(
              top: BorderSide(color: AppColor.grey200
                  , width: 1),
            ),
          ),
          child: BottomNavigationBar(
            backgroundColor: AppColor.white,

            currentIndex: controller.currentIndex.value,
            onTap: controller.changeIndex,
            selectedItemColor:  AppColor.grey800,
            unselectedItemColor: AppColor.grey800,
            selectedLabelStyle: w600_12a(),
            unselectedLabelStyle: w600_12a(color: AppColor.grey100),

            items: [
              BottomNavigationBarItem(
                backgroundColor: AppColor.white,
                icon: ImageView(
                  path: controller.currentIndex.value == 0
                      ? Assets.iconsIcFillReport
                      : Assets.iconsIcReports,
                ),
                label: 'Report',
              ),
              BottomNavigationBarItem(
                icon: ImageView(
                  path: controller.currentIndex.value == 1

                      ? Assets.iconsIcFillHome
                      : Assets.iconsIcHome,

                ),
                label: 'Home',
              ),
              BottomNavigationBarItem(
                icon: ImageView(
                  path: controller.currentIndex.value == 2
                      ? Assets.iconsIcFillSetting
                      : Assets.iconsIcSettingsDash,
                ),
                label: 'Settings',
              ),
            ],
          ),
        ),
      ),
    );
  }
}



