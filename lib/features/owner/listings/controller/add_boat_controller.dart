import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:yatos/config/app_colors.dart';
import 'package:yatos/config/images_url.dart';
import 'package:yatos/features/owner/listings/model/listing_model.dart';
import 'package:yatos/routes/app_routes.dart';
import 'package:yatos/services/app_theme_service.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:yatos/services/listing_service.dart';

class AddBoatController extends GetxController {
  final _picker = ImagePicker();

  // 'boat' অথবা 'aircraft' — কোন ধরনের listing বানাচ্ছি
  String type = 'boat';
  bool get isAircraft => type == 'aircraft';

  // edit mode — null হলে নতুন listing, না হলে এই listing edit হচ্ছে
  Listing? editing;

  // ═══════════ Booking Settings (নতুন ধাপ) ═══════════
  final bookingMode = 'entire'.obs; // 'entire' | 'per_seat'
  final totalSeats = TextEditingController();
  final pricePerGuest = TextEditingController();
  final totalSeatsText = ''.obs; // dropdown live বদলানোর ছায়া
  final minGuests = 1.obs;
  final maxGuests = 1.obs;

  bool get isPerSeat => bookingMode.value == 'per_seat';
  int get seatLimit => int.tryParse(totalSeatsText.value.trim()) ?? 0;

  // ═══════════ ধাপ ১: Boat/Aircraft information ═══════════
  final lengthM = TextEditingController();
  final lengthFt = TextEditingController();
  final capacity = TextEditingController();

  final photo = Rxn<File>();

  final boatType = RxnString();
  final brand = RxnString();
  final model = RxnString();

  final error = ''.obs;

  // ───── Boat dropdown তালিকা ─────
  final boatTypes = const [
    'Yacht', 'Pontoon', 'Deck Boat', 'Catamaran', 'Cuddy Cabin',
    'Center Console', 'Houseboat', 'Bowrider',
  ];
  final brands = const [
    'Sunseeker', 'Azimut Yachts', 'Princess Yachts', 'Ferretti Yachts',
    'Benetti', 'Heesen Yachts', 'Sanlorenzo',
  ];
  final models = const [
    'Sunseeker Predator 55 EVO', 'Sunseeker Predator 65',
    'Sunseeker Predator 74 XPS', 'Sunseeker Predator 55',
    'Sunseeker Predator 50',
  ];

  // ───── Aircraft dropdown তালিকা (দরকারমতো বদলাতে পারেন) ─────
  final aircraftTypes = const [
    'Helicopter', 'Private Jet', 'Turboprop', 'Light Jet',
    'Midsize Jet', 'Airliner', 'Seaplane',
  ];
  final aircraftBrands = const [
    'Boeing', 'Airbus', 'Bombardier', 'Cessna', 'Gulfstream',
    'Embraer', 'Robinson',
  ];
  final aircraftModels = const [
    'Boeing 747', 'Boeing 737', 'Airbus A320', 'Cessna Citation',
    'Gulfstream G650', 'Bombardier Global 7500', 'Robinson R44',
  ];

  // type অনুযায়ী কোন তালিকা দেখাবে
  List<String> get typeOptions => isAircraft ? aircraftTypes : boatTypes;
  List<String> get brandOptions => isAircraft ? aircraftBrands : brands;
  List<String> get modelOptions => isAircraft ? aircraftModels : models;

  // ═══════════ ধাপ ২: Rental Information ═══════════
  final selfPilot = false.obs;
  final withCaptain = false.obs; // aircraft হলে "With Pilot" মানে

  final boatName = TextEditingController();
  final boatDescription = TextEditingController();
  final address = TextEditingController();
  final pickup = TextEditingController();
  final dropOff = TextEditingController();

  // Rental schedule (শুধু hub থেকে edit করলে দেখাবে)
  final startTime = ''.obs;
  final endTime = ''.obs;

  final extraPickups = <TextEditingController>[].obs;
  final extraDropOffs = <TextEditingController>[].obs;

  // ───── step indicator live বদলানোর জন্য "ছায়া" ─────
  final addressText = ''.obs;
  final pickupText = ''.obs;
  final dropOffText = ''.obs;

  final pickedLocation = const LatLng(25.0772, 55.1385).obs;
  GoogleMapController? smallMapController;

