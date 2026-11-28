import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AuthController extends GetxController {
  // input box গুলোর লেখা ধরে রাখে
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  // password দেখা/লুকানো
  final isPasswordHidden = true.obs;
  void togglePassword() => isPasswordHidden.value = !isPasswordHidden.value;

  // ভুল হলে এই লেখা দেখাবে (যেমন "Incorrect password")
  final errorText = ''.obs;

  // "Log in" চাপলে
  void login() {
    errorText.value = ''; // আগের ভুল মুছে দাও

    // আপাতত শুধু খালি কিনা চেক করছি (পরে server যুক্ত হবে)
    if (emailController.text.isEmpty || passwordController.text.isEmpty) {
      errorText.value = 'Please enter email and password.';
      return;
    }

    // TODO: এখানে পরে আসল server login বসবে।
    // আপাতত সরাসরি পরের screen এ পাঠাচ্ছি (পরে role অনুযায়ী home এ যাবে)।
    Get.snackbar('Login', 'Login successful (demo)');
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}