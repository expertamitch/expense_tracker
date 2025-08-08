import 'package:expence_manager/custom_widgets/image_view.dart';
import 'package:expence_manager/custom_widgets/sized_box_extension.dart';
import 'package:expence_manager/generated/assets.dart';
import 'package:expence_manager/styling/app_color.dart';
import 'package:expence_manager/styling/app_font_anybody.dart';
import 'package:flutter/material.dart';

class AppListItems extends StatelessWidget {
  Color? containerColor;
  String? icon;
  String? title;
  String? subTitle;
  String? amount;
  String? percentageText;
  final bool showPercentageText;

  AppListItems({
    super.key,
    this.containerColor,
    this.icon,
    this.title,
    this.subTitle,
    this.amount,
    this.percentageText,
    this.showPercentageText = true,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {},
      child: Container(
        alignment: Alignment.center,
        padding: EdgeInsets.symmetric(vertical: 10),
        color: Colors.transparent,
        child: Row(
          children: [
            Container(
              height: 40,
              width: 40,
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: containerColor ?? AppColor.cB2EBF2,
                borderRadius: BorderRadius.circular(100),
              ),
              child: ImageView(
                height: 24,
                width: 24,
                path: icon ?? Assets.iconsIcGrocery,
              ),
            ),
            8.widthSizeBox,
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title ?? 'Grocery', style: w400_14a()),
                Text(
                  subTitle ?? '36 transactions',
                  style: w400_12a(color: AppColor.grey700),
                ),
              ],
            ),
            Spacer(),
            Column(
              crossAxisAlignment: showPercentageText
                  ? CrossAxisAlignment.end
                  : CrossAxisAlignment.start,
              children: [
                Text(
                  amount ?? '- ₹3100',
                  style: w400_14a(color: AppColor.error600),
                ),
                if (showPercentageText)
                  Text(percentageText ?? '32%', style: w400_12a()),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
