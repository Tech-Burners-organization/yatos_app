import 'package:get/get.dart';
import 'package:yatos/features/owner/listings/model/listing_model.dart';

// একটা ক্যালেন্ডার ঘর (তারিখ + এই মাসের কিনা)
class CalCell {
  final DateTime date;
  final bool inMonth;
  CalCell(this.date, this.inMonth);
}

class CalendarController extends GetxController {
  final Listing listing;
  CalendarController(this.listing);

  static const months = [
    'January', 'February', 'March', 'April', 'May', 'June',
    'July', 'August', 'September', 'October', 'November', 'December',
  ];

  // এখন যে মাস দেখাচ্ছি (মাসের ১ তারিখ)
  final month = DateTime(DateTime.now().year, DateTime.now().month, 1).obs;

  // না-পাওয়া তারিখের পরিসরগুলো
  final ranges = <DateRange>[].obs;

  // শেষ যে তারিখে চাপা হলো (টুলটিপ ওখানে দেখাবে)
  final _lastTapped = Rxn<DateTime>();
  DateTime? get lastTapped => _lastTapped.value;

  @override
  void onInit() {
    super.onInit();
    ranges.addAll(listing.unavailable);
  }

  String get monthLabel =>
      '${months[month.value.month - 1]} ${month.value.year}';

  void prevMonth() =>
      month.value = DateTime(month.value.year, month.value.month - 1, 1);
  void nextMonth() =>
      month.value = DateTime(month.value.year, month.value.month + 1, 1);

  // মাসের ৬ সারির (৪২) ঘর — সোম থেকে শুরু
  List<CalCell> get cells {
    final first = DateTime(month.value.year, month.value.month, 1);
    final leading = first.weekday - 1; // সোম=0
    final start = first.subtract(Duration(days: leading));
    return List.generate(42, (i) {
      final d = DateTime(start.year, start.month, start.day + i);
      return CalCell(d, d.month == month.value.month);
    });
  }

  bool isSameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;

  // range এর গোছানো শুরু/শেষ
  DateTime _rStart(DateRange r) =>
      (r.end == null || r.start.isBefore(r.end!)) ? r.start : r.end!;
  DateTime _rEnd(DateRange r) =>
      (r.end == null) ? r.start : (r.start.isBefore(r.end!) ? r.end! : r.start);

  bool isRangeStart(DateTime d) =>
      ranges.any((r) => r.end != null && isSameDay(_rStart(r), d));
  bool isRangeEnd(DateTime d) =>
      ranges.any((r) => r.end != null && isSameDay(_rEnd(r), d));

  // শুরু বা শেষ (গাঢ় গোল)
  bool isEdge(DateTime d) => ranges.any((r) =>
  isSameDay(r.start, d) || (r.end != null && isSameDay(r.end!, d)));

  // শুরু-শেষের মাঝে
  bool isBetween(DateTime d) => ranges.any((r) {
    if (r.end == null) return false;
    return d.isAfter(_rStart(r)) && d.isBefore(_rEnd(r));
  });

  // তারিখে চাপলে
  void onTapDate(DateTime d) {
    _lastTapped.value = d;
    final hasOpen = ranges.isNotEmpty && ranges.last.end == null;
    if (hasOpen) {
      final open = ranges.last;
      if (isSameDay(d, open.start)) return;
      open.end = d;
      if (open.end!.isBefore(open.start)) {
        final tmp = open.start;
        open.start = open.end!;
        open.end = tmp;
      }
      ranges.refresh();
    } else {
      ranges.add(DateRange(d));
    }
  }

  void removeRange(DateRange r) {
    ranges.remove(r);
    _lastTapped.value = null;
  }

  String rangeText(DateRange r) {
    if (r.end == null || isSameDay(r.start, r.end!)) {
      return 'Unavailable from ${_fmt(r.start)}';
    }
    return 'Unavailable from ${_fmt(_rStart(r))} to ${_fmt(_rEnd(r))}';
  }

  String _fmt(DateTime d) => '${d.day} ${months[d.month - 1]} ${d.year}';

  void onSave() {
    listing.unavailable = ranges.toList();
    listing.calendarDone.value = true;
    Get.back();
  }
}