import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:yatos/config/app_colors.dart';
import 'package:yatos/config/images_url.dart';
import 'package:yatos/routes/app_routes.dart';
import 'package:yatos/services/app_theme_service.dart';

class ResetPasswordScreen extends StatefulWidget {
  const ResetPasswordScreen({super.key});

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  final theme = Get.find<AppThemeService>();

  final _newPassword = TextEditingController();
  final _confirmPassword = TextEditingController();

  bool _newHidden = true;     // New password লুকানো আছে কিনা
  bool _confirmHidden = true; // Confirm password লুকানো আছে কিনা
  String _error = '';

  @override
  void dispose() {
    // screen বন্ধ হলে box গুলো পরিষ্কার করা
    _newPassword.dispose();
    _confirmPassword.dispose();
    super.dispose();
  }

  // "Update Password" চাপলে
  void _onUpdate() {
    setState(() => _error = '');

    final p1 = _newPassword.text;
    final p2 = _confirmPassword.text;

    // ১) দুইটাই দেওয়া হয়েছে কিনা
    if (p1.isEmpty || p2.isEmpty) {
      setState(() => _error = 'Please fill in both fields.');
      return;
    }

    // ২) password যথেষ্ট লম্বা কিনা (এখানে কমপক্ষে ৮ — চাইলে বদলাতে পারেন)
    if (p1.length < 8) {
      setState(() => _error = 'Password must be at least 8 characters.');
      return;
    }

    // ৩) দুইটা password মিলেছে কিনা
    if (p1 != p2) {
      setState(() => _error = 'Passwords do not match.');
      return;
    }

    // TODO: পরে server এ নতুন password পাঠানোর কাজ এখানে বসবে
    Get.snackbar('Done', 'Password updated successfully (demo)');

    // password বদলানো হয়ে গেলে আবার Login screen এ ফেরত পাঠাচ্ছি।
    // offAllNamed = পেছনের সব screen মুছে দেয়, তাই back চাপলে
    // আবার reset screen এ ফিরে আসবে না।
    Get.offAllNamed(AppRoutes.login);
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
                'Reset Password',
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                  color: AppColors.dark,
                ),
              ),
              const SizedBox(height: 8),

              Text(
                'Please create unique and strong password.',
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(
                  color: AppColors.grey,
                  fontSize: 16,
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 28),

              // New password box
              _passwordField(
                label: 'New password',
                controller: _newPassword,
                hidden: _newHidden,
                onToggle: () => setState(() => _newHidden = !_newHidden),
              ),
              const SizedBox(height: 20),

              // Confirm password box
              _passwordField(
                label: 'Confirm password',
                controller: _confirmPassword,
                hidden: _confirmHidden,
                onToggle: () =>
                    setState(() => _confirmHidden = !_confirmHidden),
              ),

              // ভুল হলে লাল মেসেজ
              if (_error.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(top: 12),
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

      // Update Password বাটন নিচে আটকানো
      bottomNavigationBar: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
          child: SizedBox(
            height: 52,
            child: ElevatedButton(
              onPressed: _onUpdate,
              style: ElevatedButton.styleFrom(
                backgroundColor: theme.primary, // role অনুযায়ী রঙ
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              child: Text(
                'Update Password',
                style: GoogleFonts.poppins(
                    fontSize: 16, fontWeight: FontWeight.w500),
              ),
            ),
          ),
        ),
      ),
    );
  }

  // একটা password box বানানোর জন্য (চোখ সহ) — দুই box এই ব্যবহার
  Widget _passwordField({
    required String label,
    required TextEditingController controller,
    required bool hidden,
    required VoidCallback onToggle,
  }) {
    return TextField(
      controller: controller,
      obscureText: hidden, // true হলে লেখা লুকানো (•••)
      decoration: _boxDecoration(label).copyWith(
        suffixIcon: IconButton(
          icon: SvgPicture.asset(
            // লুকানো থাকলে বন্ধ চোখ, দেখা গেলে খোলা চোখ
            hidden ? ImagesLink.eyeClose : ImagesLink.eyeOpen,
            width: 22,
            height: 22,
            placeholderBuilder: (_) => const Icon(
              Icons.visibility_off,
              color: AppColors.grey,
              size: 22,
            ),
          ),
          onPressed: onToggle,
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