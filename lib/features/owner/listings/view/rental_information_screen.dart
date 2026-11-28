import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:yatos/config/app_colors.dart';
import 'package:yatos/features/owner/listings/controller/add_boat_controller.dart';
import 'package:yatos/services/app_theme_service.dart';

// ধাপ ২: Rental Information (boat/aircraft — type দেখে লেখা বদলায়)
class RentalInformationScreen extends StatelessWidget {
  final bool showStepIndicator;
  const RentalInformationScreen({super.key, this.showStepIndicator = true});

  @override
  Widget build(BuildContext context) {
    final theme = Get.find<AppThemeService>();
    final c = Get.find<AddBoatController>();
    final isAir = c.isAircraft;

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
        title: Text('Rental Information',
            style: GoogleFonts.poppins(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: AppColors.dark)),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 8),

              if (showStepIndicator)
                Obx(() => _stepIndicator(
                  theme,
                  isAir,
                  doneStep: c.isRentalFilled ? 2 : 1,
                  activeStep: 1,
                )),
              if (showStepIndicator) const SizedBox(height: 16),

              Text('Type of Rental',
                  style: GoogleFonts.poppins(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: AppColors.black)),
              const SizedBox(height: 16),

              // Self-Pilot
              Obx(() => _rentalOption(
                theme,
                checked: c.selfPilot.value,
                onTap: () => c.selfPilot.value = !c.selfPilot.value,
                title: 'Self-Pilot',
                subtitle: isAir
                    ? 'The renter is the operator of the aircraft, and the aircraft is leased on a dry lease basis.'
                    : 'The renter is the master on board, the boat is hired on a self-pilot basis',
              )),
              const SizedBox(height: 12),

              // With captain / With Pilot
              Obx(() => _rentalOption(
                theme,
                checked: c.withCaptain.value,
                onTap: () => c.withCaptain.value = !c.withCaptain.value,
                title: isAir ? 'With Pilot' : 'With captain',
                subtitle: isAir
                    ? 'A licensed pilot-in-command must be present on board at all times.'
                    : 'It is mandatory that a professional caption or the master is on board',
              )),
              const SizedBox(height: 20),

              // Name of boat / Name of aircraft
              TextField(
                controller: c.boatName,
                decoration: _boxDecoration(
                    isAir ? 'Name of aircraft' : 'Name of boat'),
              ),
              const SizedBox(height: 16),

              // description
              TextField(
                controller: c.boatDescription,
                maxLines: 5,
                decoration: _boxDecoration(
                    isAir ? 'Aircraft description' : 'Boat description'),
              ),

