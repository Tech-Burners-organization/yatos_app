import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:yatos/features/onboarding/onboarding_controller.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.find<OnboardingController>();

    return Scaffold(
      body: Stack(
        children: [
          // ── slide গুলো (swipe করা যাবে) ──────────────────
          PageView.builder(
            controller: c.pageController,
            itemCount: c.slides.length,
            onPageChanged: (i) => c.currentPage.value = i,
            itemBuilder: (context, index) {
              final slide = c.slides[index];
              return Stack(
                fit: StackFit.expand,
                children: [
                  // ব্যাকগ্রাউন্ড ছবি (না পেলে teal রঙ)
                  Image.asset(
                    slide.image,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) =>
                        Container(color: const Color(0xFF2E8B86)),
                  ),
                  // নিচে কালো ছায়া — যাতে সাদা লেখা পড়া যায়
                  Container(
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.center,
                        end: Alignment.bottomCenter,
                        colors: [Colors.transparent, Colors.black87],
                      ),
                    ),
                  ),
                ],
              );
            },
          ),

          // ── আধা-স্বচ্ছ card (লেখা + dots + বাটন এর ভেতরে) ──
          SafeArea(
            top: false,
            child: Align(
              alignment: Alignment.bottomCenter,
              child: Padding(
                // চারপাশে ২০px ফাঁক
                padding: const EdgeInsets.all(20),
                child: ClipRRect(
                  // কোণা গোল ৩০px
                  borderRadius: BorderRadius.circular(30),
                  child: BackdropFilter(
                    // পেছনে হালকা blur (৫)
                    filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 24, vertical: 32),
                      decoration: BoxDecoration(
                        // কালো রঙ ২০% স্বচ্ছ
                        color: Colors.black.withOpacity(0.20),
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          // Obx = slide বদলালে লেখা/dots নিজে থেকে আপডেট হয়
                          Obx(() {
                            final slide = c.slides[c.currentPage.value];
                            return Column(
                              children: [
                                Text(
                                  slide.title,
                                  textAlign: TextAlign.center,
                                  style: GoogleFonts.poppins(
                                    color: Colors.white,
                                    fontSize: 32,
                                    fontWeight: FontWeight.w500,
                                    height: 1.2,
                                  ),
                                ),
                                const SizedBox(height: 16),
                                Text(
                                  slide.subtitle,
                                  textAlign: TextAlign.center,
                                  style: GoogleFonts.poppins(
                                    color: Colors.white,
                                    fontSize: 16,
                                    height: 1.4,
                                  ),
                                ),
                                const SizedBox(height: 30),
                                _dots(c),
                                const SizedBox(height: 20),
                              ],
                            );
                          }),
            
                          // Get Started বাটন
                          SizedBox(
                            width: double.infinity,
                            height: 52,
                            child: ElevatedButton(
                              onPressed: c.next,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.white,
                                foregroundColor: Colors.black,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(16),
                                ),
                              ),
                              child: Text(
                                'Get Started',
                                style: GoogleFonts.poppins(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w500),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _dots(OnboardingController c) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(50),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
          decoration: BoxDecoration(
            color: Colors.black.withOpacity(0.30),
            borderRadius: BorderRadius.circular(50),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: List.generate(c.slides.length, (i) {
              final isActive = i == c.currentPage.value;
              return AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                margin: const EdgeInsets.symmetric(horizontal: 2),
                width: isActive ? 18 : 6,
                height: 6,
                decoration: BoxDecoration(
                  color: isActive ? c.themeColor : Color(0xFF737373),
                  borderRadius: BorderRadius.circular(50),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}