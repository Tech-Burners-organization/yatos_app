import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:yatos/config/app_colors.dart';
import 'package:yatos/features/owner/listings/controller/experience_controller.dart';
import 'package:yatos/services/app_theme_service.dart';

// Experience Provide — চেকবক্স + শিরোনাম + বুলেট বর্ণনা
class ExperienceScreen extends StatelessWidget {
  const ExperienceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Get.find<AppThemeService>();
    final c = Get.find<ExperienceController>();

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
        title: Text('Experience Provide',
            style: GoogleFonts.poppins(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: AppColors.dark)),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Select the experiences you would like us to provide.',
                  style: GoogleFonts.poppins(
                      fontSize: 16, height: 1.5, color: AppColors.grey)),
              const SizedBox(height: 16),

              ...c.items.map((item) => _row(theme, c, item)),
            ],
          ),
        ),
      ),

      bottomNavigationBar: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 30),
          child: SizedBox(
            height: 52,
            width: double.infinity,
            child: ElevatedButton(
              onPressed: c.onSave,
              style: ElevatedButton.styleFrom(
                backgroundColor: theme.primary,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              child: Text('Save',
                  style: GoogleFonts.poppins(
                      fontSize: 16, fontWeight: FontWeight.w500)),
            ),
          ),
        ),
      ),
    );
  }

  // একটা experience সারি
  Widget _row(AppThemeService theme, ExperienceController c,
      ExperienceItem item) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: GestureDetector(
        onTap: () => c.toggle(item.title),
        behavior: HitTestBehavior.opaque,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // চেকবক্স
            Obx(() {
              final on = c.isOn(item.title);
              return Container(
                width: 20,
                height: 20,
                margin: const EdgeInsets.only(top: 1),
                decoration: BoxDecoration(
                  color: on ? theme.primary : Colors.white,
                  borderRadius: BorderRadius.circular(6),
                  border: on
                      ? null
                      : Border.all(
                      color: const Color(0xFFDDDDDD), width: 1.5),
                ),
                child: on
                    ? const Icon(Icons.check, color: Colors.white, size: 16)
                    : null,
              );
            }),
            const SizedBox(width: 12),

            // শিরোনাম + বুলেট
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(item.title,
                      style: GoogleFonts.poppins(
                          fontSize: 16,
                          fontWeight: FontWeight.w400,
                          color: AppColors.black)),
                  const SizedBox(height: 8),
                  ...item.bullets.map((b) => Padding(
                    padding: const EdgeInsets.only(bottom: 6, left: 4),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('•  ',
                            style: GoogleFonts.poppins(
                                fontSize: 14, color: AppColors.grey)),
                        Expanded(
                          child: Text(b,
                              style: GoogleFonts.poppins(
                                  fontSize: 14,
                                  height: 1.4,
                                  color: AppColors.grey)),
                        ),
                      ],
                    ),
                  )),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}