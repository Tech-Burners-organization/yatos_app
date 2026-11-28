import 'package:get/get.dart';
import 'package:yatos/features/user/home_screen/model/listing_model.dart';
import 'package:yatos/features/user/home_screen/view/choose_location_screen.dart';

class CalCell {
  final DateTime date;
  final bool inMonth;
  CalCell(this.date, this.inMonth);
}

enum DayStatus { available, booked, unavailable }

class BookingDateController extends GetxController {
  final ListingModel listing;
  BookingDateController(this.listing);

  final currentMonth = DateTime(DateTime.now().year, DateTime.now().month, 1).obs;
  final rangeStart = Rxn<DateTime>();
  final rangeEnd = Rxn<DateTime>();

  // demo/mock: কিছু তারিখ booked/unavailable হিসেবে দেখানো হচ্ছে
  final Set<int> _bookedDays = {5, 18};
  final Set<int> _unavailableDays = {11, 28, 29};

  String get monthLabel {
    const months = [
      'January','February','March','April','May','June',
      'July','August','September','October','November','December'
    ];
    return '${months[currentMonth.value.month - 1]} ${currentMonth.value.year}';
  }

  void prevMonth() {
    final m = currentMonth.value;
    currentMonth.value = DateTime(m.year, m.month - 1, 1);
  }

  void nextMonth() {
    final m = currentMonth.value;
    currentMonth.value = DateTime(m.year, m.month + 1, 1);
  }

  DayStatus statusFor(DateTime d) {
    if (_bookedDays.contains(d.day)) return DayStatus.booked;
    if (_unavailableDays.contains(d.day)) return DayStatus.unavailable;
    return DayStatus.available;
  }

  bool isSameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;

  bool isBetween(DateTime d) {
    if (rangeStart.value == null || rangeEnd.value == null) return false;
    return d.isAfter(rangeStart.value!) && d.isBefore(rangeEnd.value!);
  }

  bool isRangeStart(DateTime d) =>
      rangeStart.value != null && isSameDay(rangeStart.value!, d);

  bool isRangeEnd(DateTime d) =>
      rangeEnd.value != null && isSameDay(rangeEnd.value!, d);

  bool isEdge(DateTime d) => isRangeStart(d) || isRangeEnd(d);

  void onTapDate(DateTime d) {
    if (statusFor(d) != DayStatus.available) return; // booked/unavailable তারিখ select করা যাবে না

    if (rangeStart.value == null || (rangeStart.value != null && rangeEnd.value != null)) {
      // নতুন করে শুরু
      rangeStart.value = d;
      rangeEnd.value = null;
    } else {
      // দ্বিতীয় tap — range নির্ধারণ
      if (d.isBefore(rangeStart.value!)) {
        rangeEnd.value = rangeStart.value;
        rangeStart.value = d;
      } else {
        rangeEnd.value = d;
      }
    }
  }

  int get chosenDays {
    if (rangeStart.value == null) return 0;
    if (rangeEnd.value == null) return 1;
    return rangeEnd.value!.difference(rangeStart.value!).inDays + 1;
  }

  List<CalCell> get cells {
    final month = currentMonth.value;
    final firstOfMonth = DateTime(month.year, month.month, 1);
    final startOffset = (firstOfMonth.weekday - 1) % 7; // Monday = 0
    final gridStart = firstOfMonth.subtract(Duration(days: startOffset));

    return List.generate(42, (i) {
      final date = gridStart.add(Duration(days: i));
      return CalCell(date, date.month == month.month);
    });
  }

  void onContinue() {
    if (rangeStart.value == null) {
      Get.snackbar('Select a date', 'Please select at least one date.');
      return;
    }
    Get.to(() => ChooseLocationScreen(listing: listing));
  }
}