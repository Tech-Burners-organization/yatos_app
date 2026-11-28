import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:yatos/config/app_colors.dart';
import 'package:yatos/config/images_url.dart';
import 'package:yatos/routes/app_routes.dart';
import 'package:yatos/services/app_theme_service.dart';

class AccountSetupCompleteScreen extends StatefulWidget {
  const AccountSetupCompleteScreen({super.key});

  @override
  State<AccountSetupCompleteScreen> createState() =>
      _AccountSetupCompleteScreenState();
}

class _AccountSetupCompleteScreenState
    extends State<AccountSetupCompleteScreen> {
  final theme = Get.find<AppThemeService>();

  // user এর background এর বেগুনি রং
  static const _userBg = Color(0xFF9E96F9);

  Timer? _timer;

  @override
  void initState() {
    super.initState();

    // screen খোলার ৩ সেকেন্ড পর Home এ পাঠাও
    _timer = Timer(const Duration(seconds: 3), () {
      // role অনুযায়ী আলাদা home এ যাবে
      if (theme.isOwner) {
        Get.offAllNamed(AppRoutes.ownerMain);
      } else {
        Get.offAllNamed(AppRoutes.userMain);
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isOwner = theme.isOwner;

    final bgColor = isOwner ? Colors.white : _userBg;
    final titleColor = isOwner ? AppColors.dark : Colors.white;
    final subColor =
    isOwner ? AppColors.grey : Colors.white.withValues(alpha: 0.9);

    return Scaffold(
      backgroundColor: bgColor,
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    isOwner
                        ? ImagesLink.successGreen
                        : ImagesLink.successWhite,
                    width: 100,
                    errorBuilder: (_, __, ___) => Icon(
                      Icons.check_circle,
                      size: 90,
                      color: isOwner ? Colors.green : Colors.white,
                    ),
                  ),
                  const SizedBox(height: 20),

                  Text(
                    'Account Created Successfully!',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.poppins(
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                      color: titleColor,
                    ),
                  ),
                  const SizedBox(height: 8),

                  Text(
                    "Your account has been set up and you're ready to explore unforgettable boat experiences.",
                    textAlign: TextAlign.center,
                    style: GoogleFonts.poppins(
                      fontSize: 16,
                      height: 1.5,
                      color: subColor,
                    ),
                  ),
                ],
            ),
          ),
        ),
      ),
    );
  }
}