import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:yatos/features/owner/listings/model/listing_model.dart';

class PricingController extends GetxController {
  final Listing listing;
  PricingController(this.listing);

  // dropdown এর অপশন
  final durations = const ['1 Day', '2 Day', '3 Day', '4 Day', '5 Day', '6 Day', '7 Day'];

  final minDuration = RxnString();
  final maxDuration = RxnString();
  final price = TextEditingController();

  final error = ''.obs;

  @override
  void onInit() {
    super.onInit();
    // আগের data ফিরিয়ে আনি
    if (listing.minDuration.isNotEmpty) minDuration.value = listing.minDuration;
    if (listing.maxDuration.isNotEmpty) maxDuration.value = listing.maxDuration;
    price.text = listing.price;
  }

  void onSave() {
    error.value = '';
    if (minDuration.value == null) {
      error.value = 'Please select minimum rental duration.';
      return;
    }
    if (maxDuration.value == null) {
      error.value = 'Please select maximum rental duration.';
      return;
    }
    if (price.text.trim().isEmpty) {
      error.value = 'Please enter the price.';
      return;
    }

    listing.minDuration = minDuration.value!;
    listing.maxDuration = maxDuration.value!;
    listing.price = price.text.trim();
    listing.pricingDone.value = true;
    Get.back();
  }

  @override
  void onClose() {
    price.dispose();
    super.onClose();
  }
}