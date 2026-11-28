import 'dart:async';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:yatos/features/owner/listings/controller/add_boat_controller.dart';

// একটা suggestion (search এ লিখলে নিচে যেগুলো দেখায়)
class PlacePrediction {
  final String placeId;
  final String mainText;     // মোটা অংশ (যেমন "Miami Marina")
  final String secondaryText; // হালকা অংশ (যেমন "USA")
  PlacePrediction({
    required this.placeId,
    required this.mainText,
    required this.secondaryText,
  });
}

// বড় map screen এর জন্য controller
class MapPickerController extends GetxController {
  // ⚠️ আপনার Google key (Places API চালু থাকতে হবে)
  static const _apiKey = 'AIzaSyBU6R6rAB1oGwWdOZGVPMntyqj6R_595Yg';

  final _dio = Dio();

  // আগের screen এর AddBoatController — এখানে ঠিকানা ফেরত পাঠাব
  final boat = Get.find<AddBoatController>();

  // map এর এখনকার মাঝখানের জায়গা
  final center = const LatLng(25.0772, 55.1385).obs;

  // ওই জায়গার ঠিকানা (লেখা)
  final address = ''.obs;

  // ঠিকানা খোঁজা হচ্ছে কিনা
  final loading = false.obs;

  // search এ লিখলে নিচে যে suggestion list দেখাবে
  final predictions = <PlacePrediction>[].obs;

  final searchCtrl = TextEditingController();

  GoogleMapController? mapController;

  Timer? _debounce;        // টাইপের সাথে সাথে যেন বারবার call না হয়
  bool _deniedShown = false; // "Places API চালু করুন" বার্তা একবারই দেখাব

  @override
  void onInit() {
    super.onInit();
    center.value = boat.pickedLocation.value;
    _updateAddress(center.value);
  }

  // map নড়লে — মাঝখানের জায়গা মনে রাখি
  void onCameraMove(CameraPosition pos) => center.value = pos.target;

  // map থামলে — ওই জায়গার ঠিকানা বের করি
  Future<void> onCameraIdle() => _updateAddress(center.value);

  // lat/lng → ঠিকানা (লেখা)
  Future<void> _updateAddress(LatLng pos) async {
    loading.value = true;
    try {
      final places =
      await placemarkFromCoordinates(pos.latitude, pos.longitude);
      if (places.isNotEmpty) {
        final p = places.first;
        address.value = [
          p.name,
          p.subLocality,
          p.locality,
          p.administrativeArea,
          p.country,
        ].whereType<String>().where((e) => e.trim().isNotEmpty).join(', ');
      }
    } catch (_) {
      // ঠিকানা না পেলে আগেরটাই থাকবে
    }
    loading.value = false;
  }

  // ═══════════ search এ টাইপ করলে — suggestion আনা ═══════════
  void onSearchChanged(String value) {
    _debounce?.cancel();
    if (value.trim().isEmpty) {
      predictions.clear();
      return;
    }
    // টাইপ থামার ~০.৩ সেকেন্ড পর একবার call হবে
    _debounce = Timer(const Duration(milliseconds: 350),
            () => _fetchPredictions(value.trim()));
  }

  Future<void> _fetchPredictions(String input) async {
    try {
      final res = await _dio.get(
        'https://maps.googleapis.com/maps/api/place/autocomplete/json',
        queryParameters: {'input': input, 'key': _apiKey},
      );
      final data = res.data;
      final status = data['status'];

      if (status == 'OK') {
        predictions.value = (data['predictions'] as List).map((p) {
          final sf = p['structured_formatting'] ?? {};
          return PlacePrediction(
            placeId: p['place_id'] ?? '',
            mainText: sf['main_text'] ?? (p['description'] ?? ''),
            secondaryText: sf['secondary_text'] ?? '',
          );
        }).toList();
      } else {
        predictions.clear();
        // key/Places API ঠিকঠাক না থাকলে একবার জানিয়ে দিই
        if (status == 'REQUEST_DENIED' && !_deniedShown) {
          _deniedShown = true;
          Get.snackbar('Places API',
              'Enable "Places API" for your Google key in Cloud Console.');
        }
      }
    } catch (_) {
      predictions.clear();
    }
  }

  // ═══════════ একটা suggestion এ tap করলে ═══════════
  Future<void> selectPrediction(PlacePrediction p) async {
    FocusManager.instance.primaryFocus?.unfocus(); // keyboard বন্ধ
    searchCtrl.text =
        [p.mainText, p.secondaryText].where((e) => e.isNotEmpty).join(', ');
    predictions.clear();

    try {
      final res = await _dio.get(
        'https://maps.googleapis.com/maps/api/place/details/json',
        queryParameters: {
          'place_id': p.placeId,
          'fields': 'geometry',
          'key': _apiKey,
        },
      );
      final loc = res.data['result']?['geometry']?['location'];
      if (loc != null) {
        final target = LatLng(
          (loc['lat'] as num).toDouble(),
          (loc['lng'] as num).toDouble(),
        );
        // map ওই জায়গায় চলে যাবে → থামলে ঠিকানা নিজে থেকেই বসবে
        mapController?.animateCamera(
          CameraUpdate.newLatLngZoom(target, 15),
        );
      }
    } catch (_) {
      Get.snackbar('Error', 'Could not load that place.');
    }
  }

  // keyboard এর search চাপলে (suggestion না বেছে) — পুরোনো নিয়মে খুঁজি
  Future<void> search() async {
    final q = searchCtrl.text.trim();
    if (q.isEmpty) return;
    try {
      final results = await locationFromAddress(q);
      if (results.isNotEmpty) {
        final loc = results.first;
        mapController?.animateCamera(
          CameraUpdate.newLatLngZoom(
              LatLng(loc.latitude, loc.longitude), 14),
        );
      }
    } catch (_) {
      Get.snackbar('Not found', 'Could not find that place.');
    }
  }

  // Add Address চাপলে — ঠিকানা location screen এ পাঠাই
  void confirm() {
    boat.address.text = address.value;
    boat.pickedLocation.value = center.value;
    Get.back();
  }

  @override
  void onClose() {
    _debounce?.cancel();
    searchCtrl.dispose();
    super.onClose();
  }
}