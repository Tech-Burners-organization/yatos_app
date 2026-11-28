import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pinput/pinput.dart';
import 'package:yatos/config/app_colors.dart';
import 'package:yatos/routes/app_routes.dart';
import 'package:yatos/services/app_theme_service.dart';

class UserMobileVerifyScreen extends StatefulWidget {
  const UserMobileVerifyScreen({super.key});

  @override
  State<UserMobileVerifyScreen> createState() => _UserMobileVerifyScreenState();
}

class _UserMobileVerifyScreenState extends State<UserMobileVerifyScreen> {
  final theme = Get.find<AppThemeService>();

  String _code = '';
  int _secondsLeft = 105;
  Timer? _timer;
  String _error = '';

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _startTimer() {
    _timer?.cancel();
    setState(() => _secondsLeft = 105);
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (_secondsLeft <= 0) {
        t.cancel();
      } else {
        setState(() => _secondsLeft--);
      }
    });
  }

  String get _timerText {
    final m = (_secondsLeft ~/ 60).toString().padLeft(2, '0');
    final s = (_secondsLeft % 60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  void _onResend() {
    // TODO: পরে server এ আবার SMS OTP পাঠানোর কাজ এখানে বসবে
    _startTimer();
    Get.snackbar('Sent', 'New code sent (demo)');
  }

  // ───── Continue চাপলে ─────
  void _onContinue() {
    setState(() => _error = '');

    if (_code.length < 4) {
      setState(() => _error = 'Please enter the 4-digit code.');
      return;
    }

    // TODO: পরে server এ code মিলিয়ে দেখার (verify) আসল কাজ এখানে বসবে।

    // verify সফল → Edit Profile screen এ ফিরে যাচ্ছি, result: true পাঠিয়ে
    Get.back(result: true);
  }

  @override
  Widget build(BuildContext context) {
    final defaultPin = PinTheme(
      width: 70,
      height: 50,
      textStyle: GoogleFonts.poppins(
        fontSize: 20,
        fontWeight: FontWeight.w500,
        color: AppColors.dark,
      ),
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xFFDDDDDD)),
        borderRadius: BorderRadius.circular(12),
      ),
    );

    return Scaffold(
      backgroundColor: Colors.white,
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
                'We just sent you a 4-digit verification code to phone number.',
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(
                  color: AppColors.grey,
                  fontSize: 16,
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 28),
              Center(
                child: Pinput(
                  length: 4,
                  keyboardType: TextInputType.number,
                  defaultPinTheme: defaultPin,
                  focusedPinTheme: defaultPin.copyWith(
                    decoration: defaultPin.decoration!.copyWith(
                      border: Border.all(color: theme.primary, width: 1.2),
                    ),
                  ),
                  submittedPinTheme: defaultPin.copyWith(
                    decoration: defaultPin.decoration!.copyWith(
                      border: Border.all(color: theme.primary),
                    ),
                  ),
                  onChanged: (value) => _code = value,
                ),
              ),
              const SizedBox(height: 20),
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
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
        child: SizedBox(
          height: 52,
          child: ElevatedButton(
            onPressed: _onContinue,
            style: ElevatedButton.styleFrom(
              backgroundColor: theme.primary,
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
    );
  }
}