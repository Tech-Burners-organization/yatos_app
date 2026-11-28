import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:yatos/config/app_colors.dart';
import 'package:yatos/features/user/home_screen/controller/rental_type_controller.dart';
import 'package:yatos/features/user/home_screen/model/listing_model.dart';

class RentalTypeScreen extends StatelessWidget {
  final ListingModel listing;
  const RentalTypeScreen({super.key, required this.listing});

  @override
  Widget build(BuildContext context) {
    final c = Get.put(RentalTypeController(listing));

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
        title: Text('Rental Type',
            style: GoogleFonts.poppins(
                fontSize: 16, fontWeight: FontWeight.w500, color: AppColors.dark)),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Obx(() => _optionTile(
                title: 'Self-Pilot',
                description: 'Confirm that you are qualified to operate the boat on your own.',
                selected: c.selectedType.value == RentalType.selfPilot,
                onTap: () => c.selectType(RentalType.selfPilot),
              )),
              const SizedBox(height: 20),
              Obx(() => _optionTile(
                title: 'With Captain',
                description: 'Need a captain? Add one to ensure a smooth and safe experience.',
                selected: c.selectedType.value == RentalType.withCaptain,
                onTap: () => c.selectType(RentalType.withCaptain),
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

  Widget _optionTile({
    required String title,
    required String description,
    required bool selected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 22,
            height: 22,
            margin: const EdgeInsets.only(top: 2),
            decoration: BoxDecoration(
              color: selected ? AppColors.userPrimary : Colors.white,
              borderRadius: BorderRadius.circular(5),
              border: Border.all(
                color: selected ? AppColors.userPrimary : const Color(0xFFCCCCCC),
                width: 1.5,
              ),
            ),
            child: selected
                ? const Icon(Icons.check, color: Colors.white, size: 14)
                : null,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: GoogleFonts.poppins(
                        fontSize: 15, fontWeight: FontWeight.w500, color: AppColors.black)),
                const SizedBox(height: 8),
                Text(description,
                    style: GoogleFonts.poppins(
                        fontSize: 14, color: AppColors.textColor, height: 1.4)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}