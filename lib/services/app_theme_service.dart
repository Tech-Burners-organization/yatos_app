import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../config/app_colors.dart';


class AppThemeService extends GetxService {
  // এখন কোন role: 'user' বা 'owner'
  final role = 'user'.obs;

  // role সেট করা (welcome screen এ user choose করলে এটা ডাকা হবে)
  void setRole(String value) => role.value = value;

  // এখনকার role অনুযায়ী মূল রঙ
  Color get primary =>
      role.value == 'owner' ? AppColors.ownerPrimary : AppColors.userPrimary;

  // owner কিনা — সহজে চেক করার জন্য
  bool get isOwner => role.value == 'owner';
}