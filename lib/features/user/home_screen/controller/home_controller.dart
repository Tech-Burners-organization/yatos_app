import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:yatos/config/images_url.dart';
import 'package:yatos/features/user/home_screen/model/listing_model.dart';

// Smart Suggestions wizard step
enum SuggestionStep { experience, location, people }

class HomeController extends GetxController {

  bool get isStep1Done => experiences.isNotEmpty;

  bool get isStep2Done =>
      selectedCountry.value.isNotEmpty &&
          selectedCity.value.isNotEmpty &&
          marinaName.value.trim().isNotEmpty;

  bool get isStep3Done => maxPeople.value > 0;
  // ───── Tab ─────
  // 0 = Boat, 1 = Air
  final tabIndex = 0.obs;
  void changeTab(int i) {
    tabIndex.value = i;
    _applyFilters();
  }

  // ───── Search ─────
  final searchQuery = ''.obs;

  // ───── Hero banner carousel ─────
  final bannerIndex = 0.obs;
  final isNavigating = false.obs;

  Future<T?> safeNavigate<T>(Future<T?> Function() action) async {
    if (isNavigating.value) return null;
    isNavigating.value = true;
    try {
      final result = await action();
      await Future.delayed(const Duration(milliseconds: 50));
      return result;
    } finally {
      isNavigating.value = false;
    }
  }

  // ───── Smart Suggestion state ─────
  final hasSuggestion = false.obs;
  final suggestionStep = SuggestionStep.experience.obs;

  // Step 1 — experience (multi select)
  final experiences = <String>{}.obs;
  static const allExperiences = [
    'Business Meeting',
    'Family / Friends Gathering',
    'Party in Style',
    'Special Occasions',
    'Self-Serve / Self-Captain',
    'Excursions',
  ];

  // Step 2 — location
  final selectedCountry = ''.obs;
  final selectedCity = ''.obs;
  final marinaName = ''.obs;

  static const countryCities = <String, List<String>>{
    'United States': ['Miami', 'Los Angeles', 'New York', 'San Diego'],
    'Italy': ['Rome', 'Venice', 'Amalfi'],
    'Greece': ['Athens', 'Santorini', 'Mykonos'],
    'UAE': ['Dubai', 'Abu Dhabi'],
    'Thailand': ['Phuket', 'Koh Samui'],
    'Australia': ['Sydney', 'Gold Coast'],
    'Mexico': ['Cancun', 'Los Cabos'],
  };

  List<String> get citiesForCountry =>
      countryCities[selectedCountry.value] ?? [];

  // Step 3 — people (range slider, 0–130)
  final minPeople = 0.0.obs;
  final maxPeople = 130.0.obs;

  // ───── Filter state ─────
  final minPrice = 0.0.obs;
  final maxPrice = 500.0.obs;

  // rental type filter
  final filterBareboat = false.obs;
  final filterWithCaptain = false.obs;

  // boat type filter
  final filterBoatTypes = <String>{}.obs;
  static const boatTypes = [
    'Yacht', 'Pontoon', 'Center Console',
    'Deck Boat', 'Cuddy Cabin', 'Houseboat', 'Bowrider',
  ];

  // activity filter
  final filterActivities = <String>{}.obs;
  static const activities = [
    'Local discovery', 'Relaxation cruise',
    'Scuba diving', 'Romantic getaway',
    'Sunset', 'Birthday',
    'Marriage proposal', 'Easy to navigate',
    'Family gathering',
  ];

  // ───── Listings ─────
  final _all = <ListingModel>[
    ListingModel(
      id: '1',
      title: 'A Yacht Boat - Sunseeker Predator 74 XPS',
      image: ImagesLink.yachtSample,
      location: 'Miami Marina, USA',
      pricePerDay: 250,
      rating: 4.1,
      reviewCount: 200,
      type: 'boat',
      boatType: 'Yacht',
      rentalType: 'Self-Pilot',
      capacity: 100,
      category: 'Family & Friend Gathering',
      country: 'United States',
      city: 'Miami',
    ),
    ListingModel(
      id: '2',
      title: 'Deck Boats – BayIiner GX2030',
      image: ImagesLink.yachtSample,
      location: 'Miami Beach, Inc',
      pricePerDay: 392,
      rating: 4.5,
      reviewCount: 180,
      type: 'boat',
      boatType: 'Deck Boat',
      rentalType: 'With Captain',
      capacity: 80,
      category: 'Business Meeting',
      country: 'United States',
      city: 'Miami',
    ),
    ListingModel(
      id: '3',
      title: 'Cuddy Cabin – 255 Sundancer',
      image: ImagesLink.yachtSample,
      location: 'Miami Beach, Inc',
      pricePerDay: 339,
      rating: 4.0,
      reviewCount: 150,
      type: 'boat',
      boatType: 'Cuddy Cabin',
      rentalType: 'Self-Pilot',
      capacity: 40,
      category: 'Party Boat',
      country: 'United States',
      city: 'Miami',
    ),
    ListingModel(
      id: '4',
      title: 'Experience Maldives by Air',
      image: ImagesLink.yachtSample,
      location: 'Maldives',
      pricePerDay: 500,
      rating: 5.0,
      reviewCount: 90,
      type: 'air',
      boatType: 'Helicopter',
      rentalType: 'With Captain',
      capacity: 20,
      category: 'Special Occasions',
      country: 'Maldives',
      city: 'Male',
    ),
    ListingModel(
      id: '5',
      title: 'Party Yacht - Ocean Alexander 100',
      image: ImagesLink.yachtSample,
      location: 'Miami Marina, USA',
      pricePerDay: 480,
      rating: 4.8,
      reviewCount: 95,
      type: 'boat',
      boatType: 'Yacht',
      rentalType: 'With Captain',
      capacity: 130,
      category: 'Party Boat',
      country: 'United States',
      city: 'Miami',
    ),
  ].obs;

