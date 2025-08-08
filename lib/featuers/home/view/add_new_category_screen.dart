import 'package:dotted_decoration/dotted_decoration.dart';
import 'package:expence_manager/custom_widgets/app_background.dart';
import 'package:expence_manager/custom_widgets/app_button.dart';
import 'package:expence_manager/custom_widgets/app_text_form_field.dart';
import 'package:expence_manager/custom_widgets/image_view.dart';
import 'package:expence_manager/custom_widgets/show_custom_success_snackbar.dart';
import 'package:expence_manager/custom_widgets/sized_box_extension.dart';
import 'package:expence_manager/featuers/home/controller/add_new_category_controller.dart';
import 'package:expence_manager/generated/assets.dart';
import 'package:expence_manager/routes/route_strings.dart';
import 'package:expence_manager/styling/app_color.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
class AddNewCategoryScreen extends StatelessWidget {
  AddNewCategoryController controller =
      Get.isRegistered<AddNewCategoryController>()
      ? Get.find<AddNewCategoryController>()
      : Get.put(AddNewCategoryController());

  @override
  Widget build(BuildContext context) {
    final isKeyboardOpen = MediaQuery.of(context).viewInsets.bottom > 0;

    return AppBackground(
      abbBarBgColor: true,
      floatingActionButton: isKeyboardOpen
          ? const SizedBox()
          : Padding(
              padding: EdgeInsets.only(left: 32),
              child: AppButton(
                width: Get.width,
                title: "Add new category",
                onTap: () {
                  Get.offAllNamed(RouteStrings.dashboardScreen);
                  Future.delayed(Duration(milliseconds: 200), () {
                    showCustomSuccessSnackbar("New category added successfully! ");
                  });
                  FocusScope.of(context).unfocus();

                },
                backgroundColor: AppColor.blue500,
                textColor: AppColor.white,
                showShadow: false,
              ),
            ),
      onlyBackIconText: true,
      body: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          GestureDetector(
            onTap: (){
              bottomSheet();
            },
            child: Container(
              margin: EdgeInsets.only(top: 7),
              padding: EdgeInsets.all(15),
                    width: 58,
                    height: 58,
                    decoration: DottedDecoration(
            shape: Shape.circle,
            color: Colors.grey,
            strokeWidth: 1.5,
            dash: [4, 3],
                    ),
              child: Obx(() {
                return ImageView(
                  height: 24,
                  width: 24,
                  path: controller.selectedIcon.value.isEmpty
                      ? Assets.iconsIcAddGrey
                      : controller.selectedIcon.value,
                );
              }),
                   /* child:ImageView(
            height: 24,
            width: 24,
            path: Assets.iconsIcAddGrey,
                    ),*/


            ),
          ),
          10.widthSizeBox,
          Expanded(
            child: AppTextFormField(
              hintText: "Category name",
              labelText: "Category name",
              readOnly: true,

              controller: controller.newCategoryNameController,
              onTap: () {

              },
            ),
          ),
        ],
      ),
    );
  }

  Future bottomSheet() {
    return showModalBottomSheet(
      context: Get.context!,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (BuildContext context) {
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            8.heightSizeBox,
            Container(
              height: 4,
              width: 20,
              decoration: BoxDecoration(
                color: AppColor.grey400,
                borderRadius: BorderRadius.circular(100),
              ),
            ),
            16.heightSizeBox,
            const Text(
              "Choose Category icon",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            15.heightSizeBox,

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: GridView.count(
                    //padding: EdgeInsets.zero,
                    physics: const NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    crossAxisCount: 4,
                    mainAxisSpacing: 12,
                    crossAxisSpacing: 12,
                    childAspectRatio: 1,
                    children: List.generate(19, (index) {
                      final titles = [
                        "Grocery",
                        "Gifts",
                        "Bar & Cafe",
                        "Health",
                        "Commute",
                        "Electronics",
                        "Laundry",
                        "Liquor",
                        "Restaurant",
                      ];
                      final colors = [
                        AppColor.cC8E6C9,
                        AppColor.cFFECB3,
                        AppColor.cFFCDD2,
                        AppColor.cE1BEE7,
                        AppColor.cB3E5FC,
                        AppColor.cBBDEFB,
                        AppColor.cDCEDC8,
                        AppColor.cD7CCC8,
                        AppColor.cB39DDB,
                        AppColor.cC8E6C9,
                        AppColor.cCFD8DC,
                        AppColor.cFFCCBC,
                        AppColor.cF8BBD0,
                        AppColor.cB2EBF2,
                        AppColor.cC5CAE9,
                        AppColor.cE6EE9C,
                        AppColor.cFFECB3,
                        AppColor.cFFE0B2,
                        AppColor.cFFF9C4,


                      ];
                      final images = [
                        Assets.iconsIcGrocery,
                        Assets.iconsIcBarCafe,
                        Assets.iconsIcElectronics,
                        Assets.iconsIcGifts,
                        Assets.iconsIcLaundry,

                        Assets.iconsIcCelebration,
                        Assets.iconsIcLiquor,
                        Assets.iconsIcFule,
                        Assets.iconsIcSetting,
                        Assets.iconsIcCap,
                        Assets.iconsIcYoga,
                        Assets.iconsIcSalary,
                        Assets.iconsIcHealth,
                        Assets.iconsIcCommute,
                        Assets.iconsIcRestaurant,
                        Assets.iconsIcFootball,
                        Assets.iconsIcSavings,
                        Assets.iconsIcInterest,
                        Assets.iconsIcWages,
                      ];
                      return bottomSheetItems(
                        image: images[index],
                       // title: titles[index],
                        color: colors[index],
                      );
                    }),
                  ),
                ),


          ],
        );
      },
    );
  }

  bottomSheetItems({String? image, String? title, Color? color}) {
    return InkWell(
      onTap: () {
        controller.updateSelectedCategory(
          iconPath: image ?? '',
          categoryName: title ?? '',
        );
        Get.back();
     /*   controller.categoryNameController.text = title ?? '';
        Get.back();*/
      },
      child: Column(
        children: [
          Container(
            height: 40,
            width: 40,
            padding: EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: color ?? AppColor.cB2EBF2,
              borderRadius: BorderRadius.circular(100),
            ),
            child: ImageView(height: 24, width: 24, path: image),
          ),
          3.heightSizeBox,
         // Text(title ?? "", style: w400_12a(color: AppColor.grey800)),
        ],
      ),
    );
  }


}
