import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:yatos/config/app_colors.dart';
import 'package:yatos/features/user/home_screen/controller/booking_controller.dart';
import 'package:yatos/features/user/home_screen/model/listing_model.dart';
import 'package:yatos/features/user/home_screen/view/extra_service_screen.dart';

class BookingInformationScreen extends StatelessWidget {
  final ListingModel listing;
  const BookingInformationScreen({super.key, required this.listing});

  @override
  Widget build(BuildContext context) {
    final c = Get.put(BookingController(listing));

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
        title: Text('Booking information',
            style: GoogleFonts.poppins(
                fontSize: 16, fontWeight: FontWeight.w500, color: AppColors.dark)),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
          child: Obx(() => DropdownButtonFormField2<int>(
            value: c.passengers.value,
            isExpanded: true,
            decoration: InputDecoration(
              labelText: 'Number of passengers',
              floatingLabelBehavior: FloatingLabelBehavior.auto,
              labelStyle: GoogleFonts.poppins(fontSize: 14, color: AppColors.grey),
              floatingLabelStyle: GoogleFonts.poppins(fontSize: 14, color: AppColors.grey),
              contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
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
            ),
            iconStyleData: const IconStyleData(
              icon: Icon(Icons.keyboard_arrow_down, color: AppColors.black),
            ),
            dropdownStyleData: DropdownStyleData(
              maxHeight: 320,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: const Color(0xFFE6E6E6)),
              ),
              offset: const Offset(0, -4),
            ),
            menuItemStyleData: const MenuItemStyleData(
              height: 48,
              padding: EdgeInsets.symmetric(horizontal: 16),
            ),
            items: c.passengerOptions
                .map((n) => DropdownMenuItem<int>(
              value: n,
              child: Text('$n Passengers', style: GoogleFonts.poppins(fontSize: 14)),
            ))
                .toList(),
            onChanged: (v) => c.passengers.value = v,
          )),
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
              onPressed: () {
                if (c.passengers.value == null) {
                  Get.snackbar('Incomplete', 'Please select number of passengers.');
                  return;
                }
                Get.to(() => ExtraServiceScreen(listing: listing));
              },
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