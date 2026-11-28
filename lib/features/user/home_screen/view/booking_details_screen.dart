import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:yatos/config/app_colors.dart';
import 'package:yatos/config/images_url.dart';
import 'package:yatos/features/user/home_screen/controller/booking_controller.dart';
import 'package:yatos/features/user/home_screen/model/listing_model.dart';
import 'package:yatos/features/user/home_screen/view/add_card_sheet.dart';
import 'package:yatos/features/user/home_screen/view/booking_success_screen.dart';
import 'package:yatos/features/user/home_screen/controller/booking_date_controller.dart';
import 'package:yatos/features/user/home_screen/controller/upload_document_controller.dart';
import 'package:yatos/features/user/home_screen/view/document_view_screen.dart';

class BookingDetailsScreen extends StatelessWidget {
  final ListingModel listing;
  const BookingDetailsScreen({super.key, required this.listing});

  @override
  Widget build(BuildContext context) {
    final c = Get.find<BookingController>();
    final dateC = Get.find<BookingDateController>();
    final docC = Get.find<UploadDocumentController>();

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
                fontSize: 16, fontWeight: FontWeight.w500, color: AppColors.dark)),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ───── boat ছবি + নাম ─────
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Image.asset(listing.image,
                        width: 126, height: 84, fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => Container(
                            width: 126, height: 84,
                            color: const Color(0xFFE6E6E6),
                            child: const Icon(Icons.sailing, color: AppColors.grey))),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(listing.title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: GoogleFonts.poppins(
                            fontSize: 16, fontWeight: FontWeight.w500, color: AppColors.black)),
                  ),
                ],
              ),
              const SizedBox(height: 18),

              // ───── Booking Details ─────
              _sectionTitle('Booking Details'),
              const SizedBox(height: 10),
              Obx(() => _line('Rental type', c.rentalTypeLabel.value)),
              Obx(() => _line('Booking date', _formatDateRange(dateC))),
              Obx(() => _line('Number of passengers', '${c.passengers.value ?? '-'}')),
              const SizedBox(height: 16),

              // ───── Client Document ─────
              _sectionTitle('Client Document'),
              const SizedBox(height: 10),
              Obx(() => Row(
                children: [
                  _docThumb(docC.slots[0]),
                  const SizedBox(width: 12),
                  _docThumb(docC.slots[1]),
                ],
              )),
              const SizedBox(height: 16),

              // ───── Location ─────
              _sectionTitle('Location'),
              const SizedBox(height: 10),
              Text('Miami Marina, Fort Lauderdale, USA',
                  style: GoogleFonts.poppins(
                      fontSize: 14, fontWeight: FontWeight.w500, color: const Color(0xFF2E2E2E))),
              const SizedBox(height: 10),
              _line('Pickup Location', 'Miami Beach'),
              _line('Drop-off Location', 'Miami Beach'),
              const SizedBox(height: 16),

              // ───── Extra Service ─────
              _sectionTitle('Extra Service'),
              const SizedBox(height: 8),
              Obx(() => Column(
                children: BookingController.services
                    .where((s) => c.selectedServices.contains(s.title))
                    .map((s) => _line(s.title, '\$${s.price.toInt()}'))
                    .toList(),
              )),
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
                child: Obx(() => Column(
                  children: [
                    _summaryLine('Rental Price',
                        '\$${(listing.pricePerDay * dateC.chosenDays).toInt()}',
                        note: '(\$${listing.pricePerDay.toInt()}*${dateC.chosenDays} day)'),
                    const SizedBox(height: 10),
                    _summaryLine('Extra Service', '\$${c.extraServiceTotal.toInt()}'),
                    const SizedBox(height: 10),
                    _summaryLine('Cleaning service charge',
                        '\$${BookingController.cleaningServiceCharge.toInt()}'),
                    const SizedBox(height: 10),
                    const Divider(height: 1, color: Color(0xFFE6E6E6)),
                    const SizedBox(height: 10),
                    _summaryLine('Sub Total',
                        '\$${(listing.pricePerDay * dateC.chosenDays + c.extraServiceTotal + BookingController.cleaningServiceCharge).toInt()}',
                        bold: true),
                  ],
                )),
              ),
              const SizedBox(height: 16),

              // ───── Payment Method ─────
              _sectionTitle('Payment Method'),
              const SizedBox(height: 10),
              Obx(() => c.cards.isEmpty
                  ? _emptyPaymentState()
                  : Column(
                children: [
                  for (int i = 0; i < c.cards.length; i++) ...[
                    _cardTile(c, i),
                    const SizedBox(height: 16),
                  ],
                  Align(
                    alignment: Alignment.centerRight,
                    child: GestureDetector(
                      onTap: () => Get.bottomSheet(
                        const AddCardSheet(),
                        isScrollControlled: true,
                        backgroundColor: Colors.transparent,
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.add, size: 16, color: Color(0xFF6558F5)),
                          const SizedBox(width: 4),
                          Text('Add Card',
                              style: GoogleFonts.poppins(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w400,
                                  color: const Color(0xFF6558F5))),
                        ],
                      ),
                    ),
                  ),
                ],
              )),
              const SizedBox(height: 22),

              // ───── Confirm button ─────
              SizedBox(
                height: 52,
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    if (!c.canConfirm) {
                      Get.snackbar('Payment method required',
                          'Please add or select a card before confirming.');
                      return;
                    }
                    c.onConfirm();
                    Get.to(() => BookingSuccessScreen(listing: listing));
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.userPrimary,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  ),
                  child: Text('Confirm',
                      style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w500)),
                ),
              ),
              const SizedBox(height: 18),

              // ───── Terms text ─────
              RichText(
                textAlign: TextAlign.center,
                text: TextSpan(
                  style: GoogleFonts.poppins(fontSize: 11, color: AppColors.textColor, height: 1.5),
                  children: [
                    const TextSpan(text: 'Booking confirms acceptance of our '),
                    TextSpan(
                      text: 'Cancellation Policy',
                      style: const TextStyle(
                          color: AppColors.userPrimary),
                      recognizer: TapGestureRecognizer()..onTap = () {},
                    ),
                    const TextSpan(text: '.\nFor data practices, see our '),
                    TextSpan(
                      text: 'Terms',
                      style: const TextStyle(
                          color: AppColors.userPrimary),
                      recognizer: TapGestureRecognizer()..onTap = () {},
                    ),
                    const TextSpan(text: ' & '),
                    TextSpan(
                      text: 'Privacy Policy',
                      style: const TextStyle(
                          color: AppColors.userPrimary),
                      recognizer: TapGestureRecognizer()..onTap = () {},
                    ),
                    const TextSpan(text: '.'),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _sectionTitle(String t) => Text(t,
      style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w500, color: AppColors.black));

  Widget _line(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: GoogleFonts.poppins(fontSize: 14, color: AppColors.grey)),
          Text(value,
              style: GoogleFonts.poppins(
                  fontSize: 14, fontWeight: FontWeight.w500, color: AppColors.black)),
        ],
      ),
    );
  }

  Widget _summaryLine(String label, String value, {String? note, bool bold = false}) {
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
              Text(note, style: GoogleFonts.poppins(fontSize: 11, color: AppColors.grey)),
          ],
        ),
        Text(value,
            style: GoogleFonts.poppins(
                fontSize: 14, fontWeight: FontWeight.w500, color: AppColors.black)),
      ],
    );
  }

  Widget _docThumb(UploadDocSlot slot) {
    final file = slot.file.value;
    final box = Container(
      width: 74,
      height: 74,
      decoration: BoxDecoration(
        color: const Color(0xFFF9F9F9),
        border: Border.all(color: const Color(0xFFE5E5E5), width: 1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: file != null
          ? ClipRRect(
        borderRadius: BorderRadius.circular(7),
        child: Image.file(file, width: 64, height: 42, fit: BoxFit.fitWidth),
      )
          : const Icon(Icons.image_outlined, color: AppColors.grey),
    );

    if (file == null) return box;
    return GestureDetector(
      onTap: () => Get.to(() => DocumentViewScreen(file: file)),
      child: box,
    );
  }

  Widget _cardTile(BookingController c, int index) {
    final card = c.cards[index];
    final selected = c.selectedCardIndex.value == index;
    return GestureDetector(
      onTap: () => c.selectCard(index),
      child: Container(
        height: 62,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        decoration: BoxDecoration(
          color: const Color(0xFFF0EEFE),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Row(
          children: [
            Image.asset(card.brandImage,
                width: 43,
                fit: BoxFit.contain,
                errorBuilder: (_, __, ___) => Container(
                  width: 43,
                  decoration: BoxDecoration(
                    color: _brandColor(card.brand),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  alignment: Alignment.center,
                  child: Text(card.brand,
                      style: GoogleFonts.poppins(
                          fontSize: 7, fontWeight: FontWeight.w700, color: Colors.white)),
                )),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(card.holderName,
                      style: GoogleFonts.poppins(
                          fontSize: 14, fontWeight: FontWeight.w400, color: AppColors.black)),
                  RichText(
                    text: TextSpan(
                      style: GoogleFonts.poppins(fontSize: 12, color: AppColors.grey),
                      children: [
                        const TextSpan(text: '**** **** **** ',style: TextStyle(color: AppColors.userPrimary,)),
                        TextSpan(
                          text: card.last4,
                          style: TextStyle(
                              color: AppColors.userPrimary, fontWeight: FontWeight.w500),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              selected ? Icons.check_circle : Icons.radio_button_unchecked,
              color: selected ? AppColors.userPrimary : const Color(0xFFA5A5A5),
              size: 24,
            ),
          ],
        ),
      ),
    );
  }

  String _formatDateRange(BookingDateController dateC) {
    final start = dateC.rangeStart.value;
    if (start == null) return 'TBD';
    final end = dateC.rangeEnd.value;

    String fmt(DateTime d) => '${d.day} ${_monthName(d.month)},${d.year}';

    if (end == null || dateC.isSameDay(start, end)) {
      return fmt(start);
    }
    return '${fmt(start)} to ${fmt(end)}';
  }

  String _monthName(int m) {
    const months = [
      'January','February','March','April','May','June',
      'July','August','September','October','November','December'
    ];
    return months[m - 1];
  }

  Widget _emptyPaymentState() {
    return GestureDetector(
      onTap: () => Get.bottomSheet(
        const AddCardSheet(),
        isScrollControlled: true,
        backgroundColor: Colors.transparent,
      ),
      child: Container(
        height: 52,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          color: const Color(0xFFF9F9F9),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Row(
          children: [
            Image.asset(ImagesLink.visa, width: 28, height: 18),
            const SizedBox(width: 6),
            Image.asset(ImagesLink.mastercard, width: 28, height: 18),
            const Spacer(),
            Text('Add Card',
                style: GoogleFonts.poppins(
                    fontSize: 14, fontWeight: FontWeight.w400, color: const Color(0xFF6558F5))),
          ],
        ),
      ),
    );
  }

  Color _brandColor(String brand) {
    switch (brand) {
      case 'VISA':
        return const Color(0xFF1A1F71);
      case 'MASTERCARD':
        return const Color(0xFFEB001B);
      default:
        return AppColors.grey;
    }
  }
}