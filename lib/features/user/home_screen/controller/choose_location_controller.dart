import 'package:get/get.dart';
import 'package:yatos/features/user/home_screen/model/listing_model.dart';
import 'package:yatos/features/user/home_screen/view/rental_type_screen.dart';

class ChooseLocationController extends GetxController {
  final ListingModel listing;
  ChooseLocationController(this.listing);

  static const locationOptions = ['Miami Beach', 'Bayside Marina', 'Sea Isle Marina'];

  final selectedPickup = 'Miami Beach'.obs;
  final selectedDropoff = 'Miami Beach'.obs;
  final samePickupDropoff = true.obs;

  void selectPickup(String value) {
    selectedPickup.value = value;
    if (samePickupDropoff.value) {
      selectedDropoff.value = value;
    }
  }

  void selectDropoff(String value) {
    selectedDropoff.value = value;
  }

  void toggleSame(bool value) {
    samePickupDropoff.value = value;
    if (value) {
      selectedDropoff.value = selectedPickup.value;
    }
  }

  void onContinue() {
    Get.to(() => RentalTypeScreen(listing: listing));
  }
}