import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:yatos/config/app_colors.dart';
import 'package:yatos/services/app_theme_service.dart';

// Picked → Mark as Dropped চাপলে এই screen আসে
// owner এর কাছ থেকে code নিয়ে enter করলে Trip Completed
class VerifyReturnTripScreen extends StatefulWidget {
  final VoidCallback onVerified;
  const VerifyReturnTripScreen({super.key, required this.onVerified});

  @override
  State<VerifyReturnTripScreen> createState() =>
      _VerifyReturnTripScreenState();
}

class _VerifyReturnTripScreenState
    extends State<VerifyReturnTripScreen> {
  final theme = Get.find<AppThemeService>();

  final _controllers =
  List.generate(4, (_) => TextEditingController());
  final _focus = List.generate(4, (_) => FocusNode());

  @override
  void dispose() {
    for (final c in _controllers) c.dispose();
    for (final f in _focus) f.dispose();
    super.dispose();
  }

  void _onChanged(int i, String v) {
    if (v.isNotEmpty && i < 3) {
      _focus[i + 1].requestFocus();
    } else if (v.isEmpty && i > 0) {
      _focus[i - 1].requestFocus();
    }
    setState(() {});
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
        title: Text('Verify Your Return Trip',
            style: GoogleFonts.poppins(
                fontSize: 16,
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
                'Trip almost done! Enter the code from the boat owner to confirm you\'ve returned the boat.',
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(
                    fontSize: 16, height: 1.5, color: AppColors.grey),
              ),
              const SizedBox(height: 40),

              // ৪টা code ঘর
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children:
                List.generate(4, (i) => _codeBox(i)),
              ),

              const Spacer(),

              SizedBox(
                height: 52,
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _allFilled ? widget.onVerified : null,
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
                  child: Text('Trip Completed',
                      style: GoogleFonts.poppins(
                          fontSize: 16,
                          fontWeight: FontWeight.w500)),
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
      height: 50,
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
          counterText: '',
          contentPadding: EdgeInsets.zero,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide:
            const BorderSide(color: Color(0xFFE6E6E6)),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide:
            const BorderSide(color: Color(0xFFE6E6E6)),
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