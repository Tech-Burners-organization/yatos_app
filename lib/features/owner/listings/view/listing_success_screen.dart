import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:yatos/config/app_colors.dart';
import 'package:yatos/config/images_url.dart';

// "You're All Set, Captain!" — listing শেষ হওয়ার সফল স্ক্রিন
class ListingSuccessScreen extends StatelessWidget {
  final VoidCallback onDone; // ঠিক আছে / নিজে থেকে home এ ফেরা
  final bool isAircraft;     // boat না aircraft — লেখা ঠিক করতে
  const ListingSuccessScreen({
    super.key,
    required this.onDone,
    this.isAircraft = false,
  });

  @override
  Widget build(BuildContext context) {
    // ২ সেকেন্ড পর নিজে থেকেই home এ ফিরবে
    Future.delayed(const Duration(seconds: 2), onDone);

    final noun = isAircraft ? 'aircraft' : 'boat';

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // সবুজ টিক ব্যাজ
                Image.asset(
                  ImagesLink.successGreen,
                  width: 100,
                  errorBuilder: (_, __, ___) => const Icon(
                    Icons.check_circle,
                    size: 90,
                    color: Color(0xFF35C75A),
                  ),
                ),
                const SizedBox(height: 24),

                Text("You're All Set, Captain!",
                    textAlign: TextAlign.center,
                    style: GoogleFonts.poppins(
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                        color: AppColors.black)),
                const SizedBox(height: 8),

                Text(
                  'Your $noun has been listed successfully. Sit back and get ready to welcome your first guest!',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.poppins(
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                      height: 1.5,
                      color: AppColors.grey),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}