import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:yatos/config/app_colors.dart';
import 'package:yatos/config/images_url.dart';
import 'package:yatos/features/owner/profile/controller/change_password_controller.dart';
import 'package:yatos/services/app_theme_service.dart';

class ChangePasswordScreen extends StatelessWidget {
  const ChangePasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Get.find<AppThemeService>();
    final c = Get.put(ChangePasswordController());

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.dark),
          onPressed: () => Get.back(),
        ),
        title: Text('Change Password',
            style: GoogleFonts.poppins(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: AppColors.dark)),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Obx(() => _passwordField(
                label: 'Current password',
                controller: c.currentPasswordCtrl,
                obscure: !c.showCurrent.value,
                onToggle: c.toggleCurrent,
              )),
              const SizedBox(height: 16),

              Obx(() => _passwordField(
                label: 'New password',
                controller: c.newPasswordCtrl,
                obscure: !c.showNew.value,
                onToggle: c.toggleNew,
              )),
              const SizedBox(height: 16),

              Obx(() => _passwordField(
                label: 'Confirm password',
                controller: c.confirmPasswordCtrl,
                obscure: !c.showConfirm.value,
                onToggle: c.toggleConfirm,
              )),
            ],
          ),
        ),
      ),

      // নিচে আটকানো Update Password বাটন
      bottomNavigationBar: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
          child: Obx(() => SizedBox(
            height: 52,
            child: ElevatedButton(
              onPressed: c.isSaving.value ? null : c.onUpdate,
              style: ElevatedButton.styleFrom(
                backgroundColor: theme.primary,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              child: c.isSaving.value
                  ? const SizedBox(
                width: 22,
                height: 22,
                child: CircularProgressIndicator(
                    strokeWidth: 2, color: Colors.white),
              )
                  : Text('Update Password',
                  style: GoogleFonts.poppins(
                      fontSize: 16, fontWeight: FontWeight.w500)),
            ),
          )),
        ),
      ),
    );
  }

  // floating label + চোখের আইকন (show/hide password) সহ field
  Widget _passwordField({
    required String label,
    required TextEditingController controller,
    required bool obscure,
    required VoidCallback onToggle,
  }) {
    return TextField(
      controller: controller,
      obscureText: obscure,
      style: GoogleFonts.poppins(fontSize: 15, color: AppColors.black),
      decoration: InputDecoration(
        labelText: label,
        floatingLabelBehavior: FloatingLabelBehavior.auto,
        labelStyle: const TextStyle(color: AppColors.grey),
        floatingLabelStyle: const TextStyle(color: AppColors.grey),
        contentPadding:
        const EdgeInsets.symmetric(horizontal: 14, vertical: 15),
        suffixIcon: IconButton(
          icon: SvgPicture.asset(
            obscure ? ImagesLink.eyeClose : ImagesLink.eyeOpen,
            width: 22,
            height: 22,
            placeholderBuilder: (_) => const Icon(
                Icons.visibility_off,
                color: AppColors.grey,
                size: 22),
          ),
          onPressed: onToggle,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: Color(0xFFE6E6E6)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: Color(0xFFE6E6E6)),
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: Color(0xFFE6E6E6)),
        ),
      ),
    );
  }
}