              // ───── Rental schedule — শুধু hub থেকে edit করলে (step indicator ছাড়া) ─────
              if (!showStepIndicator) ...[
                const SizedBox(height: 24),
                Text('Rental schedule',
                    style: GoogleFonts.poppins(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: AppColors.black)),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: Obx(() => _timeField(
                        theme,
                        label: 'Start time',
                        value: c.startTime.value,
                        onTap: () => c.pickTime(isStart: true),
                      )),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Obx(() => _timeField(
                        theme,
                        label: 'End time',
                        value: c.endTime.value,
                        onTap: () => c.pickTime(isStart: false),
                      )),
                    ),
                  ],
                ),
              ],

              Obx(() => c.error.value.isEmpty
                  ? const SizedBox.shrink()
                  : Padding(
                padding: const EdgeInsets.only(top: 12),
                child: Text(c.error.value,
                    style: const TextStyle(
                        color: AppColors.error, fontSize: 13)),
              )),
            ],
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 30),
          child: SizedBox(
            height: 52,
            width: double.infinity,
            child: ElevatedButton(
              onPressed: c.onStep2Continue,
              style: ElevatedButton.styleFrom(
                backgroundColor: theme.primary,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              child: Text(c.editing != null ? 'Save' : 'Continue',
                  style: GoogleFonts.poppins(
                      fontSize: 16, fontWeight: FontWeight.w500)),
            ),
          ),
        ),
      ),
    );
  }

  // Start/End time ঘর — চাপলে ঘড়ির picker খোলে
  Widget _timeField(
      AppThemeService theme, {
        required String label,
        required String value,
        required VoidCallback onTap,
      }) {
    final hasValue = value.isNotEmpty;
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        height: 56,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: const Color(0xFFE6E6E6)),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (hasValue)
                    Text(label,
                        style: GoogleFonts.poppins(
                            fontSize: 11, color: AppColors.grey)),
                  Text(
                    hasValue ? value : label,
                    style: GoogleFonts.poppins(
                        fontSize: 15,
                        color: hasValue ? AppColors.black : AppColors.grey),
                  ),
                ],
              ),
            ),
            const Icon(Icons.access_time, color: AppColors.grey, size: 20),
          ],
        ),
      ),
    );
  }

  Widget _rentalOption(
      AppThemeService theme, {
        required bool checked,
        required VoidCallback onTap,
        required String title,
        required String subtitle,
      }) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 22,
            height: 22,
            margin: const EdgeInsets.only(top: 2),
            decoration: BoxDecoration(
              color: checked ? theme.primary : Colors.white,
              borderRadius: BorderRadius.circular(6),
              border: checked
                  ? null
                  : Border.all(color: const Color(0xFFDDDDDD), width: 1.5),
            ),
            child: checked
                ? const Icon(Icons.check, color: Colors.white, size: 16)
                : null,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: GoogleFonts.poppins(
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
                        color: AppColors.black)),
                const SizedBox(height: 8),
                Text(subtitle,
                    style: GoogleFonts.poppins(
                        fontSize: 14, height: 1.4, color: AppColors.grey)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _stepIndicator(AppThemeService theme, bool isAir,
      {required int doneStep, required int activeStep}) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 40),
          child: Row(
            children: [
              _stepCircle(theme, 1, doneStep, activeStep),
              _stepLine(theme, 1, doneStep),
              _stepCircle(theme, 2, doneStep, activeStep),
              _stepLine(theme, 2, doneStep),
              _stepCircle(theme, 3, doneStep, activeStep),
            ],
          ),
        ),
        const SizedBox(height: 4),
        Row(
          children: [
            Expanded(
                child: _stepLabel(
                    isAir ? 'Aircraft\ninformation' : 'Boat\ninformation')),
            Expanded(child: _stepLabel('Rental\nInformation')),
            Expanded(child: _stepLabel('Location')),
          ],
        ),
      ],
    );
  }

  Widget _stepLabel(String text) {
    return Text(text,
        textAlign: TextAlign.center,
        style: GoogleFonts.poppins(fontSize: 11, color: AppColors.grey));
  }

  Widget _stepCircle(
      AppThemeService theme, int step, int doneStep, int activeStep) {
    final isDone = step <= doneStep;
    final isActive = step == activeStep;

    return Container(
      width: 25,
      height: 25,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: (isDone || isActive) ? theme.primary : Colors.white,
        border: (isDone || isActive)
            ? null
            : Border.all(color: const Color(0xFFE5E5E5), width: 1),
      ),
      alignment: Alignment.center,
      child: isDone
          ? const Icon(Icons.check, color: Colors.white, size: 14)
          : Text('$step',
          style: GoogleFonts.poppins(
              fontSize: 12,
              color: isActive ? Colors.white : AppColors.grey)),
    );
  }

  Widget _stepLine(AppThemeService theme, int leftStep, int doneStep) {
    final isDone = leftStep <= doneStep;
    return Expanded(
      child: Container(
        height: 2,
        margin: const EdgeInsets.symmetric(horizontal: 6),
        color: isDone ? theme.primary : const Color(0xFFE5E5E5),
      ),
    );
  }

  InputDecoration _boxDecoration(String label) {
    return InputDecoration(
      labelText: label,
      floatingLabelBehavior: FloatingLabelBehavior.auto,
      labelStyle: const TextStyle(color: AppColors.grey),
      floatingLabelStyle: const TextStyle(color: AppColors.grey),
      contentPadding:
      const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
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
        borderSide: const BorderSide(color: Color(0xFFE6E6E6)),
      ),
    );
  }
}