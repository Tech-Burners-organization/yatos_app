import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:yatos/config/app_colors.dart';
import 'package:yatos/features/owner/listings/controller/equipment_controller.dart';
import 'package:yatos/services/app_theme_service.dart';

// Equipment & Amenities — ৩টা ভাগ, দুই-কলামে চেকবক্স
class EquipmentScreen extends StatelessWidget {
  const EquipmentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Get.find<AppThemeService>();
    final c = Get.find<EquipmentController>();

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
        title: Text('Equipment & Amenities',
            style: GoogleFonts.poppins(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: AppColors.black)),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ৩টা ভাগ
              ...c.sections.entries.map((e) => _section(theme, c, e.key, e.value)),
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

  // একটা ভাগ: শিরোনাম + দুই-কলামে আইটেম
  Widget _section(AppThemeService theme, EquipmentController c, String title,
      List<String> items) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 8),
        Text(title,
            style: GoogleFonts.poppins(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: AppColors.black)),
        const SizedBox(height: 12),
        // দুই-কলামে সাজাই (০,১ একসারি; ২,৩ পরের সারি ...)
        ...List.generate((items.length / 2).ceil(), (row) {
          final left = items[row * 2];
          final right =
          (row * 2 + 1) < items.length ? items[row * 2 + 1] : null;
          return Padding(
            padding: const EdgeInsets.only(bottom: 14),
            child: Row(
              children: [
                Expanded(child: _checkItem(theme, c, left)),
                Expanded(
                  child: right == null
                      ? const SizedBox.shrink()
                      : _checkItem(theme, c, right),
                ),
              ],
            ),
          );
        }),
        const SizedBox(height: 8),
      ],
    );
  }

  // একটা চেকবক্স আইটেম
  Widget _checkItem(AppThemeService theme, EquipmentController c, String item) {
    return Obx(() {
      final on = c.isOn(item);
      return GestureDetector(
        onTap: () => c.toggle(item),
        behavior: HitTestBehavior.opaque,
        child: Row(
          children: [
            Container(
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                color: on ? theme.primary : Colors.white,
                borderRadius: BorderRadius.circular(6),
                border: on
                    ? null
                    : Border.all(color: const Color(0xFFA5A5A5), width: 1.5),
              ),
              child: on
                  ? const Icon(Icons.check, color: Colors.white, size: 16)
                  : null,
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(item,
                  style: GoogleFonts.poppins(
                      fontSize: 14, color: Color(0xFF8A8A8A))),
            ),
          ],
        ),
      );
    });
  }
}