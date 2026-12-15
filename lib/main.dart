import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:order_management/core/routes/route.names.dart';
import 'package:order_management/core/routes/routes.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      initialRoute: AppRouteNames.login,
      getPages: Routes.routes,
      debugShowCheckedModeBanner: false,
    );
  }
}