import 'package:flutter/material.dart';
import 'package:yatos/app/my_app.dart';
import 'package:get/get.dart';
import 'package:yatos/services/app_theme_service.dart';
import 'package:yatos/services/listing_service.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  Get.put(AppThemeService());
  Get.put(ListingService());

  runApp(const MyApp());
}
