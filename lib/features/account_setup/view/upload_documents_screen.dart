import 'dart:io';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:yatos/config/app_colors.dart';
import 'package:yatos/config/images_url.dart';
import 'package:yatos/routes/app_routes.dart';
import 'package:yatos/services/app_theme_service.dart';

enum _UploadStatus { empty, uploading, done }

class _FileSlot {
  final String title;
  final file = Rxn<File>();
  final status = _UploadStatus.empty.obs;
  _FileSlot(this.title);
}

class UploadDocumentsScreen extends StatefulWidget {
  const UploadDocumentsScreen({super.key});

  @override
  State<UploadDocumentsScreen> createState() => _UploadDocumentsScreenState();
}

class _UploadDocumentsScreenState extends State<UploadDocumentsScreen> {
  final theme = Get.find<AppThemeService>();
  final _picker = ImagePicker();
  final _idNumber = TextEditingController();
  String _error = '';

  late final List<_FileSlot> _slots = [
    _FileSlot('Front of ID proof'),
    _FileSlot('Back of ID proof'),
  ];

  @override
  void dispose() {
    _idNumber.dispose();
    super.dispose();
  }

  // ───── Bottom Sheet (Camera / Gallery) ─────
  void _showPickerSheet(_FileSlot slot) {
    Get.bottomSheet(
      Container(
        padding: const EdgeInsets.symmetric(vertical: 20),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: SafeArea(
          top: false,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Choose an Action',
                        style: GoogleFonts.poppins(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: AppColors.dark)),
                    GestureDetector(
                      onTap: () => Get.back(),
                      child: const Icon(Icons.close, color: AppColors.dark),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              const Divider(height: 1, color: Color(0xFFEEEEEE)),
              const SizedBox(height: 16),
              _actionRow(
                image: ImagesLink.cameraImg,
                label: 'Open Camera',
                onTap: () {
                  Get.back();
                  _getImage(slot, ImageSource.camera);
                },
              ),
              const SizedBox(height: 12),
              _actionRow(
                image: ImagesLink.galleryImg,
                label: 'Choose by Gallery',
                onTap: () {
                  Get.back();
                  _getImage(slot, ImageSource.gallery);
                },
              ),
              const SizedBox(height: 12),
            ],
          ),
        ),
      ),
    );
  }

  Widget _actionRow({
    required String image,
    required String label,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
          decoration: BoxDecoration(
            color: const Color(0xFFF1F6FC),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Row(
            children: [
              Image.asset(image,
                  width: 42,
                  height: 42,
                  errorBuilder: (_, __, ___) =>
                  const Icon(Icons.image_outlined, color: AppColors.grey, size: 42)),
              const SizedBox(width: 10),
              Text(label,
                  style: GoogleFonts.poppins(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: AppColors.black)),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _getImage(_FileSlot slot, ImageSource source) async {
    try {
      final picked = await _picker.pickImage(source: source);
      if (picked == null) return;
      slot.file.value = File(picked.path);
      slot.status.value = _UploadStatus.uploading;
      await Future.delayed(const Duration(milliseconds: 1200));
      slot.status.value = _UploadStatus.done;
    } catch (_) {
      Get.snackbar('Error', 'Could not open. Please try again.');
    }
  }

  void _remove(_FileSlot slot) {
    slot.file.value = null;
    slot.status.value = _UploadStatus.empty;
  }

  // ───── Helpers ─────
  String _fileName(_FileSlot slot) {
    final p = slot.file.value?.path ?? '';
    if (p.isEmpty) return '';
    return p.split(RegExp(r'[/\\]')).last;
  }

  String _fileExt(_FileSlot slot) {
    final n = _fileName(slot);
    final i = n.lastIndexOf('.');
    return i == -1 ? '' : n.substring(i + 1).toUpperCase();
  }

  // ───── Validation & Submit ─────
  void _onSkip() => Get.snackbar('Skipped', 'Document upload skipped (demo)');

  void _onContinue() {
    setState(() => _error = '');
    if (_idNumber.text.trim().isEmpty) {
      setState(() => _error = 'Please enter your ID number.');
      return;
    }
    for (final slot in _slots) {
      if (slot.status.value != _UploadStatus.done) {
        setState(() => _error = 'Please upload ${slot.title}.');
        return;
      }
    }
    Get.toNamed(AppRoutes.notificationPermission);
  }

  // ───── Build ─────
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.dark),
          onPressed: () => Get.back(),
        ),
        actions: [
          if (!theme.isOwner)
            TextButton(
              onPressed: _onSkip,
              child: Text('Skip',
                  style: GoogleFonts.poppins(
                      color: theme.primary, fontWeight: FontWeight.w500)),
            ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 8),
              Text(
                theme.isOwner ? 'Government ID' : 'ID verification',
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                    color: AppColors.dark),
              ),
              const SizedBox(height: 8),
              Text(
                "Please upload a valid government-issued photo ID (such as a Passport, Driver's License, or National ID) to verify your identity.",
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(
                    color: AppColors.grey, fontSize: 15, height: 1.4),
              ),
              const SizedBox(height: 24),

              // ID number field
              TextField(
                controller: _idNumber,
                decoration: _boxDecoration('Government-issued ID number'),
              ),
              const SizedBox(height: 16),

              // Front + Back slots
              ..._slots.map((slot) => Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: Obx(() {
                  switch (slot.status.value) {
                    case _UploadStatus.empty:
                      return _uploadBox(slot);
                    case _UploadStatus.uploading:
                      return _fileCard(slot, uploading: true);
                    case _UploadStatus.done:
                      return _fileCard(slot, uploading: false);
                  }
                }),
              )),

              if (_error.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: Text(_error,
                      style: const TextStyle(
                          color: AppColors.error, fontSize: 13)),
                ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
          child: SizedBox(
            height: 52,
            child: ElevatedButton(
              onPressed: _onContinue,
              style: ElevatedButton.styleFrom(
                backgroundColor: theme.primary,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16)),
              ),
              child: Text('Continue',
                  style: GoogleFonts.poppins(
                      fontSize: 16, fontWeight: FontWeight.w500)),
            ),
          ),
        ),
      ),
    );
  }

  // ───── Widgets ─────

  Widget _uploadBox(_FileSlot slot) {
    return GestureDetector(
      onTap: () => _showPickerSheet(slot),
      child: DottedBorder(
        options: RoundedRectDottedBorderOptions(
          color: const Color(0xFFE6E6E6),
          strokeWidth: 1.2,
          dashPattern: const [8, 8],
          radius: const Radius.circular(14),
        ),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 20),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
          ),
          child: Column(
            children: [
              SvgPicture.asset(ImagesLink.uploadIcon),
              const SizedBox(height: 8),
              Text(slot.title,
                  style: GoogleFonts.poppins(fontSize: 16, color: const Color(0xFF2E2E2E))),
              const SizedBox(height: 4),
              Text('PDF, JPG, JPEG, PNG of less than 5MB',
                  style: GoogleFonts.poppins(fontSize: 12, color: AppColors.textColor)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _fileCard(_FileSlot slot, {required bool uploading}) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFFAFAFA),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFEEEEEE)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _fileBadge(_fileExt(slot)),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(_fileName(slot),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.poppins(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: AppColors.black)),
                const SizedBox(height: 6),
                if (uploading) ...[
                  Text('Uploading',
                      style: GoogleFonts.poppins(
                          fontSize: 12, color: AppColors.grey)),
                  const SizedBox(height: 6),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: LinearProgressIndicator(
                      minHeight: 4,
                      backgroundColor: const Color(0xFFEDEDED),
                      valueColor:
                      AlwaysStoppedAnimation<Color>(theme.primary),
                    ),
                  ),
                ] else
                  Row(
                    children: [
                      SvgPicture.asset(ImagesLink.checkmarkBadge, height: 18),
                      const SizedBox(width: 4),
                      Text('Completed',
                          style: GoogleFonts.poppins(
                              fontSize: 12, color: AppColors.grey)),
                    ],
                  ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          GestureDetector(
            onTap: () => _remove(slot),
            child: uploading
                ? const CircleAvatar(
              radius: 10,
              backgroundColor: Color(0xFFF67A61),
              child:
              Icon(Icons.close, color: Colors.white, size: 14),
            )
                : SvgPicture.asset(ImagesLink.deleteIcon),
          ),
        ],
      ),
    );
  }

  // Format অনুযায়ী SVG icon — DocumentScreen এর মতোই
  Widget _fileBadge(String ext) {
    final normalized = ext.toLowerCase();

    if (normalized == 'pdf') {
      return SvgPicture.asset(
        theme.isOwner ? ImagesLink.pdfIcon : ImagesLink.userJpgIcon,
        width: 42, height: 42,
      );
    }
    if (normalized == 'jpg' || normalized == 'jpeg') {
      return SvgPicture.asset(
        theme.isOwner ? ImagesLink.jpgIcon : ImagesLink.userJpgIcon,
        width: 42, height: 42,
      );
    }
    // fallback বক্স
    return Container(
      width: 42,
      height: 42,
      decoration: BoxDecoration(
        color: theme.primary.withOpacity(0.15),
        borderRadius: BorderRadius.circular(8),
      ),
      alignment: Alignment.center,
      child: Text(ext.isEmpty ? 'FILE' : ext,
          style: GoogleFonts.poppins(
              fontSize: 10,
              fontWeight: FontWeight.w700,
              color: theme.primary)),
    );
  }

  InputDecoration _boxDecoration(String label) {
    return InputDecoration(
      labelText: label,
      floatingLabelBehavior: FloatingLabelBehavior.auto,
      labelStyle: const TextStyle(color: AppColors.grey),
      floatingLabelStyle: const TextStyle(color: AppColors.grey),
      contentPadding:
      const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFFDDDDDD))),
      enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFFDDDDDD))),
      focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFFDDDDDD))),
    );
  }
}