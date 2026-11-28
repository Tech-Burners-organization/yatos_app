import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:yatos/config/app_colors.dart';
import 'package:yatos/config/images_url.dart';
import 'package:yatos/features/owner/listings/controller/complete_listing_controller.dart';
import 'package:yatos/services/app_theme_service.dart';

// Complete listing hub — boat হলে ৯টা section, aircraft হলে ৬টা (কম)
class CompleteListingScreen extends StatelessWidget {
  const CompleteListingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Get.find<AppThemeService>();
    final c = Get.find<CompleteListingController>();
    final listing = c.listing;
    final isAir = listing.isAircraft;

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
        title: Text(isAir ? 'Add a Aircraft' : 'Add a Boat',
            style: GoogleFonts.poppins(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: AppColors.black)),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 8),
              Center(
                child: Text(
                  isAir
                      ? 'Complete the required fields below to proceed with aircraft listing.'
                      : 'Complete the required fields below to proceed with boat listing.',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.poppins(
                      fontSize: 16, height: 1.4, color: AppColors.grey),
                ),
              ),
              const SizedBox(height: 20),

              // ───── হয়ে যাওয়া ৩টা (টিক + তীর, চাপলে আবার খুলবে) ─────
              _row(isAir ? 'Aircraft Information' : 'Boat Information',
                  done: true, onTap: c.openBoatInfo),
              _divider(),
              _row('Rental Information', done: true, onTap: c.openRental),
              _divider(),
              _row('Location', done: true, onTap: c.openLocation),
              _divider(),

              // ───── শুধু aircraft: Booking Settings (Location এর পরে) ─────
              if (isAir) ...[
                _row('Booking Settings', done: true, onTap: c.openBookingSettings),
                _divider(),
              ],

              // ───── Document (দুটোতেই) ─────
              Obx(() => _row('Document',
                  done: listing.documentDone.value, onTap: c.openDocument)),
              _divider(),

              // ───── শুধু boat: Equipment & Amenities ─────
              if (!isAir) ...[
                Obx(() => _row('Equipment & Amenities',
                    done: listing.equipmentDone.value,
                    onTap: c.openEquipment)),
                _divider(),
              ],

              // ───── Calendar (দুটোতেই) ─────
              Obx(() => _row('Calendar',
                  done: listing.calendarDone.value, onTap: c.openCalendar)),
              _divider(),

              // ───── শুধু boat: Booking Settings (Calendar এর পরে) ─────
              if (!isAir) ...[
                _row('Booking Settings', done: true, onTap: c.openBookingSettings),
                _divider(),
              ],

              // ───── Pricing (দুটোতেই) ─────
              Obx(() => _row('Pricing',
                  done: listing.pricingDone.value, onTap: c.openPricing)),

              // ───── শুধু boat: Experience + Extra Services ─────
              if (!isAir) ...[
                _divider(),
                Obx(() => _row('Experience Provide',
                    done: listing.experienceDone.value,
                    onTap: c.openExperience)),
                _divider(),
                Obx(() => _row('Extra Services',
                    done: listing.extraServicesDone.value,
                    onTap: c.openExtraServices)),
              ],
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
              onPressed: c.onSaveMyListing,
              style: ElevatedButton.styleFrom(
                backgroundColor: theme.primary,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              child: Text('Save My Listing',
                  style: GoogleFonts.poppins(
                      fontSize: 16, fontWeight: FontWeight.w500)),
            ),
          ),
        ),
      ),
    );
  }

  Widget _row(String title,
      {required bool done, required VoidCallback onTap}) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 16),
        child: Row(
          children: [
            Expanded(
              child: Text(title,
                  style: GoogleFonts.poppins(
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                      color: AppColors.black)),
            ),
            if (done) ...[
              _tickImage(),
              const SizedBox(width: 10),
            ],
            const Icon(Icons.chevron_right, color: AppColors.black, size: 22),
          ],
        ),
      ),
    );
  }

  Widget _tickImage() {
    return SvgPicture.asset(
      ImagesLink.checkmarkBadge,
      errorBuilder: (_, __, ___) => const Icon(
        Icons.check_circle,
        color: Color(0xFF35C75A),
        size: 22,
      ),
    );
  }

  Widget _divider() => const Divider(height: 1, color: Color(0xFFE6E6E6));
}