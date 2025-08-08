import 'package:expence_manager/custom_widgets/image_view.dart';
import 'package:expence_manager/custom_widgets/sized_box_extension.dart';
import 'package:expence_manager/generated/assets.dart';
import 'package:expence_manager/routes/route_strings.dart';
import 'package:expence_manager/styling/app_color.dart';
import 'package:expence_manager/styling/app_font_anybody.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

class SettingScreen extends StatelessWidget {
  const SettingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Container(
            color: AppColor.grey200,

            padding: EdgeInsets.only(top: 50, left: 16, right: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Settings", style: w700_20a(color: AppColor.grey800)),

                28.heightSizeBox,
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Container(
                      height: 48,
                      width: 48,
                      alignment: Alignment.center,
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: AppColor.white,
                        borderRadius: BorderRadius.circular(100),
                      ),
                      child: Text(
                        "M",
                        style: w500_20a(color: AppColor.grey800),
                      ),
                    ),
                    12.widthSizeBox,
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Amit Kumar",
                          style: w400_16a(color: AppColor.primaryColor),
                        ),
                        Text(
                          "john.doe@gmail.com",
                          style: w400_12a(color: AppColor.grey800),
                        ),
                      ],
                    ),
                  ],
                ),
                28.heightSizeBox,
              ],
            ),
          ),
          15.heightSizeBox,
          settingRow(
            icon: Assets.iconsIcCategory,
            title: "Manage categories",
            onTap: () {
              Get.toNamed(RouteStrings.manageCategoriesScreen);
            },
          ),
          settingRow(
            icon: Assets.iconsIcPdf,
            title: "Export to PDF",
            onTap: () {},
          ),
          settingRow(
            icon: Assets.iconsIcSalary,
            title: "Choose currency",
            onTap: () {},
          ),
          settingRow(
            icon: Assets.iconsIcLanguage,
            title: "Choose language",
            onTap: () {},
          ),
          settingRow(
            icon: Assets.iconsIcFaq,
            title: "Frequently asked questions",
            onTap: () {},
          ),
          settingRow(
            icon: Assets.iconsIcLogout,
            title: "Logout",
            onTap: () {
              Get.offAllNamed(RouteStrings.splashScreen);
            },
          ),
        ],
      ),
    );
  }

  settingRow({String? title, String? icon, VoidCallback? onTap}) {
    return InkWell(
      onTap: onTap,
      child: Container(
        alignment: Alignment.center,
        padding: EdgeInsets.symmetric(vertical: 14, horizontal: 16),
        color: Colors.transparent,
        child: Row(
          children: [
            ImageView(
              height: 24,
              width: 24,
              path: icon ?? Assets.iconsIcGrocery,
            ),
            8.widthSizeBox,
            Text(
              title ?? 'Grocery',
              style: w400_14a(color: AppColor.primaryColor),
            ),
            Spacer(),
            ImageView(
              height: 12,
              width: 8,
              path: Assets.iconsIcRightArrow,
              color: AppColor.grey600,
            ),
          ],
        ),
      ),
    );
  }
}
