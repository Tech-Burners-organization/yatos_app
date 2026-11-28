import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:yatos/config/app_colors.dart';
import 'package:yatos/features/user/home_screen/controller/home_controller.dart';
import 'package:yatos/features/user/home_screen/view/home_screen.dart';
import 'package:yatos/features/user/home_screen/view/smart_suggestion_screen.dart';
import 'package:yatos/services/app_theme_service.dart';

class ChooseExperienceScreen extends StatelessWidget {
  const ChooseExperienceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Get.find<AppThemeService>();
    final c = Get.find<HomeController>();

    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ── Title + close (X) ──
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Choose experience',
                      style: GoogleFonts.poppins(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          color: AppColors.black)),
                  GestureDetector(
                    onTap: () => Get.back(),
                    child: const Icon(Icons.close, color: AppColors.dark),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              Obx(() => _option(theme, c, 'Boat', c.tabIndex.value == 0,
                      () => c.tabIndex.value = 0)),
              const SizedBox(height: 16),
              Obx(() => _option(theme, c, 'Aircraft', c.tabIndex.value == 1,
                      () => c.tabIndex.value = 1)),

              const SizedBox(height: 24),

              // Skip Guided + Continue
              Row(
                children: [
                  GestureDetector(
                    onTap: () async {
                      c.skipSuggestions();
                      Get.back();
                      await Future.delayed(const Duration(milliseconds: 300));
                      final freshC = Get.find<HomeController>();
                      await Get.bottomSheet(
                        FilterSheet(theme: theme, c: freshC),
                        isScrollControlled: true,
                        backgroundColor: Colors.transparent,
                      );
                    },
                    child: Text('Skip Guided',
                        style: GoogleFonts.poppins(
                            fontSize: 16, fontWeight: FontWeight.w500, color: Color(0xFF919191))),
                  ),
                  const Spacer(),
                  SizedBox(
                    height: 48,
                    child: ElevatedButton(
                      onPressed: () {
                        Get.back(result: true); // no delay, no Get.to() here at all
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: theme.primary,
                        foregroundColor: Colors.white,
                        padding:
                        const EdgeInsets.symmetric(horizontal: 32),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      child: Text('Continue',
                          style: GoogleFonts.poppins(
                              fontSize: 16, fontWeight: FontWeight.w500)),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _option(AppThemeService theme, HomeController c, String label,
      bool selected, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Row(
        children: [
          Container(
            width: 22,
            height: 22,
            decoration: BoxDecoration(
              color: selected ? theme.primary : Colors.white,
              borderRadius: BorderRadius.circular(5),
              border: Border.all(
                color: selected ? theme.primary : const Color(0xFFCCCCCC),
                width: 1.5,
              ),
            ),
            child: selected
                ? const Icon(Icons.check, color: Colors.white, size: 14)
                : null,
          ),
          const SizedBox(width: 12),
          Text(label,
              style: GoogleFonts.poppins(
                  fontSize: 15, color: AppColors.black)),
        ],
      ),
    );
  }
}