import 'package:expence_manager/custom_widgets/app_background.dart';
import 'package:expence_manager/custom_widgets/app_button.dart';
import 'package:expence_manager/custom_widgets/app_text_form_field.dart';
import 'package:expence_manager/custom_widgets/image_view.dart';
import 'package:expence_manager/custom_widgets/sized_box_extension.dart';
import 'package:expence_manager/generated/assets.dart';
import 'package:expence_manager/routes/route_strings.dart';
import 'package:expence_manager/styling/app_color.dart';
import 'package:expence_manager/styling/app_font_anybody.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../controller/choose_category_controller.dart';

class ChooseCategory extends StatelessWidget {
  final ChooseCategoryController controller = Get.isRegistered<ChooseCategoryController>()
      ? Get.find<ChooseCategoryController>()
      : Get.put(ChooseCategoryController());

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
                title: "Add an income",

                onTap: () {
                  FocusScope.of(context).unfocus();
                },
                backgroundColor: AppColor.blue500,
                textColor: AppColor.white,
                showShadow: false,
              ),
            ),
      onlyBackIconText: true,
      body: Column(
        children: [
          AppTextFormField(
            key: controller.categoryFieldKey,
            hintText: "Income",
            labelText: "Income",
            suffixIcon: const Icon(Icons.arrow_drop_down),
            readOnly: true,
            controller: controller.categoryController,

            onTap: () {
             controller.showCategoryPopupMenu();
            },
          ),

          24.heightSizeBox,
          AppTextFormField(
            hintText: "Category name",
            labelText: "Category name",
            readOnly: true,

            controller:controller.categoryNameController ,
            onTap: () {
              bottomSheet();
            },
          ),
          24.heightSizeBox,
          AppTextFormField(hintText: "Enter amount", labelText: "Enter amount"),
          24.heightSizeBox,
          AppTextFormField(
            hintText: "Description (Optional)",
            labelText: "Description (Optional)",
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
        final currentList = controller.selectedType.value == 'Income'
            ? controller.incomeCategories
            : controller.expenseCategories;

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
              "Choose category",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            15.heightSizeBox,

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: GridView.count(
                padding: EdgeInsets.zero,
                physics: const NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                crossAxisCount: 3,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 1,
                children: currentList.map<Widget>((item) {
                  return bottomSheetItems(
                    image: item['image'],
                    title: item['title'],
                    color: item['color'],
                  );
                }).toList(),
              ),
            ),

            16.heightSizeBox,

            if (controller.selectedType.value == 'Expense') ...[
              GestureDetector(
                onTap: () {
                  Get.back();
                  Get.toNamed(RouteStrings.addNewCategoryScreen);
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    border: Border.all(color: AppColor.grey400),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    "Add new category",
                    style: w500_14a(color: AppColor.blue600),
                  ),
                ),
              ),
              60.heightSizeBox,
            ],
          ],
        );
      },
    );
  }

/*  Future bottomSheet() {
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
              "Choose category",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            15.heightSizeBox,

            controller.selectedType.value == 'Income'? Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: GridView.count(
                physics: const NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                crossAxisCount: 3,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 1,
                children: List.generate(6, (index) {
                  final titles = [
                    "Salary",
                    "Gifts",
                    "Wages",
                    "Bonus",
                    "Rent",
                    "Food",
                  ];
                  final colors = [
                    AppColor.cFFCCBC,
                    AppColor.cE1BEE7,
                    AppColor.cFFF9C4,
                    AppColor.cFFE0B2,

                    AppColor.cC5CAE9,
                    AppColor.cC8E6C9,
                  ];
                  final images = [
                    Assets.iconsIcSalary,
                    Assets.iconsIcGifts,
                    Assets.iconsIcWages,
                    Assets.iconsIcHealth,
                    Assets.iconsIcCommute,

                    Assets.iconsIcElectronics,
                    Assets.iconsIcLaundry,
                    Assets.iconsIcLiquor,
                    Assets.iconsIcRestaurant,
                  ];
                  return bottomSheetItems(
                    image: images[index],
                    title: titles[index],
                    color: colors[index],
                  );
                }),
              ),
            ):
            Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: GridView.count(
                    padding: EdgeInsets.zero,
                    physics: const NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    crossAxisCount: 3,
                    mainAxisSpacing: 12,
                    crossAxisSpacing: 12,
                    childAspectRatio: 1,
                    children: List.generate(9, (index) {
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
                        AppColor.cE1BEE7,
                        AppColor.cFFF9C4,
                        AppColor.cF8BBD0,
                        AppColor.cB2EBF2,
                        AppColor.cFFCDD2,
                        AppColor.cB3E5FC,
                        AppColor.cDCEDC8,
                        AppColor.cC5CAE9,
                      ];
                      final images = [
                        Assets.iconsIcSalary,
                        Assets.iconsIcGifts,
                        Assets.iconsIcBarCafe,
                        Assets.iconsIcHealth,
                        Assets.iconsIcCommute,

                        Assets.iconsIcElectronics,
                        Assets.iconsIcLaundry,
                        Assets.iconsIcLiquor,
                        Assets.iconsIcRestaurant,
                      ];
                      return bottomSheetItems(
                        image: images[index],
                        title: titles[index],
                        color: colors[index],
                      );
                    }),
                  ),
                ),

                GestureDetector(
                  onTap: (){
                    Get.back();
                    Get.toNamed(RouteStrings.addNewCategoryScreen);
                  },
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 12,vertical: 8),
                    decoration: BoxDecoration(
                      border: Border.all(color: AppColor.grey400),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text("Add new category",style: w500_14a(color: AppColor.blue600),),
                  ),
                ),
                60.heightSizeBox
              ],
            ),
          ],
        );
      },
    );
  }*/



  bottomSheetItems({String? image, String? title, Color? color}) {
    return InkWell(
      onTap: (){
        controller.categoryNameController.text = title ?? '';
        Get.back();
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
          Text(title ?? "", style: w400_12a(color: AppColor.grey800)),
        ],
      ),
    );
  }
}
