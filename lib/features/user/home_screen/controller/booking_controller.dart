import 'package:get/get.dart';
import 'package:yatos/config/images_url.dart';
import 'package:yatos/features/user/home_screen/model/listing_model.dart';

class ExtraServiceItem {
  final String title;
  final String description;
  final double price;
  const ExtraServiceItem({required this.title, required this.description, required this.price});
}

class PaymentCard {
  final String holderName;
  final String cardNumber;
  final String expiry;
  final String cvv;

  const PaymentCard({
    required this.holderName,
    required this.cardNumber,
    required this.expiry,
    required this.cvv,
  });

  String get _digitsOnly => cardNumber.replaceAll(RegExp(r'\s'), '');
  String get last4 => _digitsOnly.length >= 4 ? _digitsOnly.substring(_digitsOnly.length - 4) : _digitsOnly;
  String get masked => '**** **** **** $last4';

  String get brand {
    if (_digitsOnly.startsWith('4')) return 'VISA';
    if (_digitsOnly.startsWith('5')) return 'MASTERCARD';
    if (_digitsOnly.startsWith('3')) return 'AMEX';
    return 'CARD';
  }

  // প্রথম digit দেখে brand approximate করা — 4 = Visa, 5 = Mastercard, 3 = Amex
  String get brandImage {
    switch (brand) {
      case 'VISA':
        return ImagesLink.visa;
      case 'MASTERCARD':
        return ImagesLink.mastercard;
      default:
        return ImagesLink.visa; // fallback
    }
  }
}

class BookingController extends GetxController {
  final ListingModel listing;
  BookingController(this.listing);

  // ── Step 1: Booking information ──
  final passengers = Rxn<int>();
  List<int> get passengerOptions => List.generate(listing.capacity, (i) => i + 1);

  // ── rental duration (আপাতত ডিফল্ট ১ দিন, date-picker step যোগ হলে এখানে বসবে) ──
  final rentalDays = 1.obs;
  final rentalTypeLabel = 'Self-Pilot'.obs;
  final bookingDateLabel = 'TBD'.obs;

  // ── Step 2: Extra service ──
  static const services = <ExtraServiceItem>[
    ExtraServiceItem(
      title: 'Concierge Service',
      description:
      'Get a personal assistant for your trip. From itinerary management to VIP treatment, your concierge handles everything for a stress-free cruise.',
      price: 75,
    ),
    ExtraServiceItem(
      title: 'Private Chef/Catering',
      description:
      'Savor a 5-star dining experience aboard your yacht. Choose from curated menus or personalize your culinary journey with a private chef.',
      price: 75,
    ),
    ExtraServiceItem(
      title: 'Decoration',
      description:
      "Transform your yacht into the perfect setting. Whether you're celebrating love or letting loose, we'll style it just right.",
      price: 200,
    ),
    ExtraServiceItem(
      title: 'Photography/Videography',
      description:
      'Capture every unforgettable moment with a professional onboard photographer or videographer.',
      price: 100,
    ),
  ];

  final selectedServices = <String>{}.obs;
  final specialRequest = ''.obs;

  void toggleService(String title) {
    if (selectedServices.contains(title)) {
      selectedServices.remove(title);
    } else {
      selectedServices.add(title);
    }
  }

  double get extraServiceTotal => services
      .where((s) => selectedServices.contains(s.title))
      .fold(0.0, (sum, s) => sum + s.price);

  // ── Order summary ──
  static const double cleaningServiceCharge = 10;

  double get rentalPrice => listing.pricePerDay * rentalDays.value;
  double get subTotal => rentalPrice + extraServiceTotal + cleaningServiceCharge;

  // ── Payment cards ──
  final cards = <PaymentCard>[].obs;
  final selectedCardIndex = Rxn<int>();

  void addCard(PaymentCard card) {
    cards.add(card);
    selectedCardIndex.value = cards.length - 1; // নতুন card auto-selected
    Get.back(); // Add Card sheet বন্ধ
  }

  void selectCard(int index) => selectedCardIndex.value = index;

  // ── Confirm booking ──
  final bookingId = '#ABC123455678'.obs;

  bool get canConfirm => cards.isNotEmpty && selectedCardIndex.value != null;

  void onConfirm() {
    if (!canConfirm) {
      Get.snackbar('Payment method প্রয়োজন', 'Confirm করার আগে একটি কার্ড যোগ বা সিলেক্ট করুন।');
      return;
    }
    // TODO: এখানে আসল booking API কল হবে
  }

  // ── Navigation validation ──
  bool get isPassengerSelected => passengers.value != null;
}