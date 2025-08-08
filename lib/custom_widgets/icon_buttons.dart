

import 'package:expence_manager/custom_widgets/image_view.dart';
import 'package:expence_manager/generated/assets.dart';
import 'package:expence_manager/styling/app_color.dart';
import 'package:flutter/material.dart';

class IconButtons extends StatelessWidget {

  const IconButtons({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color:AppColor.cB2EBF2,
        borderRadius: BorderRadius.circular(100),
      ),
      child: ImageView(
        height: 24,
      width: 24,
      path: Assets.iconsIcGrocery,
      ),
    );
  }
}
