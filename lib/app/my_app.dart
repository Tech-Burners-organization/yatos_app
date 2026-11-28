import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:yatos/routes/app_pages.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true),

      initialRoute: AppPages.initial,
      getPages: AppPages.pages,
    );
  }
}
