import 'package:get/get.dart';
import 'package:yatos/features/user/home_screen/model/listing_model.dart';
import 'package:yatos/features/user/home_screen/view/upload_document_screen.dart';

enum RentalType { selfPilot, withCaptain }

class RentalTypeController extends GetxController {
  final ListingModel listing;
  RentalTypeController(this.listing);

  final selectedType = RentalType.selfPilot.obs;

  void selectType(RentalType type) {
    selectedType.value = type;
  }

  void onContinue() {
    if (selectedType.value == RentalType.selfPilot) {
      Get.to(() => UploadDocumentScreen(listing: listing));
    } else {
      Get.snackbar('Continue', 'Reviews screen শীঘ্রই আসছে।');
    }
  }
}