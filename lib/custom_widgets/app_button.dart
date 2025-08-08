
import 'package:expence_manager/styling/app_color.dart';
import 'package:flutter/material.dart';
class AppButton extends StatelessWidget {
  final String title;
  final IconData? icon;
  final double? width;
  final VoidCallback? onTap;
  final Color? backgroundColor;
  final Color? textColor;
  final double? fontSize;
  final FontWeight? fontWeight;
  final bool showShadow;
  final Widget?icons;

  const AppButton({
    super.key,
    required this.title,
    this.icon,
    this.width,
    this.onTap,
    this.backgroundColor,
    this.textColor,
    this.fontSize,
    this.fontWeight,
    this.showShadow = false, this.icons,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: width,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        decoration: BoxDecoration(
          color: backgroundColor ?? AppColor.blue500,
          borderRadius: BorderRadius.circular(44),
          boxShadow: showShadow
              ? [
            BoxShadow(
              color: AppColor.c000000.withOpacity(0.20),
              offset: const Offset(0, 1),
              blurRadius: 8,
              spreadRadius: 0,
            ),
            BoxShadow(
              color: AppColor.c000000.withOpacity(0.12),
              offset: const Offset(0, 3),
              blurRadius: 3,
              spreadRadius: 0,
            ),

            BoxShadow(
              color: AppColor.c000000.withOpacity(0.14),
              offset: const Offset(0, 3),
              blurRadius: 4,
              spreadRadius: 0,
            ),
          ]
              : [],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
           /* if (icons != null) ...[
              Icon(icon, color: textColor ?? AppColor.white, size: 20),
              const SizedBox(width: 8),
            ],*/
            if (icons != null) ...[
              icons!,
              const SizedBox(width: 8),
            ] else if (icon != null) ...[
              Icon(icon, color: textColor ?? AppColor.white, size: 20), // fallback
              const SizedBox(width: 8),
            ],
            Text(
              title,
              style: TextStyle(
                color: textColor ?? AppColor.white,
                fontSize: fontSize ?? 14,
                fontWeight: fontWeight ?? FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}



