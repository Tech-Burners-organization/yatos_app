import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ChangePasswordController extends GetxController {
  final currentPasswordCtrl = TextEditingController();
  final newPasswordCtrl = TextEditingController();
  final confirmPasswordCtrl = TextEditingController();

  // প্রতিটা field আলাদা আলাদা ভাবে show/hide করা যাবে
  final showCurrent = false.obs;
  final showNew = false.obs;
  final showConfirm = false.obs;

  final isSaving = false.obs;

  @override
  void onClose() {
    currentPasswordCtrl.dispose();
    newPasswordCtrl.dispose();
    confirmPasswordCtrl.dispose();
    super.onClose();
  }

  void toggleCurrent() => showCurrent.value = !showCurrent.value;
  void toggleNew() => showNew.value = !showNew.value;
  void toggleConfirm() => showConfirm.value = !showConfirm.value;

  // ───── Update Password চাপলে ─────
  void onUpdate() {
    final current = currentPasswordCtrl.text.trim();
    final newPass = newPasswordCtrl.text.trim();
    final confirm = confirmPasswordCtrl.text.trim();

    if (current.isEmpty || newPass.isEmpty || confirm.isEmpty) {
      Get.snackbar('Error', 'Please fill in all fields.');
      return;
    }
    if (newPass.length < 6) {
      Get.snackbar('Error', 'New password must be at least 6 characters.');
      return;
    }
    if (newPass != confirm) {
      Get.snackbar('Error', 'New password and confirm password do not match.');
      return;
    }

    isSaving.value = true;
    // TODO: এখানে backend এ password update করার আসল API কল বসবে
    // (current password যাচাই করে newPass দিয়ে replace করবে)
    Future.delayed(const Duration(milliseconds: 500), () {
      isSaving.value = false;
      Get.snackbar('Success', 'Password updated successfully.');
      Get.back();
    });
  }
}