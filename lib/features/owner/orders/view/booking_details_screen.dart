import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:yatos/config/app_colors.dart';
import 'package:yatos/config/images_url.dart';
import 'package:yatos/features/owner/orders/controller/orders_controller.dart';
import 'package:yatos/features/owner/orders/model/booking.dart';
import 'package:yatos/features/owner/orders/view/license_view_screen.dart';
import 'package:yatos/features/owner/orders/view/reject_booking_sheet.dart';
import 'package:yatos/features/owner/orders/view/verify_booking_screen.dart';
import 'package:yatos/services/app_theme_service.dart';

class BookingDetailsScreen extends StatelessWidget {
  final Booking booking;
  const BookingDetailsScreen({super.key, required this.booking});

  @override
  Widget build(BuildContext context) {
    final theme = Get.find<AppThemeService>();
    final c = Get.find<OrdersController>();
    final b = booking;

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
        title: Text('Booking Details',
            style: GoogleFonts.poppins(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: AppColors.dark)),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ───── boat ছবি + নাম + status ─────
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Image.asset(b.boatImage,
                        width: 84, height: 84, fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => Container(
                            width: 84,
                            height: 84,
                            color: const Color(0xFFE6E6E6),
                            child: const Icon(Icons.sailing,
                                color: AppColors.grey))),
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
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                                color: AppColors.black)),
                        const SizedBox(height: 10),
                        _statusBadge(c, b),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),

              // ───── Rental User ─────
              Text('Rental User',
                  style: GoogleFonts.poppins(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: AppColors.black)),
              const SizedBox(height: 10),
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: const Color(0xFFFBF6EA),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 22,
                      backgroundColor: const Color(0xFFE6E6E6),
                      backgroundImage: AssetImage(b.guestImage),
                      onBackgroundImageError: (_, __) {},
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(b.guestName,
                              style: GoogleFonts.poppins(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                  color: AppColors.black)),
                          Text('Renters',
                              style: GoogleFonts.poppins(
                                  fontSize: 12, color: AppColors.grey)),
                        ],
                      ),
                    ),
                    // চ্যাট আইকন
                    CircleAvatar(
                      radius: 20,
                      backgroundColor: theme.primary,
                      child: SvgPicture.asset(ImagesLink.bubbleChat, height: 24,),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // ───── Share code ─────
              Container(
                padding:
                const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
                decoration: BoxDecoration(
                  color: const Color(0xFFF0F0F0),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Share this code with your boat renter',
                        style: GoogleFonts.poppins(
                            fontSize: 12, color: AppColors.black)),
                    Text(b.shareCode,
                        style: GoogleFonts.poppins(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: AppColors.black)),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // ───── Booking Information ─────
              _sectionTitle('Booking Information'),
              const SizedBox(height: 10),
              _line('Booking ID', b.bookingId),
              _line('Booking date', b.bookingDate),
              _line('Arrival Time', b.arrivalTime),
              _line('Number of passengers', '${b.passengers}'),
              _line('Boat type', b.boatType),
              _line('Rental type', b.rentalType),
              // ───── Seat Availability (Per Seat + New Request) ─────
              if (b.isPerSeat && b.status == BookingStatus.newRequest) ...[
                const SizedBox(height: 10),
                _seatAvailability(theme, b),
              ],
              const SizedBox(height: 16),

              // ───── Driving License ─────
              _sectionTitle("Client's Driving License"),
              const SizedBox(height: 10),
              Row(
                children: [
                  _licenseThumb(b, 0),
                  const SizedBox(width: 12),
                  _licenseThumb(b, 1),
                ],
              ),
              const SizedBox(height: 16),

              // ───── Location ─────
              _sectionTitle('Location'),
              const SizedBox(height: 12),
              Text(b.address,
                  style: GoogleFonts.poppins(
                      fontSize: 14, fontWeight: FontWeight.w500, color: Color(0xFF2E2E2E))),
              const SizedBox(height: 10),
              _line('Pickup Location', b.pickup),
              _line('Drop-off Location', b.dropOff),
              const SizedBox(height: 20),

              // ───── Extra Service ─────
              _sectionTitle('Extra Service'),
              const SizedBox(height: 8),
              _line(b.extraService, b.extraServicePrice),
              const SizedBox(height: 16),

              // ───── Order Summary ─────
              _sectionTitle('Order Summary'),
              const SizedBox(height: 10),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFFF9F9F9),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Column(
                  children: [
                    _summaryLine('Rental Price', b.rentalPrice,
                        note: b.rentalPriceNote),
                    const SizedBox(height: 10),
                    _summaryLine('Extra Service', b.extraServicePrice),
                    const SizedBox(height: 10),
                    _summaryLine('Cleaning service charge', b.cleaningCharge),
                    const SizedBox(height: 10),
                    const Divider(height: 1, color: Color(0xFFE6E6E6)),
                    const SizedBox(height: 10),
                    _summaryLine('Sub Total', b.subTotal, bold: true),
                  ],
                ),
              ),

              // ───── Renters Review (শুধু Completed হলে) ─────
              if (b.status == BookingStatus.completed) ...[
                const SizedBox(height: 20),
                _sectionTitle('Renters Review'),
                const SizedBox(height: 12),
                Row(
                  children: [
                    CircleAvatar(
                      radius: 20,
                      backgroundColor: const Color(0xFFE6E6E6),
                      backgroundImage: AssetImage(b.guestImage),
                      onBackgroundImageError: (_, __) {},
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(b.guestName,
                              style: GoogleFonts.poppins(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w400,
                                  color: AppColors.black)),
                          Row(
                            children: [
                              ...List.generate(
                                int.tryParse(b.reviewRating) ?? 5,
                                    (_) => const Icon(Icons.star,
                                    color: Color(0xFFFFC107), size: 14),
                              ),
                              const SizedBox(width: 6),
                              Container(
                                width: 1,
                                height: 12,
                                color: AppColors.grey,
                              ),
                              const SizedBox(width: 6),
                              Text(b.reviewTime,
                                  style: GoogleFonts.poppins(
                                      fontSize: 12, color: AppColors.grey)),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Text(b.reviewText,
                    style: GoogleFonts.poppins(
                        fontSize: 12, height: 1.5, color: AppColors.black)),
              ],

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),

      // ───── নিচের বোতাম — status অনুযায়ী ─────
      bottomNavigationBar: _bottomButtons(theme, c, b),
    );
  }

  // status অনুযায়ী নিচের বোতাম
  Widget? _bottomButtons(
      AppThemeService theme, OrdersController c, Booking b) {
    return Obx(() {
      // b.status বদলালে refresh হয় (all.refresh এর কারণে)
      c.all.length; // Obx কে b এর সাথে বাঁধতে
      final status = b.status;

      Widget wrap(Widget child) => SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
          child: child,
        ),
      );

      Widget filledBtn(String label, VoidCallback onTap) => SizedBox(
        height: 52,
        width: double.infinity,
        child: ElevatedButton(
          onPressed: onTap,
          style: ElevatedButton.styleFrom(
            backgroundColor: theme.primary,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
          ),
          child: Text(label,
              style: GoogleFonts.poppins(
                  fontSize: 16, fontWeight: FontWeight.w500)),
        ),
      );

      switch (status) {
        case BookingStatus.newRequest:
        // Accept + Reject পাশাপাশি
          return wrap(Row(
            children: [
              Expanded(
                child: SizedBox(
                  height: 52,
                  child: ElevatedButton(
                    onPressed: () => c.accept(b),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: theme.primary,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    child: Text('Accept',
                        style: GoogleFonts.poppins(
                            fontSize: 16, fontWeight: FontWeight.w500)),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: SizedBox(
                  height: 52,
                  child: ElevatedButton(
                    onPressed: () => _openRejectSheet(c, b),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFFDE8E4),
                      foregroundColor: const Color(0xFFF67A61),
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    child: Text('Reject',
                        style: GoogleFonts.poppins(
                            fontSize: 16, fontWeight: FontWeight.w500)),
                  ),
                ),
              ),
            ],
          ));

        case BookingStatus.upcoming:
          return wrap(filledBtn('Mark as Picked', () {
            Get.to(() => VerifyBookingScreen(
              onVerified: () {
                c.markPicked(b);
                Get.back();
              },
            ));
          }));
        case BookingStatus.picked:
          // return const SizedBox.shrink();
          return wrap(filledBtn('Mark as Dropped', () => c.markDropped(b)));
        case BookingStatus.dropped:
          return wrap(
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Text(
                'You have successfully accepted the return of the boat ${b.guestName}.',
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: const Color(0xFF35C75A),
                ),
              ),
            ),
          );
        case BookingStatus.completed:
          return const SizedBox.shrink();
        case BookingStatus.cancelled:
        case BookingStatus.rejected:
          return const SizedBox.shrink(); // কোনো বোতাম নেই
      }
    });
  }

  // Reject চাপলে Confirmation sheet খোলে
  void _openRejectSheet(OrdersController c, Booking b) {
    Get.bottomSheet(
      RejectBookingSheet(
        onSubmit: (reason) {
          c.reject(b, reason: reason);
          Get.back(); // sheet বন্ধ
          Get.back(); // details থেকে তালিকায় ফেরত
        },
      ),
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
    );
  }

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

  Widget _licenseThumb(Booking b, int index) {
    final hasImg = index < b.licenseImages.length;
    final thumb = Container(
      width: 74,
      height: 74,
      decoration: BoxDecoration(
        color: const Color(0xFFF9F9F9),
        border: Border.all(color: const Color(0xFFE5E5E5), width: 1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: hasImg
          ? ClipRRect(
        borderRadius: BorderRadius.circular(7),
        child: Image(
          image: AssetImage(b.licenseImages[index]),
          width: 64,
          height: 42,
          fit: BoxFit.fitWidth,
        ),
      )
          : const Icon(Icons.image_outlined, color: AppColors.grey),
    );

    if (!hasImg) return thumb;
    return GestureDetector(
      onTap: () => Get.to(
              () => LicenseViewScreen(imagePath: b.licenseImages[index])),
      child: thumb,
    );
  }

  Widget _sectionTitle(String t) => Text(t,
      style: GoogleFonts.poppins(
          fontSize: 16,
          fontWeight: FontWeight.w500,
          color: AppColors.black));

  Widget _line(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label,
              style:
              GoogleFonts.poppins(fontSize: 14, color: AppColors.grey)),
          Text(value,
              style: GoogleFonts.poppins(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: AppColors.black)),
        ],
      ),
    );
  }

  Widget _summaryLine(String label, String value,
      {String? note, bool bold = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label,
                style: GoogleFonts.poppins(
                    fontSize: 14,
                    fontWeight: bold ? FontWeight.w600 : FontWeight.w400,
                    color: AppColors.black)),
            if (note != null)
              Text(note,
                  style: GoogleFonts.poppins(
                      fontSize: 11, color: AppColors.grey)),
          ],
        ),
        Text(value,
            style: GoogleFonts.poppins(
                fontSize: 14,
                fontWeight: bold ? FontWeight.w500 : FontWeight.w500,
                color: AppColors.black)),
      ],
    );
  }

  Widget _seatAvailability(AppThemeService theme, Booking b) {
    Widget row(String label, String value, {Color? valueColor}) => Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label,
              style: GoogleFonts.poppins(
                  fontSize: 12, color: AppColors.grey)),
          Text(value,
              style: GoogleFonts.poppins(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: valueColor ?? AppColors.black)),
        ],
      ),
    );

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFF5F5F5),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Seat Availability',
              style: GoogleFonts.poppins(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: AppColors.black)),
          const SizedBox(height: 6),
          row(b.isAircraft ? 'Aircraft Capacity' : 'Boat Capacity',
              '${b.boatCapacity} seats'),
          row('Booked Seats', '${b.bookedSeats}'),
          row('Remaining Seats', '${b.remainingSeats}',
              valueColor: const Color(0xFF12A01B)),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: b.bookedFraction,
              minHeight: 5,
              backgroundColor: const Color(0xFFE6E6E6),
              valueColor: AlwaysStoppedAnimation(theme.primary),
            ),
          ),
        ],
      ),
    );
  }
}