// একটা booking (order) এর সব তথ্য

// booking কোন অবস্থায় আছে
import 'package:yatos/config/images_url.dart';

enum BookingStatus {
  newRequest,  // নতুন অনুরোধ
  upcoming,    // accept করা হয়েছে, এখনো শুরু হয়নি
  picked,      // গেস্ট নিয়ে গেছে
  dropped,     // ফেরত দিয়েছে
  completed,   // পুরো শেষ
  cancelled,   // বাতিল
  rejected,    // owner reject করেছে
}

class Booking {
  final String boatTitle;   // "A Yacht Boat - Sunseeker Predator 74 XPS"
  final String boatImage;   // asset path বা network url
  final String boatType;    // Yacht / Helicopter ইত্যাদি
  final String guestName;   // "Jackson graham"
  final String guestImage;
  final String bookingDate; // "12 June, 2025"
  final String arrivalTime; // "09:30 AM"
  final String bookingId;   // "#ABC123455678"
  final int passengers;     // 4
  final String rentalType;  // "Self-Pilot"

  // ───── Seat Availability (Per Seat booking এর জন্য) ─────
  final bool isPerSeat;
  final bool isAircraft;
  final int boatCapacity;
  final int bookedSeats;

  BookingStatus status;

  // Reject করলে কারণ এখানে জমা হয়
  String rejectReason = '';

  // ───── Booking Details এ যা লাগে ─────
  final String shareCode;   // "5 2 6 1"
  final String address;     // "Miami Marina, Fort Lauderdale, USA"
  final String pickup;      // "Miami Beach"
  final String dropOff;     // "Miami Beach"
  final String extraService;      // "Photography/Videography"
  final String extraServicePrice; // "$100"
  final String rentalPrice;       // "$250"
  final String rentalPriceNote;   // "($250*1 day)"
  final String cleaningCharge;    // "$10"
  final String subTotal;          // "$360"
  final List<String> licenseImages; // দুটো ছবির path

  // Renters Review (Completed হলে দেখাবে)
  final String reviewText;
  final String reviewRating;   // যেমন "5"
  final String reviewTime;     // যেমন "2 min ago"

  Booking({
    required this.boatTitle,
    required this.boatImage,
    required this.boatType,
    required this.guestName,
    required this.guestImage,
    required this.bookingDate,
    required this.arrivalTime,
    required this.bookingId,
    required this.passengers,
    required this.rentalType,
    required this.status,
    this.isPerSeat = false,
    this.isAircraft = false,
    this.boatCapacity = 0,
    this.bookedSeats = 0,
    this.shareCode = '5 2 6 1',
    this.address = 'Miami Marina, Fort Lauderdale, USA',
    this.pickup = 'Miami Beach',
    this.dropOff = 'Miami Beach',
    this.extraService = 'Photography/Videography',
    this.extraServicePrice = '\$100',
    this.rentalPrice = '\$250',
    this.rentalPriceNote = '(\$250*1 day)',
    this.cleaningCharge = '\$10',
    this.subTotal = '\$360',
    this.licenseImages = const [
      ImagesLink.dummyLicenseFont,
      ImagesLink.dummyLicense
    ],
    this.reviewText = 'The boat was super clean and easy to handle. The owner was friendly and gave great tips. Highly recommended!',
    this.reviewRating = '5',
    this.reviewTime = '2 min ago',

  });

  int get remainingSeats =>
      (boatCapacity - bookedSeats).clamp(0, boatCapacity);

  double get bookedFraction =>
      boatCapacity == 0 ? 0 : (bookedSeats / boatCapacity).clamp(0.0, 1.0);

  // Active = চলমান, Past = শেষ হওয়া
  bool get isActive =>
      status == BookingStatus.newRequest ||
          status == BookingStatus.upcoming ||
          status == BookingStatus.picked ||
          status == BookingStatus.dropped;

  // status ব্যাজে কী লেখা দেখাবে
  String get statusLabel {
    switch (status) {
      case BookingStatus.newRequest:
        return 'New Request';
      case BookingStatus.upcoming:
        return 'Upcoming';
      case BookingStatus.picked:
        return 'Picked';
      case BookingStatus.dropped:
        return 'Dropped';
      case BookingStatus.completed:
        return 'Completed';
      case BookingStatus.cancelled:
        return 'Cancelled';
      case BookingStatus.rejected:
        return 'Rejected';
    }
  }
}