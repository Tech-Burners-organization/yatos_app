import 'package:get/get.dart';
import 'package:yatos/features/user/home_screen/model/listing_model.dart';
import 'package:yatos/features/user/home_screen/view/booking_date_screen.dart';

class BoatListingDetailsController extends GetxController {
  final ListingModel listing;
  BoatListingDetailsController(this.listing);

  final isFavorite = false.obs;
  final isDescriptionExpanded = false.obs;
  final isDetailsExpanded = false.obs;
  final isAmenitiesExpanded = false.obs;
  final imageIndex = 0.obs;

  final selectedPickup = 'Miami Beach'.obs;
  final selectedDropoff = 'Miami Beach'.obs;

  static const pickupOptions = ['Miami Beach', 'Bayside Marina', 'Sea Isle Marina'];
  static const dropoffOptions = ['Miami Beach', 'Bayside Marina', 'Sea Isle Marina'];

  static const activities = ['Local discovery', 'Family Gathering', 'Romantic getaway'];
  static const amenities = ['Sound System', 'Water Toys', 'Bluetooth', 'Wi-Fi', 'Food & Drink', 'Towels & Toiletries'];
  static const equipment = ['Outdoor Speakers', 'Diving equipment'];

  void toggleFavorite() => isFavorite.value = !isFavorite.value;
  void toggleDescription() => isDescriptionExpanded.value = !isDescriptionExpanded.value;
  void toggleDetails() => isDetailsExpanded.value = !isDetailsExpanded.value;
  void toggleAmenities() => isAmenitiesExpanded.value = !isAmenitiesExpanded.value;

  void bookNow() {
    Get.to(() => BookingDateScreen(listing: listing));
  }
}