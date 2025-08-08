import 'dart:math';

import 'package:expence_manager/custom_widgets/app_background.dart';
import 'package:expence_manager/custom_widgets/app_button.dart';
import 'package:expence_manager/custom_widgets/app_list_items.dart';
import 'package:expence_manager/custom_widgets/image_view.dart';
import 'package:expence_manager/custom_widgets/sized_box_extension.dart';
import 'package:expence_manager/featuers/report/controller/report_controller.dart';
import 'package:expence_manager/generated/assets.dart';
import 'package:expence_manager/styling/app_color.dart';
import 'package:expence_manager/styling/app_font_anybody.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ReportScreen extends StatelessWidget {
  ReportScreen({super.key});
  final ReportController controller = Get.put(ReportController());

  @override
  Widget build(BuildContext context) {
    return AppBackground(

      showUserInitial: false,
      rightIcon:  Container(
          height: 32,
          width: 32,
          alignment: Alignment.center,
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            //color: AppColor.grey200,
            borderRadius: BorderRadius.circular(100),
          ),
          child:ImageView(
            height: 24,
            width: 24,
            path: Assets.iconsIcDot,
          )
      ),
      floatingActionButton: Padding(
        padding:  EdgeInsets.only(bottom: 0,right:Get.width/5),
        child: AppButton(

          title: "Download controller",
          icons:ImageView(
            path: Assets.iconsIcDownload,
          ) ,
          onTap: () {

          },
          backgroundColor: AppColor.blue500,
          textColor: AppColor.white,
          showShadow: true,
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
      
          Obx(() => Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              ImageView(
                width: 20,
                height: 20,
                path: Assets.iconsIcLeftArrow,
                color: AppColor.c000000.withOpacity(.54),
              ),
              GestureDetector(
               // onTap: () => controller.pickDate(),
              onTap: (){},
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 15, vertical: 8),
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
          )),
          
          Expanded(
            child: Container(
            
              height: Get.height,
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    20.heightSizeBox,
                    Text("Overview".toUpperCase(),style: w500_10a(color: AppColor.grey800),),
                            
                    Obx(
                            () {
                          return Container(
                            height: (controller.filteredHomeItems.length * 40).clamp(180, 300).toDouble(),
                            
                            padding: const EdgeInsets.only(left: 16,right: 16,bottom: 16,top: 40),
                            margin: const EdgeInsets.only(top: 10),
                            decoration: BoxDecoration(
                              color: AppColor.grey100,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: BarChart(
                              BarChartData(
                                maxY: 100,
                                barGroups: controller.barChartData,
                                gridData: FlGridData(show: false),
                                titlesData: FlTitlesData(
                                  show: true,
                                  bottomTitles: AxisTitles(
                                    sideTitles: SideTitles(
                                      showTitles: true,
                                      reservedSize: 20,
                                      getTitlesWidget: (value, meta) {
                                        final index = value.toInt();
                                        final uniqueTitles = controller.detailedItemList.map((e) => e['title'] as String).toList();

                                        if (index >= uniqueTitles.length) return const SizedBox();

                                        final title = uniqueTitles[index];
                                        final item = controller.filteredHomeItems.firstWhere((e) => e.title == title, orElse: () => controller.filteredHomeItems.first);

                                        return SideTitleWidget(
                                          fitInside: SideTitleFitInsideData(
                                            enabled: false,
                                            distanceFromEdge:4,
                                            axisPosition: 0, parentAxisSize: 0,
                                          ),
                                          space: 2,
                                          meta: meta,
                                          child: Container(
                                            height: 15,
                                            width: 15,
                                            child: ImageView(
                                              height: 15,
                                              width: 15,
                                              path: item.icon,
                                            ),
                                          ),
                                        );
                                      },
                                    ),
                                  ),
                                  leftTitles: AxisTitles(
                                    sideTitles: SideTitles(
                                      showTitles: true,
                                      interval: 20,
                                      reservedSize: 32,
                                      getTitlesWidget: (value, meta) {
                                        return Text(
                                          value.toInt().toString(),
                                          style: const TextStyle(fontSize: 10),
                                        );
                                      },
                                    ),
                                  ),
                                  topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                                  rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                                ),
                                borderData: FlBorderData(
                                  show: true,
                                  border: const Border(
                                    left: BorderSide(color: Colors.black),
                                    bottom: BorderSide(color: Colors.black),
                                  ),
                                ),
                                barTouchData: BarTouchData(
                                  enabled: true,
                                  touchTooltipData: BarTouchTooltipData(

                                    tooltipPadding: EdgeInsets.zero,
                                    tooltipMargin: 8,

                                    getTooltipItem: (group, groupIndex, rod, rodIndex) {
                                      return BarTooltipItem(
                                        '${rod.toY.toStringAsFixed(0)}%',
                                        const TextStyle(
                                          color: Colors.black,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 12,
                                        ),
                                      );
                                    },
                                  ),
                                ),
                              ),
                            ),
                          );
                        }
                    ),
                            
                    20.heightSizeBox,
                            
                    Text("Details".toUpperCase(),style: w500_10a(color: AppColor.grey800),),
                    8.heightSizeBox,
                    Obx(() => ListView.builder(
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemCount: controller.detailedItemList.length,
                      itemBuilder: (context, index) {
                        final item = controller.detailedItemList[index];
                        return AppListItems(
                          subTitle: item['subtitle'],
                            
                          icon: item['icon'],
                          title: item['title'],
                          amount: item['amount'],
                          percentageText: item['percentage'],
                          containerColor: item['color'],
                        );
                      },
                    )),
                    60.heightSizeBox
                  ],
                ),
              ),
            ),
          )
        
      
      
        ],
      ),
    );
  }
}