  final filtered = <ListingModel>[].obs;

  // ───── Home categories ─────
  static const categories = [
    'Family & Friend Gathering',
    'Business Meeting',
    'Party Boat',
    'Special Occasions',
    'Jet Skis',
  ];

  final favoriteIds = <String>{}.obs;

  void toggleFavorite(String id) {
    if (favoriteIds.contains(id)) {
      favoriteIds.remove(id);
    } else {
      favoriteIds.add(id);
    }
  }

  @override
  void onInit() {
    super.onInit();
    _applyFilters();
  }

  // ───── Smart Suggestions ─────
  void toggleExperience(String exp) {
    if (experiences.contains(exp)) {
      experiences.remove(exp);
    } else {
      experiences.add(exp);
    }
  }

  void nextStep() {
    switch (suggestionStep.value) {
      case SuggestionStep.experience:
        suggestionStep.value = SuggestionStep.location;
        break;
      case SuggestionStep.location:
        suggestionStep.value = SuggestionStep.people;
        break;
      case SuggestionStep.people:
        _applySuggestions();
        break;
    }
  }

  void skipSuggestions() {
    hasSuggestion.value = false;
    suggestionStep.value = SuggestionStep.experience;
    experiences.clear();
    selectedCountry.value = '';
    selectedCity.value = '';
    marinaName.value = '';
    minPeople.value = 0;
    maxPeople.value = 130;
    _applyFilters();
  }

  void _applySuggestions() {
    Get.back();
    Future.microtask(() {
      hasSuggestion.value = true;
      _applyFilters();
    });
  }

  void editSuggestion() {
    suggestionStep.value = SuggestionStep.experience;
  }

  // ───── Filter ─────
  void applyFilter() {
    Get.back();
    _applyFilters();
  }

  void clearFilter() {
    minPrice.value = 0;
    maxPrice.value = 500;
    filterWithCaptain.value = false;
    filterBareboat.value = false;
    filterBoatTypes.clear();
    filterActivities.clear();
    _applyFilters();
  }

  /*void _applyFilters() {
    final currentType = tabIndex.value == 0 ? 'boat' : 'air';

    filtered.value = _all.where((l) {
      // tab filter
      if (l.type != currentType) return false;

      // price filter
      if (l.pricePerDay < minPrice.value ||
          l.pricePerDay > maxPrice.value) return false;

      // rental type filter
      if (filterBareboat.value || filterWithCaptain.value) {
        final rt = l.rentalType.toLowerCase();
        bool match = false;
        if (filterBareboat.value && rt.contains('self')) match = true;
        if (filterWithCaptain.value && rt.contains('captain')) match = true;
        if (!match) return false;
      }

      // search filter
      if (searchQuery.value.trim().isNotEmpty) {
        if (!l.title.toLowerCase().contains(searchQuery.value.trim().toLowerCase())) {
          return false;
        }
      }

      // boat type filter
      if (filterBoatTypes.isNotEmpty &&
          !filterBoatTypes.contains(l.boatType)) return false;

      // smart suggestion filters
      if (hasSuggestion.value) {
        if (selectedCountry.value.isNotEmpty &&
            l.country != selectedCountry.value) return false;
        if (selectedCity.value.isNotEmpty &&
            l.city != selectedCity.value) return false;
        // group-এর সবার জন্য capacity থাকা লাগবে
        if (l.capacity < maxPeople.value.toInt()) return false;
      }

      return true;
    }).toList();
  }*/

  // price range helper
  RangeValues get priceRange =>
      RangeValues(minPrice.value, maxPrice.value);

  void setPriceRange(RangeValues v) {
    minPrice.value = v.start;
    maxPrice.value = v.end;
  }

  List<ListingModel> _filterByType(String type) {
    return _all.where((l) {
      if (l.type != type) return false;

      if (l.pricePerDay < minPrice.value ||
          l.pricePerDay > maxPrice.value) return false;

      if (filterBareboat.value || filterWithCaptain.value) {
        final rt = l.rentalType.toLowerCase();
        bool match = false;
        if (filterBareboat.value && rt.contains('self')) match = true;
        if (filterWithCaptain.value && rt.contains('captain')) match = true;
        if (!match) return false;
      }

      if (searchQuery.value.trim().isNotEmpty) {
        if (!l.title.toLowerCase().contains(searchQuery.value.trim().toLowerCase())) {
          return false;
        }
      }

      if (filterBoatTypes.isNotEmpty &&
          !filterBoatTypes.contains(l.boatType)) return false;

      if (hasSuggestion.value) {
        if (selectedCountry.value.isNotEmpty &&
            l.country != selectedCountry.value) return false;
        if (selectedCity.value.isNotEmpty &&
            l.city != selectedCity.value) return false;
        if (l.capacity < maxPeople.value.toInt()) return false;
      }

      return true;
    }).toList();
  }

  void _applyFilters() {
    final currentType = tabIndex.value == 0 ? 'boat' : 'air';
    filtered.value = _filterByType(currentType);
  }

// ── নতুন getter: দুইটা ট্যাবের কোনো একটাতেও ডেটা আছে কিনা ──
  bool get anyTabHasResults =>
      _filterByType('boat').isNotEmpty || _filterByType('air').isNotEmpty;
}