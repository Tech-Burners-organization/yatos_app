import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:yatos/config/app_colors.dart';
import 'package:yatos/features/user/home_screen/controller/booking_date_controller.dart';
import 'package:yatos/features/user/home_screen/model/listing_model.dart';

class BookingDateScreen extends StatelessWidget {
  final ListingModel listing;
  const BookingDateScreen({super.key, required this.listing});

  static const _weekdays = ['MON', 'TUE', 'WED', 'THU', 'FRI', 'SAT', 'SUN'];

  @override
  Widget build(BuildContext context) {
    final c = Get.put(BookingDateController(listing));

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
        title: Text('Booking Slot',
            style: GoogleFonts.poppins(
                fontSize: 16, fontWeight: FontWeight.w500, color: AppColors.dark)),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // মাসের শিরোনাম < June 2025 >
              Obx(() => Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    onTap: c.prevMonth,
                    child: const Icon(Icons.chevron_left, color: AppColors.dark),
                  ),
                  Text(c.monthLabel,
                      style: GoogleFonts.poppins(
                          fontSize: 16, fontWeight: FontWeight.w500, color: AppColors.black)),
                  GestureDetector(
                    onTap: c.nextMonth,
                    child: const Icon(Icons.chevron_right, color: AppColors.dark),
                  ),
                ],
              )),
              const SizedBox(height: 16),

              // বার-এর নাম
              Row(
                children: _weekdays
                    .map((w) => Expanded(
                  child: Center(
                    child: Text(w,
                        style: GoogleFonts.poppins(
                            fontSize: 14, fontWeight: FontWeight.w400, color: AppColors.black)),
                  ),
                ))
                    .toList(),
              ),
              const SizedBox(height: 10),

              // তারিখের গ্রিড (৬ সারি)
              Obx(() {
                final cells = c.cells;
                return Column(
                  children: List.generate(6, (row) {
                    return Row(
                      children: List.generate(7, (col) {
                        final cell = cells[row * 7 + col];
                        return Expanded(child: _dayCell(c, cell));
                      }),
                    );
                  }),
                );
              }),
              const SizedBox(height: 30),

              // লেজেন্ড
              Row(
                children: [
                  _legend(const Color(0xFFEDEDF9), 'Available'),
                  const SizedBox(width: 20),
                  _legend(const Color(0xFFC7C7C7), 'Booked'),
                  const SizedBox(width: 20),
                  _legend(const Color(0xFFF6C8C0), 'Unavailable'),
                ],
              ),
              const SizedBox(height: 20),

              // ── Chosen Days — শুধু date select করা হলে দেখাবে ──
              Obx(() {
                if (c.rangeStart.value == null) {
                  return const SizedBox.shrink();
                }
                return TextFormField(
                  readOnly: true,
                  controller: TextEditingController(text: '${c.chosenDays} days'),
                  style: GoogleFonts.poppins(fontSize: 14, color: AppColors.black),
                  decoration: InputDecoration(
                    labelText: 'Chosen Days',
                    floatingLabelBehavior: FloatingLabelBehavior.always,
                    labelStyle: GoogleFonts.poppins(fontSize: 14, color: AppColors.grey),
                    contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: Color(0xFFE6E6E6)),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: Color(0xFFE6E6E6)),
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: Color(0xFFE6E6E6)),
                    ),
                  ),
                );
              }),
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

  Widget _dayCell(BookingDateController c, CalCell cell) {
    final d = cell.date;

    // ── prev/next month এর faded date-ও round background পাবে ──
    if (!cell.inMonth) {
      return SizedBox(
        height: 46,
        child: Center(
          child: Container(
            width: 40,
            height: 40,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: const Color(0xFFF0F0F0),
              shape: BoxShape.circle,
            ),
            child: Text('${d.day}',
                style: GoogleFonts.poppins(fontSize: 14, color: const Color(0xFF919191))),
          ),
        ),
      );
    }

    final status = c.statusFor(d);
    final edge = c.isEdge(d);
    final between = c.isBetween(d);

    // ── আসল multi-day range আছে কিনা (single-day select এ কোনো band দেখাবে না) ──
    final hasRange = c.rangeStart.value != null &&
        c.rangeEnd.value != null &&
        !c.isSameDay(c.rangeStart.value!, c.rangeEnd.value!);

    final bandLeft = hasRange && (between || c.isRangeEnd(d));
    final bandRight = hasRange && (between || c.isRangeStart(d));

    Color circleColor;
    Color textColor;
    switch (status) {
      case DayStatus.booked:
        circleColor = const Color(0xFFC5C9CD);
        textColor = AppColors.dark;
        break;
      case DayStatus.unavailable:
        circleColor = const Color(0xFFFDDFD9);
        textColor = Color(0xFFAF5745);
        break;
      case DayStatus.available:
        circleColor = edge
            ? AppColors.userPrimary
            : (between ? const Color(0xFFBDB7FB) : const Color(0xFFF0EEFE));
        textColor = edge ? Colors.white : AppColors.dark;
        break;
    }

    return GestureDetector(
      onTap: () => c.onTapDate(d),
      behavior: HitTestBehavior.opaque,
      child: SizedBox(
        height: 46,
        child: Stack(
          alignment: Alignment.center,
          children: [
            if (status == DayStatus.available && hasRange)
              Row(
                children: [
                  Expanded(
                    child: Container(
                      height: 40,
                      color: bandLeft ? const Color(0xFFBDB7FB) : Colors.transparent,
                    ),
                  ),
                  Expanded(
                    child: Container(
                      height: 40,
                      color: bandRight ? const Color(0xFFBDB7FB) : Colors.transparent,
                    ),
                  ),
                ],
              ),
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(shape: BoxShape.circle, color: circleColor),
              alignment: Alignment.center,
              child: Text('${d.day}',
                  style: GoogleFonts.poppins(
                      fontSize: 14, fontWeight: FontWeight.w400, color: textColor)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _legend(Color color, String label) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 18,
          height: 18,
          decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(5)),
        ),
        const SizedBox(width: 5),
        Text(label, style: GoogleFonts.poppins(fontSize: 14, color: AppColors.black)),
      ],
    );
  }
}