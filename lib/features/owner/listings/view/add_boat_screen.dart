import 'package:dotted_border/dotted_border.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:yatos/config/app_colors.dart';
import 'package:yatos/config/images_url.dart';
import 'package:yatos/features/owner/listings/controller/add_boat_controller.dart';
import 'package:yatos/services/app_theme_service.dart';

// Add Boat/Aircraft — ধাপ ১: information (type দেখে লেখা বদলায়)
class AddBoatScreen extends StatelessWidget {
  final bool showStepIndicator;
  const AddBoatScreen({super.key, this.showStepIndicator = true});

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
        title: Text(isAir ? 'Aircraft Information' : 'Boat Information',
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
                _stepIndicator(theme, isAir, doneStep: 0, activeStep: 0),
              if (showStepIndicator) const SizedBox(height: 24),
              const SizedBox(height: 24),

              Text('Upload Photos/Video',
                  style: GoogleFonts.poppins(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: AppColors.black)),
              const SizedBox(height: 12),

              Obx(() => Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _uploadBox(c),
                  if (c.photo.value != null) ...[
                    const SizedBox(width: 12),
                    _photoPreview(c),
                  ],
                ],
              )),
              const SizedBox(height: 20),

              // dropdown গুলো — type অনুযায়ী তালিকা + hint
              Obx(() => _dropdown(
                hint: isAir ? 'Aircraft type' : 'Boat type',
                value: c.boatType.value,
                items: c.typeOptions,
                onChanged: (v) => c.boatType.value = v,
              )),
              const SizedBox(height: 16),
              Obx(() => _dropdown(
                hint: 'Brand',
                value: c.brand.value,
                items: c.brandOptions,
                onChanged: (v) => c.brand.value = v,
              )),
              const SizedBox(height: 16),
              Obx(() => _dropdown(
                hint: 'Model',
                value: c.model.value,
                items: c.modelOptions,
                onChanged: (v) => c.model.value = v,
              )),
              const SizedBox(height: 16),

              TextField(
                controller: c.lengthM,
                keyboardType: TextInputType.number,
                decoration: _boxDecoration('Length (m)'),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: c.lengthFt,
                keyboardType: TextInputType.number,
                decoration: _boxDecoration('Length (in ft)'),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: c.capacity,
                keyboardType: TextInputType.number,
                decoration: _boxDecoration(isAir
                    ? 'Boarding capacity'
                    : 'Maximum Capacity (Number of guests)'),
              ),

              Obx(() => c.error.value.isEmpty
                  ? const SizedBox.shrink()
                  : Padding(
                padding: const EdgeInsets.only(top: 12),
                child: Text(c.error.value,
                    style: const TextStyle(
                        color: AppColors.error, fontSize: 13)),
              )),
              const SizedBox(height: 28),

              SizedBox(
                height: 52,
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: c.onStep1Continue,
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
              const SizedBox(height: 20),
            ],
          ),
        ),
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

  Widget _uploadBox(AddBoatController c) {
    return GestureDetector(
      onTap: c.pickPhoto,
      child: DottedBorder(
        options: RoundedRectDottedBorderOptions(
          color: const Color(0xFFE6E6E6),
          strokeWidth: 1.2,
          dashPattern: const [8, 8],
          radius: const Radius.circular(14),
        ),
        child: Container(
          width: 152,
          height: 120,
          decoration: BoxDecoration(
            color: const Color(0xFFFAFAFA),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SvgPicture.asset(ImagesLink.uploadIcon),
              const SizedBox(height: 8),
              Text('Upload',
                  style: GoogleFonts.poppins(
                      fontSize: 14, color: Color(0xFF2E2E2E))),
            ],
          ),
        ),
      ),
    );
  }

  Widget _photoPreview(AddBoatController c) {
    return Expanded(
      child: SizedBox(
        height: 124,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(14),
              child: Image.file(
                c.photo.value!,
                width: double.infinity,
                height: 124,
                fit: BoxFit.cover,
              ),
            ),
            Positioned(
              top: -6,
              right: -6,
              child: GestureDetector(
                onTap: () => c.photo.value = null,
                child: const CircleAvatar(
                  radius: 11,
                  backgroundColor: Color(0xFFF67A61),
                  child: Icon(Icons.close, color: Colors.white, size: 14),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _dropdown({
    required String hint,
    required String? value,
    required List<String> items,
    required ValueChanged<String?> onChanged,
  }) {
    return DropdownButtonFormField2<String>(
      value: value,
      isExpanded: true,
      decoration: InputDecoration(
        labelText: hint,
        floatingLabelBehavior: FloatingLabelBehavior.auto,
        labelStyle: const TextStyle(color: AppColors.grey),
        floatingLabelStyle: const TextStyle(color: AppColors.grey),
        contentPadding:
        const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: Color(0xFFE6E6E6)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: Color(0xFFE6E6E6)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: Color(0xFFE6E6E6)),
        ),
      ),
      hint: Text(hint, style: const TextStyle(color: AppColors.grey)),
      iconStyleData: const IconStyleData(
        icon: Icon(Icons.keyboard_arrow_down, color: AppColors.black),
      ),
      dropdownStyleData: DropdownStyleData(
        maxHeight: 320,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: const Color(0xFFE6E6E6)),
        ),
        offset: const Offset(0, -4),
      ),
      menuItemStyleData: const MenuItemStyleData(
        height: 48,
        padding: EdgeInsets.symmetric(horizontal: 16),
      ),
      selectedItemBuilder: (context) {
        return items.map((e) {
          return Container(
            alignment: Alignment.centerLeft,
            child: Text(
              e,
              style: GoogleFonts.poppins(fontSize: 14, color: AppColors.dark),
            ),
          );
        }).toList();
      },
      items: List.generate(items.length, (i) {
        final isLast = i == items.length - 1;
        return DropdownMenuItem<String>(
          value: items[i],
          child: Container(
            width: double.infinity,
            decoration: BoxDecoration(
              border: isLast
                  ? null
                  : const Border(
                bottom:
                BorderSide(color: Color(0xFFEEEEEE), width: 1),
              ),
            ),
            alignment: Alignment.centerLeft,
            child: Text(items[i], style: GoogleFonts.poppins(fontSize: 14)),
          ),
        );
      }),
      onChanged: onChanged,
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