import 'package:flutter/material.dart';
import 'app_color.dart';
import 'app_font_anybody.dart';

class LightTheme {
  static ThemeData theme() => ThemeData(
    useMaterial3: true,
    scaffoldBackgroundColor: AppColor.white,
    colorScheme: ColorScheme.fromSeed(seedColor: AppColor.primaryColor),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.white,
      hintStyle: w400_16a(color: AppColor.grey700),
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(4),

        borderSide: BorderSide(color: AppColor.grey500),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(4),
        borderSide: BorderSide(color: AppColor.grey500),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(4),
        borderSide: BorderSide(color:AppColor.blue600, width: 2),
      ),
    ),
  );
}


