import 'package:expence_manager/custom_widgets/app_background.dart';
import 'package:expence_manager/custom_widgets/app_list_items.dart';
import 'package:expence_manager/custom_widgets/image_view.dart';
import 'package:expence_manager/custom_widgets/sized_box_extension.dart';
import 'package:expence_manager/featuers/home/controller/home_controller.dart';
import 'package:expence_manager/featuers/home/controller/search_controller.dart';
import 'package:expence_manager/generated/assets.dart';
import 'package:expence_manager/routes/route_strings.dart';
import 'package:expence_manager/styling/app_color.dart';
import 'package:expence_manager/styling/app_font_anybody.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';

import '../../../custom_widgets/app_button.dart';


class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  final HomeController controller = Get.put(HomeController());
  final SearchBarController searchBarController =
  Get.isRegistered<SearchBarController>()
      ? Get.find<SearchBarController>()
      : Get.put(SearchBarController());

  @override
  Widget build(BuildContext context) {
    return AppBackground(
      floatingActionButton: Padding(
        padding: EdgeInsets.only(bottom: 0, right: Get.width / 7),
        child: AppButton(
          title: "Add new",
          icons: ImageView(path: Assets.iconsIcAddNew),
          onTap: () {
            Get.toNamed(RouteStrings.chooseCategory);
          },
          backgroundColor: AppColor.blue500,
          textColor: AppColor.white,
          showShadow: true,
        ),
      ),
      body: Column(
        children: [
          Obx(
                () => Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                ImageView(
                  width: 20,
                  height: 20,
                  path: Assets.iconsIcLeftArrow,
                  color: AppColor.c000000.withOpacity(.54),
                ),
                GestureDetector(
                  onTap: () => controller.pickDate(),
                  child: Container(
                    padding: EdgeInsets.only(left:  15, top: 8,bottom: 8,right: 15),
                    decoration: BoxDecoration(
                      color: AppColor.grey100,
                      borderRadius: BorderRadius.circular(100),
                    ),
                    child: Row(
                      children: [
                        ImageView(path: Assets.iconsIcCalendar),
                        8.widthSizeBox,
                    Text(
                      controller.formattedMonthYear,
                      style: w500_14a(color: AppColor.grey800),


                        ),
                        if (controller.isDateFilterActive) ...[
                          8.widthSizeBox,
                          GestureDetector(
                            onTap: controller.clearDateFilter,
                            child: Icon(Icons.clear, size: 16, color: Colors.transparent),
                          ),
                        ]
                      ],
                    ),
                  ),
                ),
                ImageView(
                  width: 22,
                  height: 22,
                  path: Assets.iconsIcRightArrow,
                  color: AppColor.c000000.withOpacity(.54),
                ),
              ],
            ),
          ),
          16.heightSizeBox,

          // Summary Container
          customContainer(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Expanded(
                  child: amountWidget(
                    image: Assets.iconsIcExpenses,
                    subText: "Expenses",
                    headingText: "-₹12,000",
                  ),
                ),
                Expanded(
                  child: amountWidget(
                    image: Assets.iconsIcBalance,
                    subText: "Balance",
                    headingText: "-₹12,000",
                    textColor: AppColor.green600,
                  ),
                ),
                Expanded(
                  child: amountWidget(
                    image: Assets.iconsIcIncome,
                    subText: "Income",
                    headingText: "-₹12,000",
                    textColor: AppColor.primaryColor,
                  ),
                ),
              ],
            ),
          ),

          14.heightSizeBox,

          // Transaction List Section
          Expanded(
            child: Obx(() {
              final isFilterActive = controller.isDateFilterActive;
              final selectedDate = controller.selectedDate.value;
              final allGrouped = searchBarController.groupedByDate;

              final String selectedDateKey =
                  "${selectedDate.year.toString().padLeft(4, '0')}-${selectedDate.month.toString().padLeft(2, '0')}-${selectedDate.day.toString().padLeft(2, '0')}";

              final grouped = isFilterActive
                  ? {
                selectedDateKey:
                allGrouped[selectedDateKey] ?? [],
              }
                  : allGrouped;

              // If no items to show
              if (grouped.isEmpty || grouped.values.every((list) => list.isEmpty)) {
                return Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("No records found"),
                    10.heightSizeBox,
                    if (controller.isDateFilterActive)
                      TextButton(
                        onPressed: controller.clearDateFilter,
                        child: Text("Clear Date Filter"),
                      ),
                  ],
                );
              }

              return SingleChildScrollView(
                child: Column(
                  children: grouped.entries.map((entry) {
                    final dateLabel = searchBarController.formatDate(entry.key);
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
                                Text(
                                  dateLabel,
                                  style: w500_10a(color: AppColor.grey800),
                                ),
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
          20.heightSizeBox
        ],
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
      padding: padding ?? EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColor.grey300),
      ),
      child: child,
    );
  }

  Widget amountWidget({
    String? image,
    String? headingText,
    String? subText,
    Color? textColor,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        ImageView(width: 24, height: 24, path: image),
        2.heightSizeBox,
        Text(
          headingText ?? '',
          style: w500_14a(color: textColor ?? AppColor.error600),
        ),
        Text(subText ?? '', style: w500_12a(color: AppColor.grey700)),
      ],
    );
  }
}



