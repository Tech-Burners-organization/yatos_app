import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:yatos/services/app_theme_service.dart';
import '../../../config/images_url.dart';
import '../../../routes/app_routes.dart';

// একটা slide এর তথ্য: ছবি, বড় লেখা, ছোট লেখা
class OnboardingSlide {
  final String image;
  final String title;
  final String subtitle;
  const OnboardingSlide({
    required this.image,
    required this.title,
    required this.subtitle,
  });
}

class OnboardingController extends GetxController {
  final pageController = PageController();
  final currentPage = 0.obs; // এখন কোন slide এ আছি

  late final String role; // welcome থেকে আসা: 'user' বা 'owner'

  @override
  void onInit() {
    super.onInit();
    role = (Get.arguments as String?) ?? 'user'; // কিছু না এলে user
  }

  // role অনুযায়ী থিমের রঙ (dots এর রঙ)
  Color get themeColor =>
      role == 'owner' ? const Color(0xFFD4A431) : const Color(0xFF6558F5);

  // role অনুযায়ী কোন slide গুলো দেখাবে
  List<OnboardingSlide> get slides =>
      role == 'owner' ? _ownerSlides : _userSlides;

  bool get isLastPage => currentPage.value == slides.length - 1;

  // "Get Started" চাপলে — শেষ slide না হলে পরের slide, হলে login এ
  void next() {
    if (isLastPage) {
      _finish();
    } else {
      pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeIn,
      );
    }
  }

  void _finish() {
    Get.find<AppThemeService>().setRole(role);
    Get.offAllNamed(AppRoutes.login);
  }

  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }

  // ── USER slides ──────────────────────────────
  final _userSlides = const [
    OnboardingSlide(
      image: ImagesLink.onboardPlane,
      title: 'Plan your luxury adventure with YATOS',
      subtitle: 'Boats & aircraft — all in one place.',
    ),
    OnboardingSlide(
      image: ImagesLink.onboardCruise,
      title: 'Find the experience that matches your mood',
      subtitle:
      'Filter by style, size, location, or vibe — romantic, party, or private luxury.',
    ),
    OnboardingSlide(
      image: ImagesLink.onboardParty,
      title: "It's your trip. Make it unforgettable",
      subtitle:
      'Add crew, catering, concierge, and experiences — all in just a few taps.',
    ),
    OnboardingSlide(
      image: ImagesLink.welcomeBg,
      title: 'YATOS concierge with Seamless bookings',
      subtitle:
      'Every listing is vetted. Your booking is secure. All you do is enjoy the ride.',
    ),
  ];

  // ── OWNER slides  ──────────────────────────
  final _ownerSlides = const [
    OnboardingSlide(
      image: ImagesLink.onboardHelicopter,
      title: 'Share your luxury on the sea with YATOS',
      subtitle:
      'List your boat or aircraft and reach thousands of verified guests looking for premium experiences.',
    ),
    OnboardingSlide(
      image: ImagesLink.onboardCruise,
      title: 'Manage your schedule, set your own rules',
      subtitle:
      'Self-pilot or chartered? Seasonal pricing? Booking rules? You decide everything.',
    ),
    OnboardingSlide(
      image: ImagesLink.onboardParty,
      title: 'Create unforgettable experiences',
      subtitle:
      'Add catering, crew, DJs, water sports, or concierge services to elevate your listing.',
    ),
    OnboardingSlide(
      image: ImagesLink.welcomeBg,
      title: 'Secure earnings. Global exposure.',
      subtitle:
      'Every user is ID-verified. Payments are protected. You focus on hosting — we handle the rest.',
    ),
  ];
}