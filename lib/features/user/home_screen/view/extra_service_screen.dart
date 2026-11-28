import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:yatos/config/app_colors.dart';
import 'package:yatos/features/user/home_screen/controller/booking_controller.dart';
import 'package:yatos/features/user/home_screen/model/listing_model.dart';
import 'package:yatos/features/user/home_screen/view/booking_details_screen.dart';

class ExtraServiceScreen extends StatelessWidget {
  final ListingModel listing;
  const ExtraServiceScreen({super.key, required this.listing});

  @override
  Widget build(BuildContext context) {
    final c = Get.find<BookingController>();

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
        title: Text('Extra Service',
            style: GoogleFonts.poppins(
                fontSize: 16, fontWeight: FontWeight.w500, color: AppColors.dark)),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 14, 20, 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ...BookingController.services.map((s) => Obx(() {
                final selected = c.selectedServices.contains(s.title);
                return Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: GestureDetector(
                    onTap: () => c.toggleService(s.title),
                    behavior: HitTestBehavior.opaque,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 20,
                          height: 20,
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
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(s.title,
                                      style: GoogleFonts.poppins(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w500,
                                          color: AppColors.black)),
                                  Text('\$${s.price.toInt()}',
                                      style: GoogleFonts.poppins(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w500,
                                          color: AppColors.userPrimary)),
                                ],
                              ),
                              const SizedBox(height: 6),
                              Text(s.description,
                                  style: GoogleFonts.poppins(
                                      fontSize: 14, color: AppColors.textColor, height: 1.4)),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              })),

              Text('Special Request  ',
                  style: GoogleFonts.poppins(
                      fontSize: 14, fontWeight: FontWeight.w500, color: AppColors.black))
                  .paddedOptional(),
              const SizedBox(height: 8),
              TextField(
                maxLines: 4,
                onChanged: (v) => c.specialRequest.value = v,
                style: GoogleFonts.poppins(fontSize: 14, color: AppColors.black),
                decoration: InputDecoration(
                  hintText: 'Personalize Your Request',
                  hintStyle: GoogleFonts.poppins(fontSize: 14, color: AppColors.grey),
                  contentPadding: const EdgeInsets.all(14),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: const BorderSide(color: Color(0xFFE6E6E6)),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide(color: AppColors.userPrimary),
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: const BorderSide(color: Color(0xFFE6E6E6)),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
          child: SizedBox(
            height: 52,
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () => Get.to(() => BookingDetailsScreen(listing: listing)),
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
}

extension _TitleSpacing on Text {
  Widget paddedOptional() {
    return Row(
      children: [
        this,
        Text('(optional)',
            style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w500, color: AppColors.textColor)),
      ],
    );
  }
}