import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:yatos/config/app_colors.dart';
import 'package:yatos/config/images_url.dart';
import 'package:yatos/features/owner/listings/controller/calendar_controller.dart';
import 'package:yatos/features/owner/listings/model/listing_model.dart';
import 'package:yatos/services/app_theme_service.dart';

// Calendar — না-পাওয়া তারিখ বাছাই
class CalendarScreen extends StatelessWidget {
  const CalendarScreen({super.key});

  static const _weekdays = ['MON', 'TUE', 'WED', 'THU', 'FRI', 'SAT', 'SUN'];

  static const _band = Color(0xFFE4C67D);

  @override
  Widget build(BuildContext context) {
    final theme = Get.find<AppThemeService>();
    final c = Get.find<CalendarController>();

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
        title: Text('Calendar',
            style: GoogleFonts.poppins(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: AppColors.dark)),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                c.listing.isAircraft
                    ? 'By default, your aircraft is available at all times. Select dates to mark it unavailable. You can choose multiple days by selecting a range.'
                    : 'By default, your boat is available all of the time. Fill in the dates of the unavailability of your boat. By clicking on dates, you add an unavailability over several days.',
                style: GoogleFonts.poppins(
                    fontSize: 16, height: 1.5, color: AppColors.grey),
              ),
              const SizedBox(height: 16),

              // মাসের শিরোনাম < June 2025 >
              Obx(() => Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    onTap: c.prevMonth,
                    child: const Icon(Icons.chevron_left,
                        color: AppColors.dark),
                  ),
                  Text(c.monthLabel,
                      style: GoogleFonts.poppins(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          color: AppColors.black)),
                  GestureDetector(
                    onTap: c.nextMonth,
                    child: const Icon(Icons.chevron_right,
                        color: AppColors.dark),
                  ),
                ],
              )),
              const SizedBox(height: 12),

              // বার-এর নাম
              Row(
                children: _weekdays
                    .map((w) => Expanded(
                  child: Center(
                    child: Text(w,
                        style: GoogleFonts.poppins(
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                            color: AppColors.black)),
                  ),
                ))
                    .toList(),
              ),
              const SizedBox(height: 8),

              // তারিখের গ্রিড (৬ সারি)
              Obx(() {
                final cells = c.cells;
                return Column(
                  children: List.generate(6, (row) {
                    return Row(
                      children: List.generate(7, (col) {
                        final cell = cells[row * 7 + col];
                        return Expanded(child: _dayCell(theme, c, cell));
                      }),
                    );
                  }),
                );
              }),
              const SizedBox(height: 16),

              // লেজেন্ড
              _legend(const Color(0xFFFBF6EA), 'All Day Available'),
              const SizedBox(height: 12),
              _legend(theme.primary, 'Unavailable'),
              const SizedBox(height: 16),

              // chip তালিকা
              Obx(() => c.ranges.isEmpty
                  ? const SizedBox.shrink()
                  : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Unavailable date:',
                      style: GoogleFonts.poppins(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          color: AppColors.black)),
                  const SizedBox(height: 12),
                  ...c.ranges.map((r) => _chip(c, r)),
                ],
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

  Widget _dayCell(AppThemeService theme, CalendarController c, CalCell cell) {
    final d = cell.date;

    if (!cell.inMonth) {
      return SizedBox(
        height: 46,
        child: Center(
          child: Text('${d.day}',
              style: GoogleFonts.poppins(
                  fontSize: 13, color: const Color(0xFFCFCFCF))),
        ),
      );
    }

    final edge = c.isEdge(d);
    final between = c.isBetween(d);
    final isLast = c.lastTapped != null && c.isSameDay(c.lastTapped!, d);

    final bandLeft = between || c.isRangeEnd(d);
    final bandRight = between || c.isRangeStart(d);

    return GestureDetector(
      onTap: () => c.onTapDate(d),
      behavior: HitTestBehavior.opaque,
      child: SizedBox(
        height: 46,
        child: Stack(
          alignment: Alignment.center,
          clipBehavior: Clip.none,
          children: [
            Row(
              children: [
                Expanded(
                  child: Container(
                    height: 40,
                    color: bandLeft
                        ? const Color(0xFFF5E9CE)
                        : Colors.transparent,
                  ),
                ),
                Expanded(
                  child: Container(
                    height: 40,
                    color: bandRight
                        ? const Color(0xFFF5E9CE)
                        : Colors.transparent,
                  ),
                ),
              ],
            ),
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: edge
                    ? theme.primary
                    : (between
                    ? const Color(0xFFF5E9CE)
                    : const Color(0xFFFBF6EA)),
              ),
              alignment: Alignment.center,
              child: Text('${d.day}',
                  style: GoogleFonts.poppins(
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      color: edge ? Colors.white : AppColors.dark)),
            ),
            if (isLast)
              Positioned(
                top: -28,
                child: _tooltip(),
              ),
          ],
        ),
      ),
    );
  }

  Widget _tooltip() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            color: _band,
            borderRadius: BorderRadius.circular(6),
          ),
          child: Text('unavailable',
              style: GoogleFonts.poppins(
                  fontSize: 12, color: AppColors.black)),
        ),
        Transform.translate(
          offset: const Offset(0, -4),
          child: Transform.rotate(
            angle: 0.785398,
            child: Container(width: 8, height: 8, color: _band),
          ),
        ),
      ],
    );
  }

  Widget _legend(Color color, String label) {
    return Row(
      children: [
        Container(
          width: 22,
          height: 22,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(6),
          ),
        ),
        const SizedBox(width: 10),
        Text(label,
            style: GoogleFonts.poppins(fontSize: 14, color: AppColors.black)),
      ],
    );
  }

  Widget _chip(CalendarController c, DateRange r) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      decoration: BoxDecoration(
        color: const Color(0xFFF9F9F9),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(c.rangeText(r),
                style: GoogleFonts.poppins(
                    fontSize: 14, color: AppColors.dark)),
          ),
          const SizedBox(width: 8),
          GestureDetector(
            onTap: () => c.removeRange(r),
            child: SvgPicture.asset(ImagesLink.deleteIcon),
          ),
        ],
      ),
    );
  }
}