import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:yatos/config/app_colors.dart';
import 'package:yatos/features/owner/profile/controller/earnings_controller.dart';
import 'package:yatos/features/owner/profile/view/earnings_to_date_screen.dart';
import 'package:yatos/features/owner/profile/view/withdrawn_to_date_screen.dart';
import 'package:yatos/services/app_theme_service.dart';

class EarningsScreen extends StatelessWidget {
  const EarningsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Get.find<AppThemeService>();
    final c = Get.put(EarningsController());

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
        title: Text('Earnings',
            style: GoogleFonts.poppins(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: AppColors.dark)),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 14, 20, 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ───── গোল্ড কার্ড: Personal Balance + Withdraw ─────
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: theme.primary,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Personal Balance',
                            style: GoogleFonts.poppins(
                                fontSize: 14,
                                color: Colors.white.withOpacity(0.9))),
                        const SizedBox(height: 10),
                        Text(c.personalBalance,
                            style: GoogleFonts.poppins(
                                fontSize: 28,
                                fontWeight: FontWeight.w500,
                                color: Colors.white)),
                      ],
                    ),
                    // Withdraw বোতাম
                    GestureDetector(
                      onTap: c.onWithdraw,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 8),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text('Withdraw',
                            style: GoogleFonts.poppins(
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                                color: AppColors.black)),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // ───── Analytics ─────
              Text('Analytics',
                  style: GoogleFonts.poppins(
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                      color: AppColors.black)),
              const SizedBox(height: 16),
              _infoRow(c.earningThisMonthLabel, c.earningThisMonth),
              const SizedBox(height: 16),
              _infoRow('Active Orders', c.activeOrders),
              const SizedBox(height: 24),

              // ───── Revenue ─────
              Text('Revenue',
                  style: GoogleFonts.poppins(
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                      color: AppColors.black)),
              const SizedBox(height: 16),
              _revenueRow(
                'Earning to date',
                c.earningToDate,
                const Color(0xFF35C75A),
                    () => Get.to(() => const EarningsToDateScreen()),
              ),
              const SizedBox(height: 16),
              _revenueRow(
                'Withdrawn to date',
                c.withdrawnToDate,
                const Color(0xFF35C75A),
                    () => Get.to(() => const WithdrawnToDateScreen()),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Analytics এর সারি (বাঁয়ে নাম, ডানে মান — ট্যাপ নেই)
  Widget _infoRow(String label, String value) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
      decoration: BoxDecoration(
        color: const Color(0xFFFBF6EA),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label,
              style: GoogleFonts.poppins(
                  fontSize: 16, color: AppColors.black)),
          Text(value,
              style: GoogleFonts.poppins(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: AppColors.black)),
        ],
      ),
    );
  }

  // Revenue এর সারি (দাম রঙিন + তীর, চাপলে পরের screen)
  Widget _revenueRow(
      String label, String value, Color amountColor, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
        decoration: BoxDecoration(
          color: const Color(0xFFFBF6EA),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label,
                style: GoogleFonts.poppins(
                    fontSize: 16, color: AppColors.black)),
            Row(
              children: [
                Text(value,
                    style: GoogleFonts.poppins(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: amountColor)),
                const SizedBox(width: 6),
                const Icon(Icons.chevron_right,
                    color: AppColors.grey, size: 20),
              ],
            ),
          ],
        ),
      ),
    );
  }
}