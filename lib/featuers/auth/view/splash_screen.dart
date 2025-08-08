import 'package:expence_manager/custom_widgets/image_view.dart';
import 'package:expence_manager/custom_widgets/sized_box_extension.dart';
import 'package:expence_manager/featuers/auth/auth_controller/splash_controller.dart';
import 'package:expence_manager/generated/assets.dart';
import 'package:expence_manager/routes/route_strings.dart';
import 'package:expence_manager/styling/app_color.dart';
import 'package:expence_manager/styling/app_font_anybody.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SplashScreen extends StatelessWidget {
  SplashScreen({super.key});

  final SplashController controller = Get.put(SplashController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ImageView(path: Assets.imagesLogo),
            Text("Kitty", style: w700_24a()),
            Obx(
              () => controller.showSubtitle.value
                  ? Padding(
                      padding: EdgeInsets.symmetric(horizontal: 24),
                      child: Column(
                        children: [
                          Text("Create an account", style: w500_20a()),
                          SizedBox(height: 8),
                          Text(
                            "Get started by creating your account to secure your data & manage on multiple devices anytime!",
                            textAlign: TextAlign.center,
                            style: w400_14a(),
                          ),
                          SizedBox(
                            height: 56,
                          ),
                          InkWell(
                            onTap: (){
                              Get.toNamed(RouteStrings.dashboardScreen);
                            },

                            child: Container(
                              padding: EdgeInsets.symmetric(horizontal: 20,vertical: 12),
                              decoration: BoxDecoration(

                                borderRadius: BorderRadius.circular(4),
                                border: Border.all(
                                  color: AppColor.grey400
                                )
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  ImageView(
                                    height: 25,
                                    width: 25,
                                    path:Assets.iconsIcGoogle,
                                  ),
                                  5.widthSizeBox,
                                  Text("Sign up with Google",style: w500_14a(color: AppColor.grey800),)
                                ]
                              ),
                            ),
                          )
                        ],
                      ),
                    )
                  : Text("Your expense manager", style: w400_14a()),
            ),
          ],
        ),
      ),
    );
  }
}
