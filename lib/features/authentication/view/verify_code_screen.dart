import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pinput/pinput.dart';
import 'package:yatos/config/app_colors.dart';
import 'package:yatos/routes/app_routes.dart';
import 'package:yatos/services/app_theme_service.dart';


class VerifyCodeScreen extends StatefulWidget {
  const VerifyCodeScreen({super.key});

  @override
  State<VerifyCodeScreen> createState() => _VerifyCodeScreenState();
}

class _VerifyCodeScreenState extends State<VerifyCodeScreen> {
  final theme = Get.find<AppThemeService>();

  String _code = '';       // user যা টাইপ করছে
  int _secondsLeft = 105;  // 1 মিনিট 45 সেকেন্ড = 105 সেকেন্ড
  Timer? _timer;
  String _error = '';

  @override
  void initState() {
    super.initState();
    _startTimer(); // screen খুললেই টাইমার চালু
  }

  @override
  void dispose() {
    _timer?.cancel(); // screen বন্ধ হলে টাইমার থামাও (নাহলে পেছনে চলতেই থাকবে)
    super.dispose();
  }

  // countdown চালু করা
  void _startTimer() {
    _timer?.cancel();
    setState(() => _secondsLeft = 105);
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (_secondsLeft <= 0) {
        t.cancel(); // ০ এ পৌঁছালে থেমে যাবে
      } else {
        setState(() => _secondsLeft--); // প্রতি সেকেন্ডে ১ কমবে
      }
    });
  }

  // 105 কে "01:45" এর মতো সুন্দর লেখা বানানো
  String get _timerText {
    final m = (_secondsLeft ~/ 60).toString().padLeft(2, '0');
    final s = (_secondsLeft % 60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  // "Resend" চাপলে
  void _onResend() {
    // TODO: পরে server এ আবার code পাঠানোর কাজ এখানে বসবে
    _startTimer(); // টাইমার আবার ১:৪৫ থেকে শুরু
    Get.snackbar('Sent', 'New code sent (demo)');
  }

  // "Continue" চাপলে
  void _onContinue() {
    setState(() => _error = '');

    // ৪ ডিজিট পুরো দেওয়া হয়েছে কিনা চেক
    if (_code.length < 4) {
      setState(() => _error = 'Please enter the 4-digit code.');
      return;
    }

    // TODO: পরে server এ code মিলিয়ে দেখার কাজ এখানে বসবে
    Get.snackbar('Verified', 'Code verified (demo)');

    // যে screen আমাকে ডেকেছে, সে কোথায় যেতে বলেছে সেটা নিচ্ছি।
    // কিছু না বললে default ধরে নিচ্ছি reset password.
    final nextRoute = Get.arguments?['next'] ?? AppRoutes.resetPassword;
    Get.toNamed(nextRoute);
  }

  @override
  Widget build(BuildContext context) {
    // box গুলোর সাধারণ সাজ (একবার লিখে সব box এ ব্যবহার)
    final defaultPin = PinTheme(
      width: 56,
      height: 56,
      textStyle: GoogleFonts.poppins(
        fontSize: 20,
        fontWeight: FontWeight.w500,
        color: AppColors.dark,
      ),
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xFFDDDDDD)),
        borderRadius: BorderRadius.circular(10),
      ),
    );

    return Scaffold(
      backgroundColor: Colors.white,

      // উপরে শুধু back তীর
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.dark),
          onPressed: () => Get.back(),
        ),
      ),

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 8),

              Text(
                'Verify code',
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                  color: AppColors.dark,
                ),
              ),
              const SizedBox(height: 8),

              Text(
                'We just sent you a 4-digit verification code to your email.',
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(
                  color: AppColors.grey,
                  fontSize: 16,
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 28),

              // ৪ ডিজিট box — pinput নিজে নিজে এক box থেকে পরের box এ যায়
              Center(
                child: Pinput(
                  length: 4,
                  keyboardType: TextInputType.number,
                  defaultPinTheme: defaultPin,
                  // টাইপ করার সময় যে box এ আছে সেটার কিনারা theme রঙ এর
                  focusedPinTheme: defaultPin.copyWith(
                    decoration: defaultPin.decoration!.copyWith(
                      border: Border.all(color: theme.primary, width: 1.2),
                    ),
                  ),
                  // লেখা হয়ে গেলে box এর কিনারা theme রঙ
                  submittedPinTheme: defaultPin.copyWith(
                    decoration: defaultPin.decoration!.copyWith(
                      border: Border.all(color: theme.primary),
                    ),
                  ),
                  onChanged: (value) => _code = value,
                ),
              ),
              const SizedBox(height: 20),

              // "Didn't received the code?" + নিচে timer অথবা Resend
              Center(
                child: Column(
                  children: [
                    Text(
                      "Didn't received the code?",
                      style: GoogleFonts.poppins(
                        color: AppColors.grey,
                        fontSize: 13,
                      ),
                    ),
                    const SizedBox(height: 6),

                    // টাইমার ০ না হওয়া পর্যন্ত সময় দেখাবে,
                    // ০ হলে "Resend" লিংক দেখাবে
                    _secondsLeft > 0
                        ? Text(
                      _timerText,
                      style: GoogleFonts.poppins(
                        color: theme.primary,
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    )
                        : GestureDetector(
                      onTap: _onResend,
                      child: Text(
                        'Resend',
                        style: GoogleFonts.poppins(
                          color: theme.primary,
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // ভুল হলে লাল মেসেজ
              if (_error.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(top: 12),
                  child: Text(
                    _error,
                    textAlign: TextAlign.center,
                    style:
                    const TextStyle(color: AppColors.error, fontSize: 13),
                  ),
                ),
            ],
          ),
        ),
      ),

      // Continue বাটন নিচে আটকানো
      bottomNavigationBar: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
          child: SizedBox(
            height: 52,
            child: ElevatedButton(
              onPressed: _onContinue,
              style: ElevatedButton.styleFrom(
                backgroundColor: theme.primary, // role অনুযায়ী রঙ
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              child: Text(
                'Continue',
                style: GoogleFonts.poppins(
                    fontSize: 16, fontWeight: FontWeight.w500),
              ),
            ),
          ),
        ),
      ),
    );
  }
}