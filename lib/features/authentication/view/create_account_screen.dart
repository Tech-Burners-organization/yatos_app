import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:yatos/config/app_colors.dart';
import 'package:yatos/config/images_url.dart';
import 'package:yatos/routes/app_routes.dart';
import 'package:yatos/services/app_theme_service.dart';

class CreateAccountScreen extends StatefulWidget {
  const CreateAccountScreen({super.key});

  @override
  State<CreateAccountScreen> createState() => _CreateAccountScreenState();
}

class _CreateAccountScreenState extends State<CreateAccountScreen> {
  final theme = Get.find<AppThemeService>();

  final _firstName = TextEditingController();
  final _lastName = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();

  bool _passwordHidden = true;
  bool _agreed = false;
  String _error = '';

  @override
  void dispose() {
    _firstName.dispose();
    _lastName.dispose();
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  // "Create Account" চাপলে
  void _createAccount() {
    setState(() => _error = '');

    final first = _firstName.text.trim();
    final last = _lastName.text.trim();
    final email = _email.text.trim();
    final password = _password.text;

    // এক এক করে চেক — কোনটা ফাঁকা/ভুল সেটা পরিষ্কার বলে দেয়
    if (first.isEmpty) {
      setState(() => _error = 'Please enter your first name.');
      return;
    }
    if (last.isEmpty) {
      setState(() => _error = 'Please enter your last name.');
      return;
    }
    if (email.isEmpty) {
      setState(() => _error = 'Please enter your email.');
      return;
    }
    if (!_isValidEmail(email)) {
      setState(() => _error = 'Please enter a valid email address.');
      return;
    }
    if (password.isEmpty) {
      setState(() => _error = 'Please enter a password.');
      return;
    }
    if (password.length < 8) {
      setState(() => _error = 'Password must be at least 8 characters.');
      return;
    }
    if (!_agreed) {
      setState(() => _error = 'Please agree to the Terms & Privacy Policy.');
      return;
    }

    // TODO: এখানে পরে server এ account খোলার কাজ বসবে।
    Get.snackbar('Account', 'Account created (demo)');

    // Verify Code screen
    Get.toNamed(AppRoutes.verifyCode, arguments: {'next': AppRoutes.phoneVerify});
  }

  // email ঠিক আছে কিনা যাচাই
  bool _isValidEmail(String email) {
    final pattern = RegExp(r'^[\w.\-]+@([\w\-]+\.)+[\w\-]{2,}$');
    return pattern.hasMatch(email);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 16),

              Text(
                'Create account',
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                    color: AppColors.dark),
              ),
              const SizedBox(height: 8),
              Text(
                'Please enter details below or continue with your social account',
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(
                    color: AppColors.grey, fontSize: 16, height: 1.4),
              ),
              const SizedBox(height: 24),

