import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:yatos/config/app_colors.dart';
import 'package:yatos/services/app_theme_service.dart';

// Verify Your Booking — ৪ ঘরে গেস্টের trip কোড বসিয়ে Trip started
// onVerified() — Trip started চাপলে যা করবে (এখানে booking কে Picked করা)
class VerifyBookingScreen extends StatefulWidget {
  final VoidCallback onVerified;
  const VerifyBookingScreen({super.key, required this.onVerified});

  @override
  State<VerifyBookingScreen> createState() => _VerifyBookingScreenState();
}

class _VerifyBookingScreenState extends State<VerifyBookingScreen> {
  final theme = Get.find<AppThemeService>();

  // ৪টা ঘরের জন্য ৪টা controller + focus
  final _controllers = List.generate(4, (_) => TextEditingController());
  final _focus = List.generate(4, (_) => FocusNode());

  @override
  void dispose() {
    for (final c in _controllers) {
      c.dispose();
    }
    for (final f in _focus) {
      f.dispose();
    }
    super.dispose();
  }

  // একটা ঘরে লেখা হলে পরের ঘরে যাও, মুছলে আগের ঘরে
  void _onChanged(int i, String v) {
    if (v.isNotEmpty && i < 3) {
      _focus[i + 1].requestFocus();
    } else if (v.isEmpty && i > 0) {
      _focus[i - 1].requestFocus();
    }
    setState(() {}); // বোতাম সচল/নিষ্ক্রিয় করতে
  }

  bool get _allFilled =>
      _controllers.every((c) => c.text.trim().isNotEmpty);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.dark),
          onPressed: () => Get.back(),
        ),
        title: Text('Verify Your Booking',
            style: GoogleFonts.poppins(
                fontSize: 18,
                fontWeight: FontWeight.w500,
                color: AppColors.black)),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              const SizedBox(height: 16),
              Text(
                'Ask the guest for their trip code and enter it below to begin the rental',
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(
                    fontSize: 16, height: 1.5, color: AppColors.grey),
              ),
              const SizedBox(height: 40),

              // ৪টা কোড ঘর
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: List.generate(4, (i) => _codeBox(i)),
              ),

              const Spacer(),

              // Trip started — সব ঘর ভরলে সচল
              SizedBox(
                height: 52,
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _allFilled
                      ? () {
                    widget.onVerified();
                  }
                      : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: theme.primary,
                    disabledBackgroundColor:
                    theme.primary.withOpacity(0.5),
                    foregroundColor: Colors.white,
                    disabledForegroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  child: Text('Trip started',
                      style: GoogleFonts.poppins(
                          fontSize: 16, fontWeight: FontWeight.w500)),
                ),
              ),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  Widget _codeBox(int i) {
    return SizedBox(
      width: 70,
      height: 56,
      child: TextField(
        controller: _controllers[i],
        focusNode: _focus[i],
        textAlign: TextAlign.center,
        keyboardType: TextInputType.number,
        maxLength: 1,
        style: GoogleFonts.poppins(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: AppColors.black),
        decoration: InputDecoration(
          counterText: '', // নিচের 0/1 কাউন্টার লুকাই
          contentPadding: EdgeInsets.zero,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Color(0xFFE6E6E6)),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Color(0xFFE6E6E6)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: theme.primary),
          ),
        ),
        onChanged: (v) => _onChanged(i, v),
      ),
    );
  }
}