import 'package:expence_manager/custom_widgets/app_text_form_field.dart';
import 'package:expence_manager/custom_widgets/controller/app_background_controller.dart';
import 'package:expence_manager/custom_widgets/image_view.dart';
import 'package:expence_manager/custom_widgets/sized_box_extension.dart';
import 'package:expence_manager/generated/assets.dart';
import 'package:expence_manager/routes/route_strings.dart';
import 'package:expence_manager/styling/app_color.dart';
import 'package:expence_manager/styling/app_font_anybody.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:expence_manager/custom_widgets/app_text_form_field.dart';
import 'package:expence_manager/custom_widgets/controller/app_background_controller.dart';
import 'package:expence_manager/custom_widgets/image_view.dart';
import 'package:expence_manager/custom_widgets/sized_box_extension.dart';
import 'package:expence_manager/generated/assets.dart';
import 'package:expence_manager/styling/app_color.dart';
import 'package:expence_manager/styling/app_font_anybody.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';


class AppBackground extends StatelessWidget {
  final bool showLogo;
  final bool showTitle;
  final bool showSearch;
  final bool showUserInitial;
  final Widget? rightIcon;
  final String? title;
  final String? userInitial;
  final Widget? body;
  final Widget? backChild;
  final VoidCallback? onSearchTap;
  final bool? onlyBackIconText;
  final bool? abbBarBgColor;
  final EdgeInsets? padding;
  final Widget? floatingActionButton;

  AppBackground({
    super.key,
    this.showLogo = true,
    this.showTitle = true,
    this.showSearch = true,
    this.showUserInitial = true,
    this.rightIcon,
    this.title,
    this.userInitial,
    this.body,
    this.onSearchTap,
    this.onlyBackIconText = false, this.padding,
    this.floatingActionButton, this.backChild, this.abbBarBgColor=false,
  });

  final AppBackgroundController controller = Get.put(AppBackgroundController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: floatingActionButton,
      //floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: abbBarBgColor == true ? AppColor.grey100 : AppColor.white,
        title: onlyBackIconText == true
            ? Row(
          children: [
            GestureDetector(
              onTap: (){
                Get.back();
              },
              child: Container(
                height: 25,
                width: 25,
                alignment: Alignment.center,
                child: ImageView(
                  height: 16,
                  width: 16,
                  path: Assets.iconsIcArrowBack,
                ),
              ),
            ),
            16.widthSizeBox,
            if (backChild != null)
              backChild!
            else
              Text("Add new", style: w400_16a(color: AppColor.grey800)),
          ],
        )
            : Row(
          children: [
            if (showLogo)
              ImageView(
                height: 24,
                width: 24,
                path: Assets.imagesLogo,
              ),
            if (showLogo) 5.widthSizeBox,
            if (showTitle)
              Text(
                title ?? "Kitty",
                style: w700_20a(),
              ),
            const Spacer(),
            if (showSearch)
              IconButton(
                onPressed: (){
                  Get.toNamed(RouteStrings.searchScreen);
                },
                icon: const Icon(Icons.search),
              ),
            if (showUserInitial)
              Container(
                height: 32,
                width: 32,
                alignment: Alignment.center,
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppColor.grey200,
                  borderRadius: BorderRadius.circular(100),
                ),
                child: Text(
                  userInitial ?? "M",
                  style: w500_14a(),
                ),
              )
            else if (rightIcon != null)
              rightIcon!,
          ],
        )
      ),
      body: Padding(
        padding: padding?? EdgeInsets.symmetric(horizontal: 16,vertical: 28),
        child: body ?? const SizedBox(),
      ),
    );
  }
}



/*
class AppBackground extends StatelessWidget {
  final bool showLogo;
  final bool showTitle;
  final bool showSearch;
  final bool showUserInitial;
  final Widget? rightIcon;
  final String? title;
  final String? userInitial;
  final Widget? body;
  final VoidCallback? onSearchTap;
  final bool? onlyBackIconText;
  final EdgeInsets? padding;
  final Widget? floatingActionButton;

  AppBackground({
    super.key,
    this.showLogo = true,
    this.showTitle = true,
    this.showSearch = true,
    this.showUserInitial = true,
    this.rightIcon,
    this.title,
    this.userInitial,
    this.body,
    this.onSearchTap,
    this.onlyBackIconText = false, this.padding,
    this.floatingActionButton,
  });

  final AppBackgroundController controller = Get.put(AppBackgroundController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: floatingActionButton,
      //floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked, // 👈 ADD THIS
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: onlyBackIconText == true ? AppColor.grey100 : AppColor.white,
        title: onlyBackIconText == true
            ? Row(
          children: [
            GestureDetector(
              onTap: (){
                Get.back();
              },
              child: Container(
                height: 25,
                width: 25,
                alignment: Alignment.center,
                child: ImageView(
                  height: 16,
                  width: 16,
                  path: Assets.iconsIcArrowBack,
                ),
              ),
            ),
            16.widthSizeBox,
            Text("Add new",style: w400_16a(color: AppColor.grey800),),
          ],
        )
            : Obx(() {
          return controller.isSearching.value
              ? Row(
            children: [
              GestureDetector(
                onTap: (){
                  controller.stopSearch();
                },
                child: Container(
                  height: 25,
                  width: 25,
                  alignment: Alignment.center,
                  child: ImageView(
                    height: 16,
                    width: 16,
                    path: Assets.iconsIcArrowBack,
                  ),
                ),
              ),
              Expanded(
                  child: TextFormField(

                    controller: controller.searchController,

                    decoration: InputDecoration(
                    hintText: 'Search',
                      border: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      focusedBorder: InputBorder.none,
                      errorBorder: InputBorder.none,
                      disabledBorder: InputBorder.none,


                    ),

                  ),
              ),
            ],
          )
              : Row(
            children: [
              if (showLogo)
                ImageView(
                  height: 24,
                  width: 24,
                  path: Assets.imagesLogo,
                ),
              if (showLogo) 5.widthSizeBox,
              if (showTitle)
                Text(
                  title ?? "Kitty",
                  style: w700_20a(),
                ),
              const Spacer(),
              if (showSearch)
                IconButton(
                  onPressed: controller.startSearch,
                  icon: const Icon(Icons.search),
                ),
              if (showUserInitial)
                Container(
                  height: 32,
                  width: 32,
                  alignment: Alignment.center,
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: AppColor.grey200,
                    borderRadius: BorderRadius.circular(100),
                  ),
                  child: Text(
                    userInitial ?? "M",
                    style: w500_14a(),
                  ),
                )
              else if (rightIcon != null)
                rightIcon!,
            ],
          );
        }),
      ),
      body: Padding(
        padding: padding?? EdgeInsets.symmetric(horizontal: 16,vertical: 28),
        child: body ?? const SizedBox(),
      ),
    );
  }
}*/


