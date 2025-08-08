import 'package:expence_manager/custom_widgets/app_background.dart';
import 'package:expence_manager/custom_widgets/app_button.dart';
import 'package:expence_manager/custom_widgets/image_view.dart';
import 'package:expence_manager/custom_widgets/sized_box_extension.dart';
import 'package:expence_manager/generated/assets.dart';
import 'package:expence_manager/routes/route_strings.dart';
import 'package:expence_manager/styling/app_font_anybody.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../../styling/app_color.dart';

class ManageCategoriesScreen extends StatelessWidget {
  const ManageCategoriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBackground(
      floatingActionButton: Padding(
        padding:  EdgeInsets.only(bottom: 0,right:Get.width/4 ),
        child: AppButton(

          title: "Add new category",

          onTap: () {
            Get.toNamed(RouteStrings.addNewCategoryScreen);
          },
          backgroundColor: AppColor.blue500,
          textColor: AppColor.white,
          showShadow: true,
        ),
      ),
      padding: EdgeInsets.zero,
      onlyBackIconText: true,
      abbBarBgColor: true,
      body: ListView.builder(
        padding: EdgeInsets.only(top: 8),
        itemCount: 6,
        itemBuilder: (context, index) {
          List colors = [
            AppColor.cC8E6C9,
            AppColor.cFFECB3,
            AppColor.cFFCDD2,
            AppColor.cE1BEE7,
            AppColor.cB2EBF2,
            AppColor.cF8BBD0,
          ];
          List titles = [
            "Groceries",
            "Bar & Cafe",
            "Electronics",
            "Gifts",
            "Transportation",
            "Health",
          ];
          List icons = [
            Assets.iconsIcGrocery,
            Assets.iconsIcBarCafe,
            Assets.iconsIcElectronics,
            Assets.iconsIcGifts,

            Assets.iconsIcCommute,
            Assets.iconsIcHealth,
          ];

          return categoryListRow(
            title: titles[index],
            icon: icons[index],
            color: colors[index],
            dotOnTap: () {},
            editOnTap: () {},
          );
        },
      ),
    );
  }

  categoryListRow({
    String? title,
    String? icon,
    VoidCallback? editOnTap,
    VoidCallback? dotOnTap,
    Color? color,
  }) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          16.widthSizeBox,
          Container(
            height: 32,
            width: 32,
            padding: EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color ?? AppColor.cB2EBF2,
              borderRadius: BorderRadius.circular(100),
            ),
            child: ImageView(
              height: 19,
              width: 19,
              path: icon ?? Assets.iconsIcGrocery,
            ),
          ),

          15.widthSizeBox,
          Text(title ?? '', style: w400_12a(color: AppColor.c000000)),
          Spacer(),
          InkWell(
            onTap: editOnTap,

            child: Container(
              padding: EdgeInsets.only(right: 2, top: 12, bottom: 12, left: 16),

              child: Text("Edit", style: w500_14a(color: AppColor.blue600)),
            ),
          ),

          InkWell(
            onTap: dotOnTap,
            child: Container(
              padding: EdgeInsets.only(
                right: 20,
                top: 12,
                bottom: 12,
                left: 16,
              ),

              child: ImageView(
                height: 16,
                width: 10,
                path: Assets.iconsIcThreeDots,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
