import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:yatos/config/images_url.dart';
import 'package:yatos/features/welcome_screen/welcome_controller.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<WelcomeController>();

    return Scaffold(
      body: Stack(
        children: [
          // ── ব্যাকগ্রাউন্ড ছবি ──────────────────────────────
          Positioned.fill(
            child: Image.asset(
              ImagesLink.welcomeBg,
              fit: BoxFit.cover,
              // ছবি না পেলে app crash না করে teal রঙ দেখাবে
              errorBuilder: (context, error, stackTrace) => Container(
                color: const Color(0xFF2E8B86),
              ),
            ),
          ),

          // ── নিচের সাদা card ───────────────────────────────
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(24, 12, 24, 40),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius:
                BorderRadius.vertical(top: Radius.circular(28)),
              ),
              child: SafeArea(
                top: false,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 60,
                      height: 5,
                      decoration: BoxDecoration(
                        color: const Color(0xFFC2C2C2),
                        borderRadius: BorderRadius.circular(100),
                      ),
                    ),
                    const SizedBox(height: 28),

                    Image.asset(ImagesLink.logo, height: 100),
                    const SizedBox(height: 32),

                    Text(
                      'How would you like to use YATOS?',
                      textAlign: TextAlign.center,
                      style: GoogleFonts.poppins(
                        fontSize: 32,
                        fontWeight: FontWeight.w500,
                        color: Color(0xFF000000),
                      ),
                    ),
                    const SizedBox(height: 28),

                    // Obx = select বদলালে বাটনের রঙ নিজে থেকে আপডেট হয়
                    Obx(() {
                      final sel = controller.selected.value;
                      return Column(
                        children: [
                          _choiceButton(
                            text: 'I want to Book',
                            isSelected: sel == 'user',
                            selectedColor: const Color(0xFF6558F5),
                            onTap: controller.chooseUser,
                          ),
                          const SizedBox(height: 16),

                          _choiceButton(
                            text: 'I want to List',
                            isSelected: sel == 'owner',
                            selectedColor: const Color(0xFFD4A431),
                            onTap: controller.chooseOwner,
                          ),
                        ],
                      );
                    }),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _choiceButton({
    required String text,
    required bool isSelected,
    required Color selectedColor,
    required VoidCallback onTap,
  }) {
    return SizedBox(
      width: double.infinity,
      height: 52,
      child: ElevatedButton(
        onPressed: onTap,
        style: ElevatedButton.styleFrom(
          backgroundColor:
          isSelected ? selectedColor : const Color(0xFFF0F0F0),
          foregroundColor:
          isSelected ? Colors.white : const Color(0xFF000000),
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        child: Text(
          text,
          style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w500),
        ),
      ),
    );
  }
}