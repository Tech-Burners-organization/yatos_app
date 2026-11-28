import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:yatos/config/app_colors.dart';
import 'package:yatos/config/images_url.dart';
import 'package:yatos/routes/app_routes.dart';
import 'package:yatos/services/app_theme_service.dart';


class NotificationPermissionScreen extends StatelessWidget {
  const NotificationPermissionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Get.find<AppThemeService>();

    return Scaffold(
      backgroundColor: Colors.white,

      // উপরে শুধু back তীর
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.dark),
          onPressed: () => Get.back(),
        ),
      ),

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              const SizedBox(height: 8),

              Text(
                'Stay in the know',
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                    color: AppColors.dark),
              ),
              const SizedBox(height: 8),
              Text(
                'Get important updates and reminder about your booking when you turn on notifications',
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(
                    color: AppColors.grey, fontSize: 16, height: 1.4),
              ),

              // মাঝখানে ঘণ্টার ছবি — role অনুযায়ী সোনালি বা বেগুনি
              Expanded(
                child: Center(
                  child: Image.asset(
                    theme.isOwner
                        ? ImagesLink.bellGold
                        : ImagesLink.bellPurple,
                    width: 240,
                    errorBuilder: (_, __, ___) => Icon(
                      Icons.notifications_active_outlined,
                      size: 120,
                      color: theme.primary,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),

      // নিচে দুইটা বাটন — Allow Notification আর Not Now
      bottomNavigationBar: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Allow Notification — theme রঙ এর ভরা বাটন
              SizedBox(
                height: 52,
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => _onAllow(),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: theme.primary,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  child: Text('Allow Notification',
                      style: GoogleFonts.poppins(
                          fontSize: 16, fontWeight: FontWeight.w500)),
                ),
              ),
              const SizedBox(height: 12),

              // Not Now — হালকা ধূসর বাটন
              SizedBox(
                height: 52,
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => _onNotNow(),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.lightGrey,
                    foregroundColor: AppColors.dark,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  child: Text('Not Now',
                      style: GoogleFonts.poppins(
                          fontSize: 16, fontWeight: FontWeight.w500)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // "Allow Notification" চাপলে
  void _onAllow() {
    // TODO: পরে এখানে আসল notification permission চাওয়ার কাজ বসবে।
    Get.snackbar('Notifications', 'Notifications allowed (demo)');

    // পরের screen (Account Created Successfully) বানানো হলে চালু করবেন:
    Get.toNamed(AppRoutes.accountSetupDone);
  }

  // "Not Now" চাপলে — permission ছাড়াই পরের ধাপে
  void _onNotNow() {
    Get.toNamed(AppRoutes.accountSetupDone);
    Get.snackbar('Skipped', 'Notifications skipped (demo)');
  }
}