import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:yatos/config/app_colors.dart';
import 'package:yatos/routes/app_routes.dart';
import 'package:yatos/services/app_theme_service.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final theme = Get.find<AppThemeService>();

  final _email = TextEditingController(); // এই screen এর নিজের email box
  String _error = '';

  @override
  void dispose() {
    // শুধু এই screen বন্ধ হলেই box টা বন্ধ হবে — আগে নয়
    _email.dispose();
    super.dispose();
  }

  // "Continue" চাপলে
  void _onContinue() {
    setState(() => _error = '');

    final email = _email.text.trim();

    // ১) খালি কিনা চেক
    if (email.isEmpty) {
      setState(() => _error = 'Please enter your email.');
      return;
    }

    // ২) email ঠিক আছে কিনা (সহজ চেক — @ আর . আছে কিনা)
    if (!email.contains('@') || !email.contains('.')) {
      setState(() => _error = 'Please enter a valid email.');
      return;
    }

    // TODO: পরে server এ reset code পাঠানোর কাজ এখানে বসবে
    Get.snackbar('Sent', 'Verification code sent (demo)');

    // Verify Code screen
    Get.toNamed(AppRoutes.verifyCode, arguments: {'next': AppRoutes.resetPassword});
  }

  @override
  Widget build(BuildContext context) {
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
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 8),

              Text(
                'Forgot password?',
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                  color: AppColors.dark,
                ),
              ),
              const SizedBox(height: 8),

              Text(
                'Please enter your registered email to reset your password.',
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(
                  color: AppColors.grey,
                  fontSize: 16,
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 28),

              // Email box
              TextField(
                controller: _email,
                keyboardType: TextInputType.emailAddress,
                decoration: _boxDecoration('Email'),
              ),

              // ভুল হলে লাল মেসেজ
              if (_error.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Text(
                    _error,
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
      ),
    );
  }

  // input box এর সাজ (login screen এর মতোই)
  InputDecoration _boxDecoration(String label) {
    return InputDecoration(
      labelText: label,
      floatingLabelBehavior: FloatingLabelBehavior.auto,
      labelStyle: const TextStyle(color: AppColors.grey),
      floatingLabelStyle: const TextStyle(color: AppColors.grey),
      contentPadding:
      const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Color(0xFFDDDDDD)),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Color(0xFFDDDDDD)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Color(0xFFDDDDDD)),
      ),
    );
  }
}