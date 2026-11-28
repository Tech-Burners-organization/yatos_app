import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:yatos/config/images_url.dart';
import 'package:yatos/routes/app_routes.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();


    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeIn),
    );

    Future.delayed(const Duration(seconds: 1), () {
      _animationController.forward();
    });

    Future.delayed(const Duration(seconds: 3), () {
      // ⚠️ টেস্টের জন্য সরাসরি Owner Home এ যাচ্ছি।
      // আসল app এ ফেরানোর সময় এই দুই লাইন মুছে
      //Get.find<AppThemeService>().setRole('owner');
      //Get.find<AppThemeService>().setRole('user');
      //Get.offAllNamed(AppRoutes.ownerMain);
      //Get.offAllNamed(AppRoutes.userMain);
      Get.offAllNamed(AppRoutes.welcome);
    });
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F1C2E),
      body: Stack(
        children: [
          Center(
            child: Container(
              width: 440,
              height: 180,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(600),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF5B6CFF).withOpacity(0.25),
                    blurRadius: 200,
                  ),
                ],
              ),
            ),
          ),

          // logo — fade animation
          Center(
            child: FadeTransition(
              opacity: _fadeAnimation,
              child: Image.asset(
                ImagesLink.logo,
                height: 120,
                fit: BoxFit.contain,
              ),
            ),
          ),
        ],
      ),
    );
  }
}