  bool get isLocationFilled =>
      addressText.value.trim().isNotEmpty &&
          pickupText.value.trim().isNotEmpty &&
          dropOffText.value.trim().isNotEmpty;

  final boatNameText = ''.obs;
  final boatDescriptionText = ''.obs;

  bool get isRentalFilled =>
      (selfPilot.value || withCaptain.value) &&
          boatNameText.value.trim().isNotEmpty &&
          boatDescriptionText.value.trim().isNotEmpty;

  @override
  void onInit() {
    super.onInit();
    totalSeats.addListener(() {
      totalSeatsText.value = totalSeats.text;
      // seat কমালে max/min যেন seat এর বেশি না থাকে
      final limit = seatLimit;
      if (limit > 0) {
        if (maxGuests.value > limit) maxGuests.value = limit;
        if (minGuests.value > limit) minGuests.value = limit;
      }
    });
    boatName.addListener(() => boatNameText.value = boatName.text);
    boatDescription.addListener(() => boatDescriptionText.value = boatDescription.text);
    address.addListener(() => addressText.value = address.text);
    pickup.addListener(() => pickupText.value = pickup.text);
    dropOff.addListener(() => dropOffText.value = dropOff.text);

    ever(pickedLocation, (LatLng loc) {
      smallMapController?.animateCamera(CameraUpdate.newLatLng(loc));
    });
  }

  void addPickup() => extraPickups.add(TextEditingController());
  void addDropOff() => extraDropOffs.add(TextEditingController());

  // ═══════════ hub থেকে edit করতে এলে — পুরোনো data ভরে দিই ═══════════
  void loadFrom(Listing l) {
    editing = l;
    type = l.type; // edit করার সময়ও type ঠিক থাকবে
    photo.value = l.photo;
    boatType.value = l.boatType.isEmpty ? null : l.boatType;
    brand.value = l.brand.isEmpty ? null : l.brand;
    model.value = l.model.isEmpty ? null : l.model;
    lengthM.text = l.lengthM;
    lengthFt.text = l.lengthFt;
    capacity.text = l.capacity;
    selfPilot.value = l.selfPilot;
    withCaptain.value = l.withCaptain;
    boatName.text = l.name;
    boatDescription.text = l.description;
    address.text = l.address;
    pickup.text = l.pickup;
    dropOff.text = l.dropOff;
    startTime.value = l.startTime;
    endTime.value = l.endTime;
    bookingMode.value = l.bookingMode;
    totalSeats.text = l.totalSeats;
    pricePerGuest.text = l.pricePerGuest;
    minGuests.value = l.minGuests;
    maxGuests.value = l.maxGuests;

    extraPickups.clear();
    for (final p in l.extraPickups) {
      extraPickups.add(TextEditingController(text: p));
    }
    extraDropOffs.clear();
    for (final d in l.extraDropOffs) {
      extraDropOffs.add(TextEditingController(text: d));
    }
  }

  void _saveBoatInfo() {
    final l = editing!;
    l.photo = photo.value;
    l.boatType = boatType.value ?? '';
    l.brand = brand.value ?? '';
    l.model = model.value ?? '';
    l.lengthM = lengthM.text.trim();
    l.lengthFt = lengthFt.text.trim();
    l.capacity = capacity.text.trim();
  }

  void _saveRental() {
    final l = editing!;
    l.selfPilot = selfPilot.value;
    l.withCaptain = withCaptain.value;
    l.name = boatName.text.trim();
    l.description = boatDescription.text.trim();
    l.startTime = startTime.value;
    l.endTime = endTime.value;
  }

  void _saveBookingSettings() {
    final l = editing!;
    l.bookingMode = bookingMode.value;
    l.totalSeats = totalSeats.text.trim();
    l.pricePerGuest = pricePerGuest.text.trim();
    l.minGuests = minGuests.value;
    l.maxGuests = maxGuests.value;
  }

  // Start/End time বাছাই — ঘড়ির picker খুলে "09:30 AM" ফরম্যাটে রাখে
  Future<void> pickTime({required bool isStart}) async {
    final picked = await showTimePicker(
      context: Get.context!,
      initialTime: TimeOfDay.now(),
    );
    if (picked == null) return;
    final label = picked.format(Get.context!); // যেমন "09:30 AM"
    if (isStart) {
      startTime.value = label;
    } else {
      endTime.value = label;
    }
  }

