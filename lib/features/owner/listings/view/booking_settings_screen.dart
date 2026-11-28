import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:yatos/config/app_colors.dart';
import 'package:yatos/features/owner/listings/controller/add_boat_controller.dart';
import 'package:yatos/services/app_theme_service.dart';

// Booking Settings — Entire Boat/Aircraft নাকি Per Seat
class BookingSettingsScreen extends StatelessWidget {
  const BookingSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Get.find<AppThemeService>();
    final c = Get.find<AddBoatController>();
    final noun = c.isAircraft ? 'aircraft' : 'boat';
    final nounCap = c.isAircraft ? 'Aircraft' : 'Boat';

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
        title: Text('Booking Settings',
            style: GoogleFonts.poppins(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: AppColors.dark)),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Obx(() => Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 12),
                    Center(
                      child: Text('Choose how guests can book this $noun.',
                          style: GoogleFonts.poppins(
                              fontSize: 14, color: AppColors.grey)),
                    ),
                    const SizedBox(height: 20),
                    _optionCard(
                      theme: theme,
                      selected: !c.isPerSeat,
                      title: 'Entire $nounCap',
                      subtitle:
                      'One booking reserves the entire $noun for a private trip.',
                      onTap: () => c.bookingMode.value = 'entire',
                    ),
                    const SizedBox(height: 12),
                    _optionCard(
                      theme: theme,
                      selected: c.isPerSeat,
                      title: 'Per Seat',
                      subtitle:
                      'Guests can book individual seats and share the same trip with other guests.',
                      chip: 'Multiple bookings per trip',
                      onTap: () => c.bookingMode.value = 'per_seat',
                    ),
                    if (c.isPerSeat) ...[
                      const SizedBox(height: 24),
                      Text('Shared booking settings',
                          style: GoogleFonts.poppins(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              color: AppColors.dark)),
                      const SizedBox(height: 12),
                      TextField(
                        controller: c.totalSeats,
                        keyboardType: TextInputType.number,
                        decoration:
                        _boxDecoration('Total boarding capacity', 'seats'),
                      ),
                      const SizedBox(height: 12),
                      TextField(
                        controller: c.pricePerGuest,
                        keyboardType: const TextInputType.numberWithOptions(
                            decimal: true),
                        decoration: _boxDecoration('Price per guest', '/ person',
                            prefix: '\$'),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: _guestDropdown(
                              label: 'Minimum guests',
                              value: c.minGuests.value,
                              limit: c.seatLimit,
                              onChanged: (v) => c.minGuests.value = v,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: _guestDropdown(
                              label: 'Maximum guests',
                              value: c.maxGuests.value,
                              limit: c.seatLimit,
                              onChanged: (v) => c.maxGuests.value = v,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                          'One booking can include ${c.minGuests.value} to ${c.maxGuests.value} seats',
                          style: GoogleFonts.poppins(
                              fontSize: 11, color: AppColors.grey)),
                    ],
                    if (c.error.value.isNotEmpty)
                      Padding(
                        padding: const EdgeInsets.only(top: 12),
                        child: Text(c.error.value,
                            style: const TextStyle(
                                color: AppColors.error, fontSize: 13)),
                      ),
                    const SizedBox(height: 20),
                  ],
                )),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
              child: SizedBox(
                height: 52,
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: c.onBookingSettingsContinue,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: theme.primary,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  child: Text(c.editing != null ? 'Save' : 'Continue',
                      style: GoogleFonts.poppins(
                          fontSize: 16, fontWeight: FontWeight.w500)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _optionCard({
    required AppThemeService theme,
    required bool selected,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
    String? chip,
  }) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: selected ? const Color(0xFFFFF8E5) : Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
              color: selected ? theme.primary : const Color(0xFFE6E6E6),
              width: 1.2),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(title,
                    style: GoogleFonts.poppins(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: AppColors.dark)),
                Icon(
                  selected
                      ? Icons.radio_button_checked
                      : Icons.radio_button_unchecked,
                  color: selected ? theme.primary : AppColors.grey,
                  size: 22,
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text(subtitle,
                style: GoogleFonts.poppins(
                    fontSize: 12, height: 1.4, color: AppColors.grey)),
            if (chip != null) ...[
              const SizedBox(height: 10),
              Container(
                padding:
                const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFFFBEBB8),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(chip,
                    style: GoogleFonts.poppins(
                        fontSize: 11, color: const Color(0xFF8A6A00))),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _guestDropdown({
    required String label,
    required int value,
    required int limit,
    required ValueChanged<int> onChanged,
  }) {
    // seat সংখ্যা না দিলে অন্তত ১টা option রাখি
    final count = limit <= 0 ? 1 : limit;
    return DropdownButtonFormField2<int>(
      value: value.clamp(1, count),
      isExpanded: true,
      decoration: InputDecoration(
        labelText: label,
        floatingLabelBehavior: FloatingLabelBehavior.always,
        labelStyle: const TextStyle(color: AppColors.grey, fontSize: 12),
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
        border: _border(),
        enabledBorder: _border(),
        focusedBorder: _border(),
      ),
      iconStyleData: const IconStyleData(
        icon: Icon(Icons.keyboard_arrow_down, color: AppColors.black),
      ),
      dropdownStyleData: DropdownStyleData(
        maxHeight: 280,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: const Color(0xFFE6E6E6)),
        ),
      ),
      menuItemStyleData: const MenuItemStyleData(
        height: 44,
        padding: EdgeInsets.symmetric(horizontal: 12),
      ),
      items: List.generate(count, (i) {
        final n = i + 1;
        return DropdownMenuItem<int>(
          value: n,
          child: Text(n == 1 ? '1 Guest' : '$n Guests',
              style: GoogleFonts.poppins(fontSize: 13)),
        );
      }),
      onChanged: (v) {
        if (v != null) onChanged(v);
      },
    );
  }

  OutlineInputBorder _border() => OutlineInputBorder(
    borderRadius: BorderRadius.circular(12),
    borderSide: const BorderSide(color: Color(0xFFE6E6E6)),
  );

  InputDecoration _boxDecoration(String label, String suffix, {String? prefix}) {
    return InputDecoration(
      labelText: label,
      floatingLabelBehavior: FloatingLabelBehavior.always,
      labelStyle: const TextStyle(color: AppColors.grey, fontSize: 12),
      prefixText: prefix,
      suffixText: suffix,
      suffixStyle: const TextStyle(color: AppColors.grey, fontSize: 12),
      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
      border: _border(),
      enabledBorder: _border(),
      focusedBorder: _border(),
    );
  }
}