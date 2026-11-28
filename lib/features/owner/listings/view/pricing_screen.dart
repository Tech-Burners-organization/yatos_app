import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:yatos/config/app_colors.dart';
import 'package:yatos/features/owner/listings/controller/pricing_controller.dart';
import 'package:yatos/services/app_theme_service.dart';

// Pricing — min/max duration + per rental price
class PricingScreen extends StatelessWidget {
  const PricingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Get.find<AppThemeService>();
    final c = Get.find<PricingController>();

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
        title: Text('Pricing',
            style: GoogleFonts.poppins(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: AppColors.dark)),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 8),
              Text(
                  c.listing.isAircraft
                      ? 'Set the base price for your aircraft rental.'
                      : 'Set the base price for your boat rental.',
                  style: GoogleFonts.poppins(
                      fontSize: 16, color: AppColors.grey)),
              const SizedBox(height: 20),

              Obx(() => _dropdown(
                hint: 'Minimum rental duration',
                value: c.minDuration.value,
                items: c.durations,
                onChanged: (v) => c.minDuration.value = v,
              )),
              const SizedBox(height: 16),
              Obx(() => _dropdown(
                hint: 'Maximum rental duration',
                value: c.maxDuration.value,
                items: c.durations,
                onChanged: (v) => c.maxDuration.value = v,
              )),
              const SizedBox(height: 16),

              // Per rental price — বাঁয়ে স্থায়ী $ , তাই শুধু সংখ্যা লিখলেই হবে
              TextField(
                controller: c.price,
                keyboardType: TextInputType.number,
                decoration: _boxDecoration('Per rental price').copyWith(
                  prefixText: '\$',
                  prefixStyle: GoogleFonts.poppins(
                      fontSize: 15, color: AppColors.black),
                ),
              ),

              Obx(() => c.error.value.isEmpty
                  ? const SizedBox.shrink()
                  : Padding(
                padding: const EdgeInsets.only(top: 12),
                child: Text(c.error.value,
                    style: const TextStyle(
                        color: AppColors.error, fontSize: 13)),
              )),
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

  Widget _dropdown({
    required String hint,
    required String? value,
    required List<String> items,
    required ValueChanged<String?> onChanged,
  }) {
    return DropdownButtonFormField2<String>(
      value: value,
      isExpanded: true,
      decoration: InputDecoration(
        labelText: hint,
        floatingLabelBehavior: FloatingLabelBehavior.auto,
        labelStyle: const TextStyle(color: AppColors.grey),
        floatingLabelStyle: const TextStyle(color: AppColors.grey),
        contentPadding:
        const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: Color(0xFFE6E6E6)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: Color(0xFFE6E6E6)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: Color(0xFFE6E6E6)),
        ),
      ),
      hint: Text(hint, style: const TextStyle(color: AppColors.grey)),
      iconStyleData: const IconStyleData(
        icon: Icon(Icons.keyboard_arrow_down, color: AppColors.black),
      ),
      dropdownStyleData: DropdownStyleData(
        maxHeight: 320,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: const Color(0xFFE6E6E6)),
        ),
        offset: const Offset(0, -4),
      ),
      menuItemStyleData: const MenuItemStyleData(
        height: 48,
        padding: EdgeInsets.symmetric(horizontal: 16),
      ),
      selectedItemBuilder: (context) {
        return items.map((e) {
          return Container(
            alignment: Alignment.centerLeft,
            child: Text(e,
                style:
                GoogleFonts.poppins(fontSize: 14, color: AppColors.dark)),
          );
        }).toList();
      },
      items: List.generate(items.length, (i) {
        final isLast = i == items.length - 1;
        return DropdownMenuItem<String>(
          value: items[i],
          child: Container(
            width: double.infinity,
            decoration: BoxDecoration(
              border: isLast
                  ? null
                  : const Border(
                bottom:
                BorderSide(color: Color(0xFFEEEEEE), width: 1),
              ),
            ),
            alignment: Alignment.centerLeft,
            child: Text(items[i], style: GoogleFonts.poppins(fontSize: 14)),
          ),
        );
      }),
      onChanged: onChanged,
    );
  }

  InputDecoration _boxDecoration(String label) {
    return InputDecoration(
      labelText: label,
      floatingLabelBehavior: FloatingLabelBehavior.auto,
      labelStyle: const TextStyle(color: AppColors.grey),
      floatingLabelStyle: const TextStyle(color: AppColors.grey),
      contentPadding:
      const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Color(0xFFE6E6E6)),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Color(0xFFE6E6E6)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Color(0xFFE6E6E6)),
      ),
    );
  }
}