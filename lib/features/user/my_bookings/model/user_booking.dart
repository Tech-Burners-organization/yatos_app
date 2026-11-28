import 'package:yatos/config/images_url.dart';

enum UserBookingStatus {
  pending,    // owner এখনো accept করেনি
  upcoming,   // accept হয়েছে, শুরু হয়নি
  picked,     // চলছে
  dropped,    // ফেরত দেওয়া হয়েছে
  completed,  // পুরো শেষ
  cancelled,  // user cancel করেছে
}

class UserBooking {
  final String boatTitle;
  final String boatImage;
  final String boatType;
  final String ownerName;
  final String ownerImage;
  final String ownerRole;   // "Boat Owner · Licensed"
  final String bookingDate;
  final String arrivalTime;
  final String bookingId;
  final int passengers;
  final String rentalType;
  UserBookingStatus status;

  // share code (user এর trip code)
  final String shareCode;

  // Location
  final String address;
  final String pickup;
  final String dropOff;

  // Extra Service
  final String extraService;
  final String extraServicePrice;

  // Order Summary
  final String rentalPrice;
  final String rentalPriceNote;
  final String cleaningCharge;
  final String subTotal;

  // My Driving License (self-pilot হলে দেখাবে)
  final List<String> licenseImages;

  // Review (completed হলে দেখাবে)
  final String reviewText;
  final String reviewRating;
  final String reviewTime;

  UserBooking({
    required this.boatTitle,
    required this.boatImage,
    required this.boatType,
    required this.ownerName,
    required this.ownerImage,
    required this.ownerRole,
    required this.bookingDate,
    required this.arrivalTime,
    required this.bookingId,
    required this.passengers,
    required this.rentalType,
    required this.status,
    this.shareCode = '1 5 2 6',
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
      ImagesLink.dummyLicense,
    ],
    this.reviewText =
    'The boat was super clean and easy to handle. The owner was friendly and gave great tips. Highly recommended!',
    this.reviewRating = '5',
    this.reviewTime = '2 min ago',
  });

  // Active = চলমান, Past = শেষ হওয়া
  bool get isActive =>
      status == UserBookingStatus.pending ||
          status == UserBookingStatus.upcoming ||
          status == UserBookingStatus.picked ||
          status == UserBookingStatus.dropped;

  String get statusLabel {
    switch (status) {
      case UserBookingStatus.pending:
        return 'Pending';
      case UserBookingStatus.upcoming:
        return 'Upcoming';
      case UserBookingStatus.picked:
        return 'Picked';
      case UserBookingStatus.dropped:
        return 'Dropped';
      case UserBookingStatus.completed:
        return 'Completed';
      case UserBookingStatus.cancelled:
        return 'Cancelled';
    }
  }
}