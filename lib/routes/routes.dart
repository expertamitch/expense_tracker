
import 'package:expence_manager/featuers/auth/view/splash_screen.dart';
import 'package:expence_manager/featuers/dash_board/view/dashboard_screen.dart';
import 'package:expence_manager/featuers/home/view/add_new_category_screen.dart';
import 'package:expence_manager/featuers/home/view/choose_category.dart';
import 'package:expence_manager/featuers/home/view/search_screen.dart';
import 'package:expence_manager/featuers/report/view/report_screen.dart';
import 'package:expence_manager/featuers/setting/view/manage_categories_screen.dart';
import 'package:expence_manager/featuers/setting/view/setting_screen.dart';
import 'package:expence_manager/routes/route_strings.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get_navigation/src/routes/get_route.dart';

import '../featuers/home/view/home_screen.dart';

class Routes {
  static final GlobalKey<NavigatorState> navigatorKey =
  GlobalKey<NavigatorState>();

  static final pages = [
  GetPage(name: RouteStrings.splashScreen, page: () => SplashScreen()),
  GetPage(name: RouteStrings.dashboardScreen, page: () => DashboardScreen()),
  GetPage(name: RouteStrings.homeScreen, page: () => HomeScreen()),
  GetPage(name: RouteStrings.reportScreen, page: () => ReportScreen()),
  GetPage(name: RouteStrings.settingScreen, page: () => SettingScreen()),
  GetPage(name: RouteStrings.chooseCategory, page: () => ChooseCategory()),
  GetPage(name: RouteStrings.addNewCategoryScreen, page: () => AddNewCategoryScreen()),
  GetPage(name: RouteStrings.searchScreen, page: () => SearchScreen()),
  GetPage(name: RouteStrings.manageCategoriesScreen, page: () => ManageCategoriesScreen()),

  ];



}

