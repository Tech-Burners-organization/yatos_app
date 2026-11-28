import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:yatos/features/user/profile/view/user_mobile_verify_screen.dart';

class UserAccountDetailsController extends GetxController {
  // ───── Text field controller গুলো ─────
  final firstNameCtrl = TextEditingController();
  final lastNameCtrl = TextEditingController();
  final emailCtrl = TextEditingController();
  final mobileCtrl = TextEditingController();

  // country code — আপাতত static, পরে country picker বসাতে চাইলে এখানে বদলাবেন
  final countryCode = '+1'.obs;

  // ───── আগের (original) মোবাইল নাম্বার — বদলেছে কিনা বোঝার জন্য ─────
  late String _originalMobile;

  final isSaving = false.obs;

  @override
  void onInit() {
    super.onInit();
    // TODO: এখানে আসল user data (backend/OwnerProfileController থেকে) বসবে।
    // আপাতত নমুনা হিসেবে owner_profile_controller এর মতো data বসালাম।
    firstNameCtrl.text = 'Jackson';
    lastNameCtrl.text = 'graham';
    emailCtrl.text = 'jackson.graham@example.com';
    mobileCtrl.text = '12345 67890';

    _originalMobile = mobileCtrl.text.trim();
  }

  @override
  void onClose() {
    firstNameCtrl.dispose();
    lastNameCtrl.dispose();
    emailCtrl.dispose();
    mobileCtrl.dispose();
    super.onClose();
  }

  // ───── Save চাপলে ─────
  void onSave() {
    final newMobile = mobileCtrl.text.trim();

    if (firstNameCtrl.text.trim().isEmpty ||
        lastNameCtrl.text.trim().isEmpty ||
        emailCtrl.text.trim().isEmpty ||
        newMobile.isEmpty) {
      Get.snackbar('Error', 'Please fill in all fields.');
      return;
    }

    // ───── মোবাইল নাম্বার বদলেছে কিনা / খালি আছে কিনা চেক ─────
    if (newMobile != _originalMobile) {
      // বদলেছে বা খালি ছিল → mobile number তো এখানেই লেখা হয়ে গেছে,
      // তাই "phone number লেখো" screen বাদ দিয়ে সরাসরি OTP screen এ যাচ্ছি।
      // এটা account_setup এর PhoneVerifyScreen না — এটা এই flow এর জন্যই
      // বানানো আলাদা MobileVerifyScreen (শুধু OTP, phone number নেওয়ার
      // ফিল্ড নেই)।
      // TODO: এখানে backend এ OTP পাঠানোর কল বসবে (নতুন নাম্বারে)
      Get.to(() => const UserMobileVerifyScreen())?.then((result) {
        if (result == true) {
          // verify সফল → এখানেই (Edit Profile) snackbar দেখাবে
          // TODO: backend এ নাম/ইমেইল/মোবাইল আসল save call এখানে বসবে
          _originalMobile = newMobile;
          Get.snackbar('Saved', 'Profile updated.');
        }
        // result != true মানে user মাঝপথে back চেপে বেরিয়ে গেছে — কিছু হবে না
      });
      return;
    }

    // ───── মোবাইল নাম্বার বদলায়নি → সরাসরি save করে ফিরে যাও ─────
    isSaving.value = true;
    // TODO: এখানে backend এ name/email update করার আসল কাজ বসবে
    Future.delayed(const Duration(milliseconds: 400), () {
      isSaving.value = false;
      Get.snackbar('Saved', 'Profile updated.');
      Get.back();
    });
  }
}