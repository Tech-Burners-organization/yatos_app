import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:yatos/config/app_colors.dart';
import 'package:yatos/config/images_url.dart';
import 'package:yatos/features/user/home_screen/controller/booking_controller.dart';
import 'package:yatos/features/user/home_screen/model/listing_model.dart';
import 'package:yatos/features/user/my_bookings/controller/my_bookings_controller.dart';
import 'package:yatos/features/user/my_bookings/model/user_booking.dart';
import 'package:yatos/features/user/my_bookings/view/user_booking_details_screen.dart';
import 'package:yatos/features/user/navigationbar/user_navigationbar_controller.dart';

class BookingSuccessScreen extends StatelessWidget {
  final ListingModel listing;
  const BookingSuccessScreen({super.key, required this.listing});

  @override
  Widget build(BuildContext context) {
    final c = Get.find<BookingController>();

    return Scaffold(
      backgroundColor: const Color(0xFF9E96F9),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
          child: Column(
            children: [
              Align(
                alignment: Alignment.topRight,
                child: GestureDetector(
                  onTap: () => Get.until((route) => route.isFirst),
                  child: const Icon(Icons.close, color: Colors.white),
                ),
              ),
              const SizedBox(height: 40),

              Image.asset(
                ImagesLink.successWhite,
                width: 90,
                errorBuilder: (_, __, ___) => const Icon(
                  Icons.check_circle,
                  size: 90,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 20),

              Text('Order Successful!',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.poppins(
                      fontSize: 18, fontWeight: FontWeight.w500, color: Colors.white)),
              const SizedBox(height: 8),

              Text(
                'Your booking has been completed successfully.',
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(
                    fontSize: 16, height: 1.5, color: Colors.white.withOpacity(0.9)),
              ),
              const SizedBox(height: 24),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  children: [
                    _row('Booking ID', c.bookingId.value),
                    _row('Booking date', c.bookingDateLabel.value),
                    _row('Arrival time', '09:30 AM'),
                    Obx(() => _row('Number of passengers', '${c.passengers.value ?? '-'}')),
                    const _staticRow('Boat type', 'Yacht'),
                    Obx(() => _row('Rental type', c.rentalTypeLabel.value)),
                  ],
                ),
              ),

              const Spacer(),

              SizedBox(
                height: 52,
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: () => _goToBookingDetails(c),
                  style: OutlinedButton.styleFrom(
                    backgroundColor: Colors.white,
                    side: BorderSide.none,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  ),
                  child: Text('View Booking Details',
                      style: GoogleFonts.poppins(
                          fontSize: 16, fontWeight: FontWeight.w500, color: AppColors.userPrimary)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ── "View Booking Details": My Booking list এ pending entry যোগ করে details এ যাওয়া ──
  void _goToBookingDetails(BookingController c) {
    final newBooking = UserBooking(
      boatTitle: listing.title,
      boatImage: listing.image,
      boatType: 'Yacht',
      ownerName: 'Ralph Edwards',
      ownerImage: ImagesLink.userSample,
      ownerRole: 'Boat Owner · Licensed',
      bookingDate: c.bookingDateLabel.value,
      arrivalTime: '09:30 AM',
      bookingId: c.bookingId.value,
      passengers: c.passengers.value ?? 0,
      rentalType: c.rentalTypeLabel.value,
      status: UserBookingStatus.pending,
    );

    if (Get.isRegistered<MyBookingsController>()) {
      Get.find<MyBookingsController>().all.insert(0, newBooking);
    }

    Get.until((route) => route.isFirst);
    if (Get.isRegistered<UserNavigationbarController>()) {
      Get.find<UserNavigationbarController>().changeTab(2); // My Booking tab
    }
    Get.to(() => UserBookingDetailsScreen(booking: newBooking));
  }

  Widget _row(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: GoogleFonts.poppins(fontSize: 14, color: AppColors.textColor)),
          Text(value,
              style: GoogleFonts.poppins(
                  fontSize: 14, fontWeight: FontWeight.w500, color: AppColors.black)),
        ],
      ),
    );
  }
}

class _staticRow extends StatelessWidget {
  final String label;
  final String value;
  const _staticRow(this.label, this.value);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: GoogleFonts.poppins(fontSize: 13, color: AppColors.grey)),
          Text(value,
              style: GoogleFonts.poppins(
                  fontSize: 13, fontWeight: FontWeight.w500, color: AppColors.black)),
        ],
      ),
    );
  }
}