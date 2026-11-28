import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:yatos/config/app_colors.dart';
import 'package:yatos/routes/app_routes.dart';
import 'package:yatos/services/app_theme_service.dart';


class PhoneVerifyScreen extends StatefulWidget {
  const PhoneVerifyScreen({super.key});

  @override
  State<PhoneVerifyScreen> createState() => _PhoneVerifyScreenState();
}

class _PhoneVerifyScreenState extends State<PhoneVerifyScreen> {
  final theme = Get.find<AppThemeService>();

  final _mobile = TextEditingController();
  String _countryCode = '+1';
  String _error = '';

  // dropdown এ যে দেশগুলো দেখাবে (চাইলে আরও যোগ করতে পারেন)
  final _codes = const [
    {'flag': '🇺🇸', 'code': '+1'},
    {'flag': '🇧🇩', 'code': '+880'},
    {'flag': '🇬🇧', 'code': '+44'},
    {'flag': '🇮🇳', 'code': '+91'},
    {'flag': '🇦🇪', 'code': '+971'},
    {'flag': '🇸🇦', 'code': '+966'},
  ];

  @override
  void dispose() {
    _mobile.dispose();
    super.dispose();
  }

  // "Continue" চাপলে
  void _onContinue() {
    setState(() => _error = '');

    final number = _mobile.text.trim();

    if (number.isEmpty) {
      setState(() => _error = 'Please enter your phone number.');
      return;
    }
    // অন্তত ৬ ডিজিট আছে কিনা (খুব ছোট নম্বর আটকায়)
    if (number.length < 6) {
      setState(() => _error = 'Please enter a valid phone number.');
      return;
    }

    // TODO: পরে server এ OTP পাঠানোর কাজ এখানে বসবে।
    Get.snackbar('Sent', 'Verification code sent (demo)');

    // একই Verify Code screen ব্যবহার করছি
    Get.toNamed(AppRoutes.verifyCode, arguments: {'next': AppRoutes.uploadDocuments});
  }

  @override
  Widget build(BuildContext context) {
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
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 8),

              Text(
                'Verify phone number',
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                    color: AppColors.dark),
              ),
              const SizedBox(height: 8),
              Text(
                'Please enter your phone number to verify your account.',
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(
                    color: AppColors.grey, fontSize: 16, height: 1.4),
              ),
              const SizedBox(height: 28),

              // country code box + mobile number box — পাশাপাশি
              Row(
                children: [
                  // country code dropdown
                  Container(
                    height: 56,
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    decoration: BoxDecoration(
                      border: Border.all(color: const Color(0xFFDDDDDD)),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: DropdownButtonHideUnderline(
                      child: DropdownButton<String>(
                        value: _countryCode,
                        icon: const Icon(Icons.keyboard_arrow_down,
                            color: AppColors.grey),
                        items: _codes
                            .map((c) => DropdownMenuItem(
                          value: c['code'],
                          child: Text('${c['flag']}  ${c['code']}',
                              style: GoogleFonts.poppins(
                                  fontSize: 15,
                                  color: AppColors.dark)),
                        ))
                            .toList(),
                        onChanged: (v) =>
                            setState(() => _countryCode = v ?? '+1'),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),

                  // mobile number box
                  Expanded(
                    child: TextField(
                      controller: _mobile,
                      keyboardType: TextInputType.phone,
                      decoration: _boxDecoration('Mobile number'),
                    ),
                  ),
                ],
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

  // input box এর সাজ (অন্য screen এর মতোই)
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