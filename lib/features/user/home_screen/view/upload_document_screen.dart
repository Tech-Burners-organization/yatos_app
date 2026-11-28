import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:yatos/config/app_colors.dart';
import 'package:yatos/config/images_url.dart';
import 'package:yatos/features/user/home_screen/controller/upload_document_controller.dart';
import 'package:yatos/features/user/home_screen/model/listing_model.dart';
import 'package:yatos/services/app_theme_service.dart';

class UploadDocumentScreen extends StatelessWidget {
  final ListingModel listing;
  const UploadDocumentScreen({super.key, required this.listing});

  @override
  Widget build(BuildContext context) {
    final theme = Get.find<AppThemeService>();
    final c = Get.put(UploadDocumentController(listing));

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
        title: Text('Upload Document',
            style: GoogleFonts.poppins(
                fontSize: 16, fontWeight: FontWeight.w500, color: AppColors.dark)),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'If you wish to captain the boat on your own, kindly upload your valid driving license.',
                style: GoogleFonts.poppins(fontSize: 16, color: AppColors.grey, height: 1.4),
              ),
              const SizedBox(height: 16),
              Text('Upload Driving License',
                  style: GoogleFonts.poppins(
                      fontSize: 16, fontWeight: FontWeight.w500, color: AppColors.black)),
              const SizedBox(height: 12),

              ...c.slots.map((slot) => Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: Obx(() {
                  switch (slot.status.value) {
                    case DocUploadStatus.empty:
                      return _uploadBox(slot, c);
                    case DocUploadStatus.uploading:
                      return _fileCard(theme, slot, uploading: true, c: c);
                    case DocUploadStatus.done:
                      return _fileCard(theme, slot, uploading: false, c: c);
                  }
                }),
              )),

              const SizedBox(height: 24),
              // ── সব document upload হয়ে গেলে "Do it later" hide হয়ে যাবে ──
              Obx(() {
                if (c.allDone) return const SizedBox.shrink();
                return Center(
                  child: GestureDetector(
                    onTap: () => _showSkipConfirmSheet(c),
                    child: Text('Do it later',
                        style: GoogleFonts.poppins(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: AppColors.userPrimary,
                            decoration: TextDecoration.underline,
                            decorationColor: AppColors.userPrimary
                        )),
                  ),
                );
              }),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Obx(() {
        if (!c.allDone) return const SizedBox.shrink();
        return SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
            child: SizedBox(
              height: 52,
              width: double.infinity,
              child: ElevatedButton(
                onPressed: c.onContinue,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.userPrimary,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                ),
                child: Text('Continue',
                    style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w500)),
              ),
            ),
          ),
        );
      }),
    );
  }

  // ── "Do it later" confirmation — এখন bottom sheet ──
  void _showSkipConfirmSheet(UploadDocumentController c) {
    Get.bottomSheet(
      Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        child: SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Text('Confirmation',
                      textAlign: TextAlign.center,
                      style: GoogleFonts.poppins(
                          fontSize: 16, fontWeight: FontWeight.w600, color: AppColors.black)),
                ),
                const SizedBox(height: 16),
                const Divider(color: Color(0xFFEEEEEE), height: 1),
                const SizedBox(height: 28),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  child: Text(
                    "Are you sure you want to continue without uploading your license? You'll need to upload before confirmation.",
                    textAlign: TextAlign.center,
                    style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w500, color: AppColors.black, height: 1.4),
                  ),
                ),
                const SizedBox(height: 28),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  child: Row(
                    children: [
                      Expanded(
                        child: SizedBox(
                          height: 52,
                          child: OutlinedButton(
                            onPressed: () => Get.back(),
                            style: OutlinedButton.styleFrom(
                              backgroundColor: const Color(0xFFF0F0F0),
                              side: BorderSide.none,
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(16)),
                            ),
                            child: Text('Cancel',
                                style: GoogleFonts.poppins(
                                    fontSize: 16, fontWeight: FontWeight.w500, color: AppColors.black)),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: SizedBox(
                          height: 52,
                          child: ElevatedButton(
                            onPressed: c.onContinueAnyway,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.userPrimary,
                              foregroundColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(16)),
                            ),
                            child: Text('Yes, Do it later',
                                style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w500)),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
    );
  }

  void _showPickerSheet(UploadDocSlot slot, UploadDocumentController c) {
    Get.bottomSheet(
      Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 20),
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
                              fontSize: 16, fontWeight: FontWeight.w600, color: AppColors.dark)),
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
                    c.pickImage(slot, ImageSource.camera);
                  },
                ),
                const SizedBox(height: 12),
                _actionRow(
                  image: ImagesLink.galleryImg,
                  label: 'Choose by Gallery',
                  onTap: () {
                    Get.back();
                    c.pickImage(slot, ImageSource.gallery);
                  },
                ),
                const SizedBox(height: 12),
              ],
            ),
          ),
        ),
      ),
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
    );
  }

  Widget _actionRow({required String image, required String label, required VoidCallback onTap}) {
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
                      fontSize: 16, fontWeight: FontWeight.w500, color: AppColors.black)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _uploadBox(UploadDocSlot slot, UploadDocumentController c) {
    return GestureDetector(
      onTap: () => _showPickerSheet(slot, c),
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
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(14)),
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

  Widget _fileCard(AppThemeService theme, UploadDocSlot slot,
      {required bool uploading, required UploadDocumentController c}) {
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
          _fileBadge(theme, c.fileExt(slot)),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(c.fileName(slot),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.poppins(
                        fontSize: 14, fontWeight: FontWeight.w500, color: AppColors.black)),
                const SizedBox(height: 6),
                if (uploading) ...[
                  Text('Uploading',
                      style: GoogleFonts.poppins(fontSize: 12, color: AppColors.grey)),
                  const SizedBox(height: 6),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: LinearProgressIndicator(
                      minHeight: 4,
                      backgroundColor: const Color(0xFFEDEDED),
                      valueColor: AlwaysStoppedAnimation<Color>(theme.primary),
                    ),
                  ),
                ] else
                  Row(
                    children: [
                      SvgPicture.asset(ImagesLink.checkmarkBadge, height: 18),
                      const SizedBox(width: 4),
                      Text('Completed',
                          style: GoogleFonts.poppins(fontSize: 12, color: AppColors.grey)),
                    ],
                  ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          GestureDetector(
            onTap: () => c.removeSlotFile(slot),
            child: uploading
                ? const CircleAvatar(
              radius: 10,
              backgroundColor: Color(0xFFF67A61),
              child: Icon(Icons.close, color: Colors.white, size: 14),
            )
                : SvgPicture.asset(ImagesLink.deleteIcon),
          ),
        ],
      ),
    );
  }

  Widget _fileBadge(AppThemeService theme, String ext) {
    final normalized = ext.toLowerCase();
    if (normalized == 'pdf' || normalized == 'jpg' || normalized == 'jpeg') {
      return SvgPicture.asset(ImagesLink.userJpgIcon, width: 42, height: 42);
    }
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
              fontSize: 10, fontWeight: FontWeight.w700, color: theme.primary)),
    );
  }
}