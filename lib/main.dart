import 'package:expence_manager/routes/route_strings.dart';
import 'package:expence_manager/routes/routes.dart';
import 'package:expence_manager/styling/app_theam.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Flutter Demo',
      theme: LightTheme.theme(),
      debugShowCheckedModeBanner: false,
      initialRoute: RouteStrings.splashScreen,
      getPages: Routes.pages,
    );
  }
}