  void _saveLocation() {
    final l = editing!;
    l.address = address.text.trim();
    l.pickup = pickup.text.trim();
    l.dropOff = dropOff.text.trim();
    l.extraPickups = _texts(extraPickups);
    l.extraDropOffs = _texts(extraDropOffs);
  }

  List<String> _texts(List<TextEditingController> list) =>
      list.map((e) => e.text.trim()).where((e) => e.isNotEmpty).toList();

  // ═══════════ ছবি বাছাই (Camera/Gallery sheet) ═══════════
  void pickPhoto() {
    Get.bottomSheet(
      Container(
        padding: const EdgeInsets.symmetric(vertical: 20),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: SafeArea(
          top: false,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Choose an Action',
                        style: GoogleFonts.poppins(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: AppColors.dark)),
                    GestureDetector(
                      onTap: () => Get.back(),
                      child: const Icon(Icons.close, color: AppColors.dark),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              const Divider(height: 1, color: Color(0xFFEEEEEE)),
              const SizedBox(height: 16),
              _actionRow(
                image: ImagesLink.cameraImg,
                label: 'Open Camera',
                onTap: () {
                  Get.back();
                  _getImage(ImageSource.camera);
                },
              ),
              const SizedBox(height: 12),
              _actionRow(
                image: ImagesLink.galleryImg,
                label: 'Choose by Gallery',
                onTap: () {
                  Get.back();
                  _getImage(ImageSource.gallery);
                },
              ),
              const SizedBox(height: 12),
            ],
          ),
        ),
      ),
    );
  }

  // ═══════════ Enable Location bottom sheet ═══════════
  void showEnableLocationSheet() {
    final theme = Get.find<AppThemeService>();

    Get.bottomSheet(
      Container(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 30),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
        ),
        child: SafeArea(
          top: false,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Align(
                alignment: Alignment.topRight,
                child: GestureDetector(
                  onTap: () => Get.back(),
                  child: const Icon(Icons.close, color: AppColors.black),
                ),
              ),
              const SizedBox(height: 32),
              Image.asset(ImagesLink.locationImg, width: 240,),
              const SizedBox(height: 30),
              Text('Enable Location',
                  style: GoogleFonts.poppins(
                      fontSize: 20,
                      fontWeight: FontWeight.w500,
                      color: AppColors.black)),
              const SizedBox(height: 12),
              Text(
                'We need access to your location to provide you with a better experience.',
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(
                    fontSize: 16, height: 1.4, color: AppColors.textColor),
              ),
              const SizedBox(height: 48),
              SizedBox(
                height: 52,
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: onLocationAllowed,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: theme.primary,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  child: Text('Allow',
                      style: GoogleFonts.poppins(
                          fontSize: 16, fontWeight: FontWeight.w500)),
                ),
              ),
              const SizedBox(height: 8),
              TextButton(
                onPressed: () => Get.back(),
                child: Text('Not Now',
                    style: GoogleFonts.poppins(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: theme.primary)),
              ),
            ],
          ),
        ),
      ),
      isScrollControlled: true,
    );
  }

  Future<void> onLocationAllowed() async {
    Get.back();
    await Permission.location.request();
    Get.toNamed(AppRoutes.boatLocation);
  }

  Widget _actionRow({
    required String image,
    required String label,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
          decoration: BoxDecoration(
            color: const Color(0xFFF1F6FC),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Row(
            children: [
              Image.asset(
                image,
                width: 42,
                height: 42,
                errorBuilder: (_, __, ___) => const Icon(
                  Icons.image_outlined,
                  color: AppColors.grey,
                  size: 42,
                ),
              ),
              const SizedBox(width: 10),
              Text(label,
                  style: GoogleFonts.poppins(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: AppColors.black)),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _getImage(ImageSource source) async {
    try {
      final picked = await _picker.pickImage(source: source);
      if (picked == null) return;
      photo.value = File(picked.path);
    } catch (e) {
      Get.snackbar('Error', 'Could not open. Please try again.');
    }
  }

  void onBookingSettingsContinue() {
    error.value = '';
    if (isPerSeat) {
      if (seatLimit <= 0) {
        error.value = 'Please enter total boarding capacity.';
        return;
      }
      if (double.tryParse(pricePerGuest.text.trim()) == null) {
        error.value = 'Please enter price per guest.';
        return;
      }
      if (minGuests.value > maxGuests.value) {
        error.value = 'Minimum guests cannot be more than maximum guests.';
        return;
      }
      if (maxGuests.value > seatLimit) {
        error.value = 'Maximum guests cannot exceed total capacity.';
        return;
      }
    } // ← if (isPerSeat) এখানে বন্ধ

    // এই অংশ দুই mode এই চলবে
    if (editing != null) {
      _saveBookingSettings();
      Get.back();
      return;
    }
    Get.toNamed(isAircraft ? AppRoutes.addAircraft : AppRoutes.addBoat);
  }

  // ═══════════ ধাপ ১ Continue ═══════════
  void onStep1Continue() {
    error.value = '';
    final noun = isAircraft ? 'aircraft' : 'boat';
    if (photo.value == null) {
      error.value = 'Please upload a photo.';
      return;
    }
    if (boatType.value == null) {
      error.value = 'Please select $noun type.';
      return;
    }
    if (brand.value == null) {
      error.value = 'Please select brand.';
      return;
    }
    if (model.value == null) {
      error.value = 'Please select model.';
      return;
    }
    if (lengthM.text.trim().isEmpty || capacity.text.trim().isEmpty) {
      error.value = 'Please fill length and capacity.';
      return;
    }

    if (editing != null) {
      _saveBoatInfo();
      Get.back();
      return;
    }
    Get.toNamed(AppRoutes.rentalInformation);
  }

  // ═══════════ ধাপ ২ Continue ═══════════
  void onStep2Continue() {
    error.value = '';
    final noun = isAircraft ? 'aircraft' : 'boat';
    if (!selfPilot.value && !withCaptain.value) {
      error.value = 'Please select at least one rental type.';
      return;
    }
    if (boatName.text.trim().isEmpty) {
      error.value = 'Please enter the $noun name.';
      return;
    }
    if (boatDescription.text.trim().isEmpty) {
      error.value = 'Please enter a $noun description.';
      return;
    }

    if (editing != null) {
      _saveRental();
      Get.back();
      return;
    }
    showEnableLocationSheet();
  }

  // ═══════════ ধাপ ৩ Save My Listing ═══════════
  void onStep3SaveListing() {
    error.value = '';
    final noun = isAircraft ? 'aircraft' : 'boat';
    if (address.text.trim().isEmpty) {
      error.value = 'Please enter the $noun location address.';
      return;
    }
    if (pickup.text.trim().isEmpty) {
      error.value = 'Please enter the pickup point.';
      return;
    }
    if (dropOff.text.trim().isEmpty) {
      error.value = 'Please enter the drop-off point.';
      return;
    }

    if (editing != null) {
      _saveLocation();
      Get.back();
      return;
    }

    final listing = Listing(
      type: type,
      photo: photo.value,
      boatType: boatType.value ?? '',
      brand: brand.value ?? '',
      model: model.value ?? '',
      lengthM: lengthM.text.trim(),
      lengthFt: lengthFt.text.trim(),
      capacity: capacity.text.trim(),
      selfPilot: selfPilot.value,
      withCaptain: withCaptain.value,
      name: boatName.text.trim(),
      description: boatDescription.text.trim(),
      address: address.text.trim(),
      pickup: pickup.text.trim(),
      dropOff: dropOff.text.trim(),
      extraPickups: _texts(extraPickups),
      extraDropOffs: _texts(extraDropOffs),
    );

    // Booking Settings
    listing.bookingMode = bookingMode.value;
    listing.totalSeats = totalSeats.text.trim();
    listing.pricePerGuest = pricePerGuest.text.trim();
    listing.minGuests = minGuests.value;
    listing.maxGuests = maxGuests.value;

    Get.find<ListingService>().add(listing);

    Get.until((route) => route.settings.name == AppRoutes.ownerMain);
  }

  @override
  void onClose() {
    lengthM.dispose();
    lengthFt.dispose();
    capacity.dispose();
    boatName.dispose();
    boatDescription.dispose();
    address.dispose();
    pickup.dispose();
    dropOff.dispose();
    totalSeats.dispose();
    pricePerGuest.dispose();
    for (final c in extraPickups) {
      c.dispose();
    }
    for (final c in extraDropOffs) {
      c.dispose();
    }
    super.onClose();
  }
}