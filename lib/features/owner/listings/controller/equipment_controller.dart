import 'package:get/get.dart';
import 'package:yatos/features/owner/listings/model/listing_model.dart';

// Equipment & Amenities — ৩টা ভাগের চেকবক্স
class EquipmentController extends GetxController {
  final Listing listing;
  EquipmentController(this.listing);

  // ভাগ → আইটেমের তালিকা (ছবি অনুযায়ী হুবহু)
  final sections = const {
    'Main use': [
      'Local discovery', 'Relaxation cruise', 'Scuba diving',
      'Romantic getaway', 'Sunset', 'Birthday', 'Marriage proposal',
      'Easy to navigate', 'Family gathering',
    ],
    'Amenities': [
      'Sound System', 'Bar', 'Wi-Fi', 'Jacuzzi', 'Bluetooth',
      'Water Toys', 'Air Conditioning', 'Towels & Tuileries', 'Food & Drink',
    ],
    'Equipment': [
      'Wakeboard', 'TV', 'Swim ladder', 'Outdoor Speakers', 'Water-ski',
      'Jet-ski', 'Diving equipment', 'Fishing gear', 'Towable tube',
    ],
  };

  // বাছাই করা আইটেম
  final selected = <String>{}.obs;

  @override
  void onInit() {
    super.onInit();
    selected.addAll(listing.equipment); // আগের বাছাই ফিরিয়ে আনি
  }

  bool isOn(String item) => selected.contains(item);

  void toggle(String item) {
    if (selected.contains(item)) {
      selected.remove(item);
    } else {
      selected.add(item);
    }
  }

  void onSave() {
    listing.equipment = selected.toList();
    listing.equipmentDone.value = true;
    Get.back();
  }
}