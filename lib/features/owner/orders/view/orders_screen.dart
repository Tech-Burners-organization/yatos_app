import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:yatos/config/app_colors.dart';
import 'package:yatos/features/owner/orders/controller/orders_controller.dart';
import 'package:yatos/features/owner/orders/model/booking.dart';
import 'package:yatos/features/owner/orders/view/booking_details_screen.dart';
import 'package:yatos/services/app_theme_service.dart';

class OrdersScreen extends StatelessWidget {
  const OrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Get.find<AppThemeService>();
    final c = Get.put(OrdersController());

    return Scaffold(
      backgroundColor: Colors.white,
      // উপরের status bar এলাকাও ক্রিম দেখাতে — বাইরে ক্রিম, ভেতরে SafeArea
      body: Container(
        color: const Color(0xFFFBF6EA),
        child: SafeArea(
          bottom: false,
          child: Container(
            color: Colors.white,
            child: Column(
              children: [
                // ───── উপরের বার: "Orders" ─────
                Container(
                  width: double.infinity,
                  color: const Color(0xFFFBF6EA),
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
                  child: Text('Orders',
                      style: GoogleFonts.poppins(
                          fontSize: 18,
                          fontWeight: FontWeight.w500,
                          color: AppColors.black)),
                ),

                // ───── Active / Past ট্যাব ─────
                Obx(() => Row(
                  children: [
                    _tab(theme, c, 'Active', 0),
                    _tab(theme, c, 'Past', 1),
                  ],
                )),

                // ───── তালিকা ─────
                Expanded(
                  child: Obx(() {
                    final list =
                    c.tabIndex.value == 0 ? c.active : c.past;
                    if (list.isEmpty) {
                      return Center(
                        child: Text(
                          c.tabIndex.value == 0
                              ? 'No active orders yet.'
                              : 'No past orders yet.',
                          style: GoogleFonts.poppins(
                              fontSize: 14, color: AppColors.grey),
                        ),
                      );
                    }
                    return ListView.builder(
                      padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
                      itemCount: list.length,
                      itemBuilder: (_, i) =>
                          _bookingCard(theme, c, list[i]),
                    );
                  }),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // একটা ট্যাব (Active / Past)
  Widget _tab(AppThemeService theme, OrdersController c, String label,
      int index) {
    final selected = c.tabIndex.value == index;
    return Expanded(
      child: GestureDetector(
        onTap: () => c.changeTab(index),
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
            // নিচের হাইলাইট লাইন
            Container(
              height: 1.5,
              color: selected ? theme.primary : const Color(0xFFE6E6E6),
            ),
          ],
        ),
      ),
    );
  }

  // একটা booking card
  Widget _bookingCard(
      AppThemeService theme, OrdersController c, Booking b) {
    return  GestureDetector(
      onTap: () => Get.to(() => BookingDetailsScreen(booking: b)),
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: const Color(0xFFF9F9F9),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // উপরে: ছবি + নাম + status ব্যাজ
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.asset(
                    b.boatImage,
                    width: 80,
                    height: 80,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(
                      width: 80,
                      height: 80,
                      color: const Color(0xFFE6E6E6),
                      child: const Icon(Icons.sailing,
                          color: AppColors.grey),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(b.boatTitle,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: GoogleFonts.poppins(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              color: AppColors.black)),
                      const SizedBox(height: 8),
                      _statusBadge(c, b),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
      
            // নিচে: Booking Date + Arrival Time (হালকা বক্সে)
            Container(
              padding:
              const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Row(
                children: [
                  Expanded(
                      child: _pair('Booking Date', b.bookingDate)),
                  const SizedBox(width: 12),
                  _dottedLine(),
                  const SizedBox(width: 12),
                  Expanded(
                      child: _pair('Arrival Time', b.arrivalTime)),
                ],
              ),
            ),
            const SizedBox(height: 12),
      
            _line('Booking ID', b.bookingId),
            const SizedBox(height: 8),
            _line('Number of passengers', '${b.passengers}'),
            const SizedBox(height: 8),
            _line('Rental type', b.rentalType),
          ],
        ),
      ),
    );
  }

  Widget _dottedLine() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(
        6,
            (_) => Container(
          width: 1.5,
          height: 3,
          margin: const EdgeInsets.symmetric(vertical: 2),
          color: const Color(0xFFCFCFCF),
        ),
      ),
    );
  }

  // status ব্যাজ (হালকা background + রঙিন লেখা)
  Widget _statusBadge(OrdersController c, Booking b) {
    final color = c.statusColor(b.status);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: color.withOpacity(0.12),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(b.statusLabel,
          style: GoogleFonts.poppins(
              fontSize: 12, fontWeight: FontWeight.w500, color: color)),
    );
  }

  // উপরে ছোট লেবেল, নিচে মান (Booking Date / Arrival Time বক্সের জন্য)
  Widget _pair(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
            style: GoogleFonts.poppins(fontSize: 14, color: AppColors.textColor2)),
        const SizedBox(height: 2),
        Text(value,
            style: GoogleFonts.poppins(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: AppColors.black)),
      ],
    );
  }

  // বাঁয়ে লেবেল, ডানে মান (এক লাইনে)
  Widget _line(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label,
            style: GoogleFonts.poppins(fontSize: 14, color: AppColors.textColor)),
        Text(value,
            style: GoogleFonts.poppins(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: AppColors.black)),
      ],
    );
  }
}