import 'package:get/get.dart';
import 'package:yatos/features/owner/listings/controller/add_boat_controller.dart';
import 'package:yatos/features/owner/listings/controller/calendar_controller.dart';
import 'package:yatos/features/owner/listings/controller/document_controller.dart';
import 'package:yatos/features/owner/listings/controller/equipment_controller.dart';
import 'package:yatos/features/owner/listings/controller/experience_controller.dart';
import 'package:yatos/features/owner/listings/controller/extra_services_controller.dart';
import 'package:yatos/features/owner/listings/controller/pricing_controller.dart';
import 'package:yatos/features/owner/listings/model/listing_model.dart';
import 'package:yatos/features/owner/listings/view/add_boat_screen.dart';
import 'package:yatos/features/owner/listings/view/boat_location_screen.dart';
import 'package:yatos/features/owner/listings/view/calendar_screen.dart';
import 'package:yatos/features/owner/listings/view/document_screen.dart';
import 'package:yatos/features/owner/listings/view/equipment_screen.dart';
import 'package:yatos/features/owner/listings/view/experience_screen.dart';
import 'package:yatos/features/owner/listings/view/extra_services_screen.dart';
import 'package:yatos/features/owner/listings/view/listing_success_screen.dart';
import 'package:yatos/features/owner/listings/view/pricing_screen.dart';
import 'package:yatos/features/owner/listings/view/rental_information_screen.dart';
import 'package:yatos/features/owner/listings/view/booking_settings_screen.dart';
import 'package:yatos/routes/app_routes.dart';
import 'package:yatos/services/listing_service.dart';

// "Add a Boat" hub এর controller — কোন section বাকি, কোনটায় যাবে সব এখানে
class CompleteListingController extends GetxController {
  final Listing listing;
  CompleteListingController(this.listing);

  bool get allDone {
    // দুটোতেই লাগে
    final base = listing.documentDone.value &&
        listing.calendarDone.value &&
        listing.pricingDone.value;
    if (listing.isAircraft) return base; // aircraft এ শুধু এই ৩টা
    // boat এ বাড়তি ৩টাও লাগে
    return base &&
        listing.equipmentDone.value &&
        listing.experienceDone.value &&
        listing.extraServicesDone.value;
  }

  // ───── হয়ে যাওয়া ৩টা section আবার খোলা (edit) — step indicator ছাড়া ─────
  void openBoatInfo() {
    Get.put(AddBoatController()).loadFrom(listing);
    Get.to(() => const AddBoatScreen(showStepIndicator: false));
  }

  void openRental() {
    Get.put(AddBoatController()).loadFrom(listing);
    Get.to(() => const RentalInformationScreen(showStepIndicator: false));
  }

  void openLocation() {
    Get.put(AddBoatController()).loadFrom(listing);
    Get.to(() => const BoatLocationScreen(showStepIndicator: false));
  }

  // ───── Document ─────
  void openDocument() {
    Get.put(DocumentController(listing));
    Get.to(() => const DocumentScreen());
  }

  // ───── Equipment & Amenities ─────
  void openEquipment() {
    Get.put(EquipmentController(listing));
    Get.to(() => const EquipmentScreen());
  }

  // ───── Booking Settings ─────
  void openBookingSettings() {
    Get.put(AddBoatController()).loadFrom(listing);
    Get.to(() => const BookingSettingsScreen());
  }

  // ───── Calendar ─────
  void openCalendar() {
    Get.put(CalendarController(listing));
    Get.to(() => const CalendarScreen());
  }

  // ───── Pricing ─────
  void openPricing() {
    Get.put(PricingController(listing));
    Get.to(() => const PricingScreen());
  }

  // ───── Experience Provide ─────
  void openExperience() {
    Get.put(ExperienceController(listing));
    Get.to(() => const ExperienceScreen());
  }

  // ───── Extra Services ─────
  void openExtraServices() {
    Get.put(ExtraServicesController(listing));
    Get.to(() => const ExtraServicesScreen());
  }

  void onSaveMyListing() {
    if (!allDone) {
      Get.snackbar('Incomplete', 'Please complete all sections first.');
      return;
    }
    // পুরো listing শেষ — flag on করি (home card এ Complete বাটন আর দেখাবে না)
    listing.isComplete.value = true;

    // home তালিকাটা refresh করি যাতে card নতুন করে আঁকে (দাম দেখায়)
    if (Get.isRegistered<ListingService>()) {
      Get.find<ListingService>().listings.refresh();
    }

    // সফল screen দেখাই → তারপর home (owner main) এ ফিরি
    Get.to(() => ListingSuccessScreen(
      isAircraft: listing.isAircraft,
      onDone: () => Get.until(
              (route) => route.settings.name == AppRoutes.ownerMain),
    ));
  }
}