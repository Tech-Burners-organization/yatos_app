import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:yatos/config/app_colors.dart';
import 'package:yatos/features/owner/profile/controller/earnings_controller.dart';
import 'package:yatos/features/owner/profile/model/earnings_model.dart';
import 'package:yatos/services/app_theme_service.dart';

class EarningsToDateScreen extends StatelessWidget {
  const EarningsToDateScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Get.find<AppThemeService>();
    final c = Get.find<EarningsController>();
    // 0 = All, 1 = Boat, 2 = Air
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
        title: Text('Earnings to date',
            style: GoogleFonts.poppins(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: AppColors.dark)),
      ),
      body: SafeArea(
        child: Column(
          children: [
            // ───── All / Boat / Air ট্যাব ─────
            Obx(() => Row(
              children: [
                _tab(theme, tab, 'All', 0),
                _tab(theme, tab, 'Boat', 1),
                _tab(theme, tab, 'Air', 2),
              ],
            )),

            // ───── তালিকা ─────
            Expanded(
              child: Obx(() {
                final list = _filtered(c.earnings, tab.value);
                return ListView.separated(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  itemCount: list.length,
                  separatorBuilder: (_, __) => const Divider(
                      height: 1, color: Color(0xFFEEEEEE)),
                  itemBuilder: (_, i) => _entryTile(list[i]),
                );
              }),
            ),
          ],
        ),
      ),
    );
  }

  List<EarningEntry> _filtered(List<EarningEntry> all, int tab) {
    if (tab == 1) return all.where((e) => e.type == 'boat').toList();
    if (tab == 2) return all.where((e) => e.type == 'air').toList();
    return all;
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

  Widget _entryTile(EarningEntry e) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(e.name,
                    style: GoogleFonts.poppins(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: AppColors.black)),
                const SizedBox(height: 4),
                Text('Booking ID: ${e.bookingId}',
                    style: GoogleFonts.poppins(
                        fontSize: 14, color: AppColors.grey)),
                const SizedBox(height: 4),
                Text(e.date,
                    style: GoogleFonts.poppins(
                        fontSize: 14, color: AppColors.grey)),
              ],
            ),
          ),
          const SizedBox(width: 8),
          // সবুজ দাম + তীর
          Row(
            children: [
              Text(e.amount,
                  style: GoogleFonts.poppins(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: const Color(0xFF35C75A))),
              const SizedBox(width: 8),
              const Icon(Icons.chevron_right,
                  color: AppColors.grey, size: 20),
            ],
          ),
        ],
      ),
    );
  }
}