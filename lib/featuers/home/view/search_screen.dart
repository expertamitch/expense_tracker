import 'package:expence_manager/custom_widgets/app_background.dart';
import 'package:expence_manager/custom_widgets/app_list_items.dart';
import 'package:expence_manager/custom_widgets/image_view.dart';
import 'package:expence_manager/custom_widgets/sized_box_extension.dart';
import 'package:expence_manager/featuers/home/controller/search_controller.dart';
import 'package:expence_manager/generated/assets.dart';
import 'package:expence_manager/styling/app_color.dart';
import 'package:expence_manager/styling/app_font_anybody.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';



class SearchScreen extends StatelessWidget {
  SearchScreen({super.key});


  final SearchBarController controller = Get.put(SearchBarController());

  @override
  Widget build(BuildContext context) {
    return AppBackground(
      padding: EdgeInsets.zero,
      onlyBackIconText: true,
      abbBarBgColor: false,
      backChild: Expanded(
        child: TextFormField(
   onChanged: controller.onSearch,

          decoration: const InputDecoration(
            hintText: 'Search for notes, categories or labels',
            border: InputBorder.none,

            enabledBorder: InputBorder.none,
            focusedBorder: InputBorder.none,
            errorBorder: InputBorder.none,
            disabledBorder: InputBorder.none,
          ),
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          12.heightSizeBox,
          SizedBox(
            height: 36,
            child:  ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.only(left: 50, right: 16),
              itemCount: controller.titles.length,
              itemBuilder: (context, index) {
                return Obx(
                   () {
                    return Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: categoryList(
                        image: controller.images[index],
                        title: controller.titles[index],
                        isSelected: controller.isSelected(index),
                        onTap: () => controller.toggleCategory(index),
                      ),
                    );
                  }
                );
              },
            )
          ),
          8.heightSizeBox,
          Divider(color: AppColor.grey200, thickness: 1),
          8.heightSizeBox,
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Obx(() {
                if (!controller.hasUserInteracted.value) {
                  return SizedBox();
                }
                final grouped = controller.groupedByDate;

                if (grouped.isEmpty) {
                  return Center(child: Text("No records found"));
                }

                return SingleChildScrollView(
                  child: Column(
                    children: grouped.entries.map((entry) {
                      final dateLabel = controller.formatDate(entry.key);
                      final items = entry.value;

                      return customContainer(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          children: [
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 5),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(dateLabel, style: w500_10a(color: AppColor.grey800)),
                                  Text(
                                    "- ₹${items.fold(0.0, (sum, item) => sum + item.amount).toStringAsFixed(0)}",
                                    style: w500_10a(color: AppColor.grey800),
                                  ),
                                ],
                              ),
                            ),
                            10.heightSizeBox,
                            ListView.builder(
                              padding: EdgeInsets.zero,
                              shrinkWrap: true,
                              physics: NeverScrollableScrollPhysics(),
                              itemCount: items.length,
                              itemBuilder: (context, index) {
                                final item = items[index];
                                return AppListItems(
                                  showPercentageText: false,
                                  icon: item.icon,
                                  title: item.title,
                                  amount: item.amount.toString(),
                                  percentageText: "",
                                  containerColor: item.color,
                                );
                              },
                            ),
                          ],
                        ),
                      );
                    }).toList(),
                  ),
                );
              }),
            ),
          ),
        ],
      ),
    );
  }

  Widget categoryList({
    required String image,
    required String title,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 6),
        decoration: BoxDecoration(
          color: isSelected ? AppColor.blue50 : AppColor.white,
          borderRadius: BorderRadius.circular(6),
          border: Border.all(
            color: isSelected ? AppColor.blue600 : AppColor.grey400,
            width: 1,
          ),
        ),
        child: Row(
          children: [
            ImageView(
              height: isSelected ? 14 : 18,
              width: isSelected ? 14 : 18,
              path: isSelected ? Assets.iconsIcCheck : image,
              color: isSelected ? AppColor.blue600 : AppColor.grey500,
            ),
            6.widthSizeBox,
            Text(title, style: w400_14a(color: AppColor.grey800)),
          ],
        ),
      ),
    );
  }

   showHistory({String? title,VoidCallback?onTap}){
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.only(top: 8,bottom: 8),
        decoration: BoxDecoration(

        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
          ImageView(
            height: 24,
            width: 24,
            path: Assets.iconsIcHistory,
          ),
          8.widthSizeBox,
          Text(title??'', style: w400_14a(color: AppColor.grey800)),
          Spacer(),
          ImageView(
            height: 15,
            width: 15,
            path: Assets.iconsIcUpArrow,)

        ],),
      ),
    );
   }
  Widget customContainer({
    required Widget child,
    EdgeInsets? padding,
    EdgeInsets? margin,
  }) {
    return Container(
      margin: margin ?? EdgeInsets.only(bottom: 15),
      padding: padding ?? const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColor.grey300),
      ),
      child: child,
    );
  }
}


