import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:yatos/config/app_colors.dart';
import 'package:yatos/config/images_url.dart';
import 'package:yatos/services/app_theme_service.dart';

class SavedScreen extends StatelessWidget {
  const SavedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Get.find<AppThemeService>();
    final tab = 0.obs;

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
        title: Text('Saved',
            style: GoogleFonts.poppins(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: AppColors.dark)),
      ),
      body: SafeArea(
        child: Column(
          children: [
            // ───── Boat / Air ট্যাব ─────
            Obx(() => Row(
              children: [
                _tab(theme, tab, 'Boat', 0),
                _tab(theme, tab, 'Air', 1),
              ],
            )),

            // ───── Content ─────
            Expanded(
              child: Obx(() => tab.value == 0
                  ? const _EmptyState()
                  : const _EmptyState()),
            ),
          ],
        ),
      ),
    );
  }

  Widget _tab(AppThemeService theme, RxInt tab, String label, int index) {
    final selected = tab.value == index;
    return Expanded(
      child: GestureDetector(
        onTap: () => tab.value = index,
        behavior: HitTestBehavior.opaque,
        child: Column(
          children: [
            const SizedBox(height: 12),
            Text(label,
                style: GoogleFonts.poppins(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: selected ? theme.primary : AppColors.grey)),
            const SizedBox(height: 10),
            Container(
              height: 1.5,
              color: selected ? theme.primary : const Color(0xFFE6E6E6),
            ),
          ],
        ),
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(
            ImagesLink.noListingsImg,
            width: 232,
            errorBuilder: (_, __, ___) => const SizedBox(
              width: 232,
              height: 232,
            ),
          ),
          const SizedBox(height: 32),
          Text(
            'No saved listings yet',
            style: GoogleFonts.poppins(
              fontSize: 20,
              fontWeight: FontWeight.w500,
              color: const Color(0xFF6558F5),
            ),
          ),
        ],
      ),
    );
  }
}