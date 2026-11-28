import 'dart:io';
import 'package:get/get.dart';

// একটা না-পাওয়া (unavailable) তারিখ-পরিসর
class DateRange {
  DateTime start;
  DateTime? end; // null হলে একদিনের
  DateRange(this.start, [this.end]);
}

// একটা listing এর সব তথ্য — boat আর aircraft দুটোই এখানে (type দিয়ে আলাদা)
class Listing {
  // 'boat' অথবা 'aircraft'
  String type;

  File? photo;
  String boatType; // boat হলে "Yacht", aircraft হলে "Helicopter" ইত্যাদি
  String brand;
  String model;
  String lengthM;
  String lengthFt;
  String capacity;
  bool selfPilot;
  bool withCaptain; // boat: With Captain, aircraft: With Pilot (একই মানে — সঙ্গে ক্রু)
  String name;
  String description;
  String address;
  String pickup;
  String dropOff;

  List<String> extraPickups;
  List<String> extraDropOffs;

  // Document — কাগজের নাম → file path
  Map<String, String> documents = {};

  // Equipment & Amenities — বাছাই করা আইটেম (শুধু boat)
  List<String> equipment = [];

  // Calendar — না-পাওয়া তারিখের পরিসরগুলো
  List<DateRange> unavailable = [];

  // Pricing
  String minDuration = '';
  String maxDuration = '';
  String price = '';

  // Booking Settings
  String bookingMode = 'entire'; // 'entire' | 'per_seat'
  String totalSeats = '';
  String pricePerGuest = '';
  int minGuests = 1;
  int maxGuests = 1;

  bool get isPerSeat => bookingMode == 'per_seat';

  // Rental schedule (hub থেকে edit করলে সেট হয়)
  String startTime = '';
  String endTime = '';

  // Experience Provide — বাছাই করা experience (শুধু boat)
  List<String> experiences = [];

  // Extra Services — প্রতিটা: {name, price, notes, custom} (শুধু boat)
  List<Map<String, String>> extraServices = [];

  // পুরো listing শেষ হয়েছে কিনা (card এ Complete বাটন দেখাবে কিনা ঠিক করে)
  final isComplete = false.obs;

  // ───── section গুলো হয়েছে কিনা ─────
  final documentDone = false.obs;
  final equipmentDone = false.obs;
  final calendarDone = false.obs;
  final pricingDone = false.obs;
  final experienceDone = false.obs;
  final extraServicesDone = false.obs;

  Listing({
    this.type = 'boat',
    this.photo,
    required this.boatType,
    required this.brand,
    required this.model,
    required this.lengthM,
    required this.lengthFt,
    required this.capacity,
    required this.selfPilot,
    required this.withCaptain,
    required this.name,
    required this.description,
    required this.address,
    required this.pickup,
    required this.dropOff,
    this.extraPickups = const [],
    this.extraDropOffs = const [],
  });

  bool get isAircraft => type == 'aircraft';

  String get title => model.isEmpty ? name : '$name - $model';

  // boat হলে "With Captain", aircraft হলে "With Pilot"
  String get rentalType {
    final crew = isAircraft ? 'With Pilot' : 'With Captain';
    return withCaptain ? crew : (selfPilot ? 'Self-Pilot' : '-');
  }

  String get lengthText =>
      lengthFt.isEmpty ? '${lengthM}m' : '${lengthM}m / ${lengthFt}ft';
}