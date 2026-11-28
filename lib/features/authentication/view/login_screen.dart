import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:yatos/config/app_colors.dart';
import 'package:yatos/config/images_url.dart';
import 'package:yatos/routes/app_routes.dart';
import 'package:yatos/services/app_theme_service.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final theme = Get.find<AppThemeService>();

  final _email = TextEditingController();
  final _password = TextEditingController();

  bool _passwordHidden = true;
  String _error = '';

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  // "Log in" চাপলে
  void _login() {
    setState(() => _error = '');

    final email = _email.text.trim();
    final password = _password.text;

    if (email.isEmpty) {
      setState(() => _error = 'Please enter your email.');
      return;
    }

    if (!_isValidEmail(email)) {
      setState(() => _error = 'Please enter a valid email address.');
      return;
    }

    if (password.isEmpty) {
      setState(() => _error = 'Please enter your password.');
      return;
    }

    // TODO: এখানে পরে আসল server login বসবে।
    Get.snackbar('Login', 'Login successful (demo)');

    // role অনুযায়ী Home এ পাঠাই। offAllNamed — পেছনের login/signup
    // মুছে দেয়, যাতে back চাপলে আবার login এ ফিরে না আসে।
    // user home বানানো হলে এখানে isOwner দেখে আলাদা করবেন।
    // Get.offAllNamed(AppRoutes.ownerMain);
    Get.offAllNamed(theme.isOwner ? AppRoutes.ownerMain : AppRoutes.userMain);
  }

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
              // উপরে ডানে "Skip" (owner হলে দেখাবে না)
              Obx(() => theme.isOwner
                  ? const SizedBox(height: 8)
                  : Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () {}, // পরে home এ পাঠাবে
                  child: Text('Skip',
                      style:
                      GoogleFonts.poppins(color: AppColors.dark)),
                ),
              )),
              const SizedBox(height: 8),

              Obx(() => Text(
                theme.isOwner ? 'Log in' : 'Yatos member',
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                    color: AppColors.dark),
              )),
              const SizedBox(height: 8),
              Text(
                'Please enter your registered email and password to continue.',
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(
                    color: AppColors.grey, fontSize: 16, height: 1.4),
              ),
              const SizedBox(height: 28),

              // Email box
              TextField(
                controller: _email,
                keyboardType: TextInputType.emailAddress,
                decoration: _boxDecoration('Email'),
              ),
              const SizedBox(height: 24),

              // Password box
              TextField(
                controller: _password,
                obscureText: _passwordHidden,
                decoration: _boxDecoration('Password').copyWith(
                  suffixIcon: IconButton(
                    icon: SvgPicture.asset(
                      // লুকানো থাকলে বন্ধ চোখ, দেখা গেলে খোলা চোখ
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

              // ভুল হলে লাল মেসেজ
              if (_error.isEmpty)
                const SizedBox(height: 8)
              else
                Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Text(
                    _error,
                    style:
                    const TextStyle(color: AppColors.error, fontSize: 13),
                  ),
                ),
              const SizedBox(height: 8),

              // Forgot Password — রঙ theme থেকে
              Align(
                alignment: Alignment.centerLeft,
                child: GestureDetector(
                  onTap: () => Get.toNamed(AppRoutes.forgotPassword),
                  child: Obx(() => Text(
                    'Forgot Password?',
                    style: GoogleFonts.poppins(
                      color: theme.primary,
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  )),
                ),
              ),
              const SizedBox(height: 48),

              // Log in বাটন — রঙ theme থেকে
              Obx(() => SizedBox(
                height: 52,
                child: ElevatedButton(
                  onPressed: _login,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: theme.primary,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  child: Text('Log in',
                      style: GoogleFonts.poppins(
                          fontSize: 16, fontWeight: FontWeight.w500)),
                ),
              )),
              const SizedBox(height: 36),

              _orDivider(),
              const SizedBox(height: 36),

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
              const SizedBox(height: 38),

              // নিচে "Create account"
              Center(
                child: Column(
                  children: [
                    Text("Don't have an account yet?",
                        style: GoogleFonts.poppins(
                            color: AppColors.textColor, fontSize: 14)),
                    const SizedBox(height: 6),
                    GestureDetector(
                      onTap: () => Get.toNamed(AppRoutes.createAccount),
                      child: Obx(() => Text(
                        'Create account',
                        style: GoogleFonts.poppins(
                            color: theme.primary,
                            fontSize: 16,
                            fontWeight: FontWeight.w500),
                      )),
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

  // input box এর সাজ — একবার লিখে দুই box এই ব্যবহার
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