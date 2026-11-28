import 'package:get/get.dart';
import 'package:yatos/features/owner/listings/model/listing_model.dart';

// একটা experience অপশন (শিরোনাম + কয়েকটা বুলেট)
class ExperienceItem {
  final String title;
  final List<String> bullets;
  const ExperienceItem(this.title, this.bullets);
}

class ExperienceController extends GetxController {
  final Listing listing;
  ExperienceController(this.listing);

  // ছবি অনুযায়ী হুবহু
  final items = const [
    ExperienceItem('Family / Friends Gathering',
        ['A cozy setup for bonding, meals & fun on board']),
    ExperienceItem('Business Meeting',
        ['A quiet and professional setting to network or  close deals in private']),
    ExperienceItem('Party in Style',
        ['For nightlife vibes – music, lights & cocktails']),
    ExperienceItem('Special Occasions',
        ['Celebrate weddings, anniversaries, or promos']),
    ExperienceItem('Self-Serve / Self-Captain',
        ['Take the helm with your license — true freedom', 'Fishing available']),
    ExperienceItem('Excursions',
        ['Adventure add-ons: Scuba diving, Snorkelling']),
  ];

  final selected = <String>{}.obs;

  @override
  void onInit() {
    super.onInit();
    selected.addAll(listing.experiences);
  }

  bool isOn(String title) => selected.contains(title);

  void toggle(String title) {
    if (selected.contains(title)) {
      selected.remove(title);
    } else {
      selected.add(title);
    }
  }

  void onSave() {
    listing.experiences = selected.toList();
    listing.experienceDone.value = true;
    Get.back();
  }
}