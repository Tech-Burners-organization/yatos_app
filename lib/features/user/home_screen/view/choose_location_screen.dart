import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:yatos/config/app_colors.dart';
import 'package:yatos/config/images_url.dart';
import 'package:yatos/features/user/home_screen/controller/choose_location_controller.dart';
import 'package:yatos/features/user/home_screen/model/listing_model.dart';

class ChooseLocationScreen extends StatelessWidget {
  final ListingModel listing;
  const ChooseLocationScreen({super.key, required this.listing});

  @override
  Widget build(BuildContext context) {
    final c = Get.put(ChooseLocationController(listing));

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
        title: Text('Choose Location',
            style: GoogleFonts.poppins(
                fontSize: 16, fontWeight: FontWeight.w500, color: AppColors.dark)),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ── Address row ──
              Row(
                children: [
                  SvgPicture.asset(ImagesLink.locationIcon, color: AppColors.userPrimary, height: 24),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text('Miami Marina, Fort Lauderdale, USA',
                        style: GoogleFonts.poppins(fontSize: 16, color: Color(0xFF2E2E2E))),
                  ),
                ],
              ),
              const SizedBox(height: 30),

              // ── Choose Pickup Location ──
              Text('Choose Pickup Location',
                  style: GoogleFonts.poppins(
                      fontSize: 16, fontWeight: FontWeight.w500, color: AppColors.black)),
              const SizedBox(height: 8),
              Obx(() => Column(
                children: ChooseLocationController.locationOptions
                    .map((opt) => _radioRow(
                  label: opt,
                  selected: c.selectedPickup.value == opt,
                  onTap: () => c.selectPickup(opt),
                ))
                    .toList(),
              )),
              const SizedBox(height: 16),

              // ── Choose Drop-off Location ──
              Text('Choose Drop-off Location',
                  style: GoogleFonts.poppins(
                      fontSize: 16, fontWeight: FontWeight.w500, color: AppColors.black)),
              const SizedBox(height: 8),
              Obx(() => Column(
                children: ChooseLocationController.locationOptions
                    .map((opt) => _radioRow(
                  label: opt,
                  selected: c.selectedDropoff.value == opt,
                  onTap: c.samePickupDropoff.value
                      ? null
                      : () => c.selectDropoff(opt),
                  disabled: c.samePickupDropoff.value,
                ))
                    .toList(),
              )),
              const SizedBox(height: 12),

              // ── Same pick up and drop off ──
              Obx(() => GestureDetector(
                onTap: () => c.toggleSame(!c.samePickupDropoff.value),
                behavior: HitTestBehavior.opaque,
                child: Row(
                  children: [
                    Container(
                      width: 20,
                      height: 20,
                      decoration: BoxDecoration(
                        color: c.samePickupDropoff.value ? AppColors.userPrimary : Colors.white,
                        borderRadius: BorderRadius.circular(6),
                        border: Border.all(
                          color: c.samePickupDropoff.value
                              ? AppColors.userPrimary
                              : const Color(0xFFCCCCCC),
                          width: 1.5,
                        ),
                      ),
                      child: c.samePickupDropoff.value
                          ? const Icon(Icons.check, color: Colors.white, size: 14)
                          : null,
                    ),
                    const SizedBox(width: 10),
                    Text('Same pick up and drop off',
                        style: GoogleFonts.poppins(fontSize: 16, color: AppColors.black)),
                  ],
                ),
              )),
            ],
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
          child: SizedBox(
            height: 52,
            width: double.infinity,
            child: ElevatedButton(
              onPressed: c.onContinue,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.userPrimary,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              ),
              child: Text('Continue',
                  style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w500)),
            ),
          ),
        ),
      ),
    );
  }

  Widget _radioRow({
    required String label,
    required bool selected,
    required VoidCallback? onTap,
    bool disabled = false,
  }) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label,
                style: GoogleFonts.poppins(
                    fontSize: 16,
                    color: disabled ? const Color(0xFFB0B0B0) : AppColors.textColor)),
            Container(
              width: 22,
              height: 22,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: selected ? AppColors.userPrimary : Colors.white,
                border: Border.all(
                  color: selected ? AppColors.userPrimary : Color(0xFFA5A5A5),
                  width: 1.5,
                ),
              ),
              child: selected
                  ? const Icon(Icons.check, color: Colors.white, size: 14)
                  : null,
            ),
          ],
        ),
      ),
    );
  }
}