              // First name + Last name — পাশাপাশি দুই box
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _firstName,
                      decoration: _boxDecoration('First name'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: TextField(
                      controller: _lastName,
                      decoration: _boxDecoration('Last name'),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // Email box
              TextField(
                controller: _email,
                keyboardType: TextInputType.emailAddress,
                decoration: _boxDecoration('Email'),
              ),
              const SizedBox(height: 20),

              // Password box (চোখ সহ)
              TextField(
                controller: _password,
                obscureText: _passwordHidden,
                decoration: _boxDecoration('Password').copyWith(
                  suffixIcon: IconButton(
                    icon: SvgPicture.asset(
                      _passwordHidden
                          ? ImagesLink.eyeClose
                          : ImagesLink.eyeOpen,
                      width: 22,
                      height: 22,
                      placeholderBuilder: (_) => const Icon(
                          Icons.visibility_off,
                          color: AppColors.grey,
                          size: 22),
                    ),
                    onPressed: () =>
                        setState(() => _passwordHidden = !_passwordHidden),
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // "I agree with the Terms & Privacy Policy" — checkbox সহ
              GestureDetector(
                onTap: () => setState(() => _agreed = !_agreed),
                child: Row(
                  children: [
                    SizedBox(
                      width: 24,
                      height: 24,
                      child: Checkbox(
                        value: _agreed,
                        activeColor: theme.primary,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(4),
                        ),
                        onChanged: (v) =>
                            setState(() => _agreed = v ?? false),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text.rich(
                        TextSpan(
                          text: 'I agree with the ',
                          style: GoogleFonts.poppins(
                              color: AppColors.textColor, fontSize: 12),
                          children: [
                            TextSpan(
                              text: 'Terms of Use',
                              style: TextStyle(
                                  color: theme.primary,
                                  fontWeight: FontWeight.w400),
                            ),
                            const TextSpan(text: ' & '),
                            TextSpan(
                              text: 'Privacy Policy',
                              style: TextStyle(
                                  color: theme.primary,
                                  fontWeight: FontWeight.w400),
                            ),
                          ],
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
                    style:
                    const TextStyle(color: AppColors.error, fontSize: 13),
                  ),
                ),
              const SizedBox(height: 20),

              // Create Account বাটন
              SizedBox(
                height: 52,
                child: ElevatedButton(
                  onPressed: _createAccount,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: theme.primary,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  child: Text('Create Account',
                      style: GoogleFonts.poppins(
                          fontSize: 16, fontWeight: FontWeight.w500)),
                ),
              ),
              const SizedBox(height: 28),

              _orDivider(),
              const SizedBox(height: 28),

              // Google বাটন
              _socialButton(
                label: 'Continue with google',
                bg: AppColors.lightGrey,
                textColor: AppColors.dark,
                iconAsset: ImagesLink.googleIcon,
              ),
              const SizedBox(height: 12),

              // Apple বাটন
              _socialButton(
                label: 'Continue with apple',
                bg: Colors.black,
                textColor: Colors.white,
                iconAsset: ImagesLink.appleIcon,
              ),
              const SizedBox(height: 28),

              // নিচে "Are you already registered? Log in"
              Center(
                child: Column(
                  children: [
                    Text('Are you already registered?',
                        style: GoogleFonts.poppins(
                            color: AppColors.textColor, fontSize: 14)),
                    const SizedBox(height: 6),
                    GestureDetector(
                      onTap: () => Get.back(), // আগের Login screen এ ফিরে যাবে
                      child: Text(
                        // owner হলে 'Log in', user হলে 'Yatos member'
                        theme.isOwner ? 'Log in' : 'Yatos member',
                        style: GoogleFonts.poppins(
                            color: theme.primary,
                            fontSize: 16,
                            fontWeight: FontWeight.w500),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
            ],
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

  // "—— Or ——" লাইন
  Widget _orDivider() {
    return Row(
      children: [
        const Expanded(child: Divider(color: Color(0xFFE0E0E0))),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Text('Or',
              style: GoogleFonts.poppins(
                  color: AppColors.hintGrey,
                  fontSize: 14,
                  fontWeight: FontWeight.w500)),
        ),
        const Expanded(child: Divider(color: Color(0xFFE0E0E0))),
      ],
    );
  }

  // Google/Apple button
  Widget _socialButton({
    required String label,
    required Color bg,
    required Color textColor,
    required String iconAsset,
  }) {
    return SizedBox(
      height: 52,
      child: ElevatedButton(
        onPressed: () {},
        style: ElevatedButton.styleFrom(
          backgroundColor: bg,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(
              iconAsset,
              width: 20,
              height: 20,
              placeholderBuilder: (_) => Icon(Icons.image_not_supported,
                  color: textColor, size: 22),
            ),
            const SizedBox(width: 10),
            Text(
              label,
              style: GoogleFonts.poppins(
                  color: textColor, fontSize: 16, fontWeight: FontWeight.w500),
            ),
          ],
        ),
      ),
    );
  }
}