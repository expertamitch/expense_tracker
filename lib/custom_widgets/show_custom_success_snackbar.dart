import 'package:expence_manager/custom_widgets/sized_box_extension.dart';
import 'package:expence_manager/styling/app_color.dart';
import 'package:expence_manager/styling/app_font_anybody.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

void showCustomSuccessSnackbar(String message) {
  if (Get.isSnackbarOpen) {
    Get.closeCurrentSnackbar();
  }

  Get.rawSnackbar(
    duration: const Duration(minutes: 1),
    snackPosition: SnackPosition.TOP,
    backgroundColor: Colors.transparent,
    margin: const EdgeInsets.only(left: 16,right: 16,top: 60),
    borderRadius: 12,
    padding: EdgeInsets.zero,
    messageText: Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: AppColor.c424242,
        borderRadius: BorderRadius.circular(6),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, 4),
          )
        ],
      ),
      child: Row(
        children: [

          Expanded(
            child: Text(
              message,
              style: w500_14a(color: AppColor.white),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
         12.widthSizeBox,
          GestureDetector(
            onTap: () {
              if (Get.isSnackbarOpen) {
                Get.closeCurrentSnackbar();
              }
            },
            child: const Icon(Icons.close, color: Colors.white),
          )
        ],
      ),
    ),
  );
}
