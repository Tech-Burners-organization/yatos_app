import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:yatos/config/app_colors.dart';
import 'package:yatos/features/owner/listings/controller/extra_services_controller.dart';
import 'package:yatos/services/app_theme_service.dart';

// Extra Services — service বাছাই + দাম, আর নিজের service যোগ
class ExtraServicesScreen extends StatelessWidget {
  const ExtraServicesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Get.find<AppThemeService>();
    final c = Get.find<ExtraServicesController>();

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
        title: Text('Extra Services',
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
              Text(
                  'Select the additional services you offer. You can set custom prices for each.',
                  style: GoogleFonts.poppins(
                      fontSize: 16, height: 1.5, color: AppColors.grey)),
              const SizedBox(height: 16),

              // service তালিকা
              Obx(() => Column(
                children: c.services.map((s) => _row(theme, c, s)).toList(),
              )),
            ],
          ),
        ),
      ),

      // নিচে স্থির: + Add Service (ওপরে) + Save (নিচে)
      bottomNavigationBar: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 30),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(
                height: 52,
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: () => c.openSheet(null),
                  icon: Icon(Icons.add, color: theme.primary, size: 20),
                  label: Text('Add Service',
                      style: GoogleFonts.poppins(
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                          color: theme.primary)),
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(color: theme.primary),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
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
            ],
          ),
        ),
      ),
    );
  }

  // একটা service সারি
  Widget _row(AppThemeService theme, ExtraServicesController c,
      ExtraService s) {
    return Obx(() {
      final on = s.selected.value;
      return Padding(
        padding: const EdgeInsets.only(bottom: 16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // চেকবক্স
            GestureDetector(
              onTap: () => c.onCheckTap(s),
              child: Container(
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
              ),
            ),
            const SizedBox(width: 12),

            // নাম (চাপলে দাম-sheet)
            Expanded(
              child: GestureDetector(
                onTap: () => c.openSheet(s),
                behavior: HitTestBehavior.opaque,
                child: Text(s.name,
                    style: GoogleFonts.poppins(
                        fontSize: 14,fontWeight: FontWeight.w500, color: Color(0xFF8A8A8A))),
              ),
            ),

            // দাম (বাছাই করা থাকলে)
            if (on && c.priceLabel(s).isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(left: 8),
                child: Text(c.priceLabel(s),
                    style: GoogleFonts.poppins(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: AppColors.black)),
              ),
          ],
        ),
      );
    });
  }
}