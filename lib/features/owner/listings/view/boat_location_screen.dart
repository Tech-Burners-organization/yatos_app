import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:yatos/config/app_colors.dart';
import 'package:yatos/features/owner/listings/controller/add_boat_controller.dart';
import 'package:yatos/features/owner/listings/controller/map_picker_controller.dart';
import 'package:yatos/features/owner/listings/view/map_picker_screen.dart';
import 'package:yatos/services/app_theme_service.dart';

// ধাপ ৩: Location (boat/aircraft — type দেখে অল্প লেখা বদলায়)
class BoatLocationScreen extends StatelessWidget {
  final bool showStepIndicator;
  const BoatLocationScreen({super.key, this.showStepIndicator = true});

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
        title: Text('Location',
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
                  doneStep: c.isLocationFilled ? 3 : 2,
                  activeStep: 2,
                )),
              if (showStepIndicator) const SizedBox(height: 20),

              Text(isAir ? 'Exact aircraft location' : 'Exact boat location',
                  style: GoogleFonts.poppins(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: AppColors.black)),
              const SizedBox(height: 12),

              _miniMap(c),
              const SizedBox(height: 16),

              TextField(
                controller: c.address,
                decoration: _boxDecoration('Address'),
              ),
              const SizedBox(height: 24),

              // ───── Pickup ─────
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Pickup',
                      style: GoogleFonts.poppins(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          color: AppColors.textColor)),
                  if (c.editing != null)
                    _addButton(theme, 'Add Pickup', c.addPickup),
                ],
              ),
              const SizedBox(height: 12),
              TextField(
                controller: c.pickup,
                decoration: _boxDecoration(
                    isAir ? 'Departure Airport' : 'Port/Marina name'),
              ),
              Obx(() => Column(
                children: c.extraPickups
                    .map((ctrl) => Padding(
                  padding: const EdgeInsets.only(top: 12),
                  child: TextField(
                    controller: ctrl,
                    decoration: _boxDecoration(isAir
                        ? 'Departure Airport'
                        : 'Port/Marina name'),
                  ),
                ))
                    .toList(),
              )),
              const SizedBox(height: 24),

              // ───── Drop-off ─────
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Drop-off',
                      style: GoogleFonts.poppins(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          color: AppColors.textColor)),
                  if (c.editing != null)
                    _addButton(theme, 'Add Drop-off', c.addDropOff),
                ],
              ),
              const SizedBox(height: 12),
              TextField(
                controller: c.dropOff,
                decoration: _boxDecoration(
                    isAir ? 'Arrival Airport' : 'Port/Marina name'),
              ),
              Obx(() => Column(
                children: c.extraDropOffs
                    .map((ctrl) => Padding(
                  padding: const EdgeInsets.only(top: 12),
                  child: TextField(
                    controller: ctrl,
                    decoration: _boxDecoration(isAir
                        ? 'Arrival Airport'
                        : 'Port/Marina name'),
                  ),
                ))
                    .toList(),
              )),

              Obx(() => c.error.value.isEmpty
                  ? const SizedBox.shrink()
                  : Padding(
                padding: const EdgeInsets.only(top: 12),
                child: Text(c.error.value,
                    style: const TextStyle(
                        color: AppColors.error, fontSize: 13)),
              )),
              const SizedBox(height: 24),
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
              onPressed: c.onStep3SaveListing,
              style: ElevatedButton.styleFrom(
                backgroundColor: theme.primary,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              child: Text(c.editing != null ? 'Save' : 'Save My Listing',
                  style: GoogleFonts.poppins(
                      fontSize: 16, fontWeight: FontWeight.w500)),
            ),
          ),
        ),
      ),
    );
  }

  Widget _addButton(AppThemeService theme, String label, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: theme.primary),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.add, size: 16, color: theme.primary),
            const SizedBox(width: 4),
            Text(label,
                style: GoogleFonts.poppins(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: theme.primary)),
          ],
        ),
      ),
    );
  }

  Widget _miniMap(AddBoatController c) {
    return SizedBox(
      height: 160,
      width: double.infinity,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(14),
        child: Obx(() => GoogleMap(
          initialCameraPosition: CameraPosition(
            target: c.pickedLocation.value,
            zoom: 14,
          ),
          markers: {
            Marker(
              markerId: const MarkerId('boat'),
              position: c.pickedLocation.value,
            ),
          },
          onMapCreated: (m) => c.smallMapController = m,
          onTap: (_) => Get.to(
                () => const MapPickerScreen(),
            binding: BindingsBuilder(
                    () => Get.lazyPut(() => MapPickerController())),
          ),
          scrollGesturesEnabled: false,
          zoomGesturesEnabled: false,
          rotateGesturesEnabled: false,
          tiltGesturesEnabled: false,
          zoomControlsEnabled: false,
          myLocationButtonEnabled: false,
        )),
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