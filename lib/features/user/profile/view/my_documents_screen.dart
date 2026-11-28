import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:yatos/config/app_colors.dart';
import 'package:yatos/config/images_url.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:yatos/features/owner/profile/model/document_file_item.dart';
import 'package:yatos/features/owner/profile/view/document_viewer_screen.dart';
import 'package:yatos/features/user/profile/controller/my_documents_controller.dart';
import 'package:yatos/services/app_theme_service.dart';

class MyDocumentsScreen extends StatelessWidget {
  const MyDocumentsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Get.find<AppThemeService>();
    final c = Get.put(MyDocumentsController());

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
        title: Text('My Document',
            style: GoogleFonts.poppins(
                fontSize: 16, fontWeight: FontWeight.w500, color: AppColors.dark)),
      ),
      body: SafeArea(
        child: Obx(() => c.hasDocument
            ? _documentListView(c)
            : _uploadFlowView(theme, c)),
      ),
      bottomNavigationBar: Obx(() {
        if (c.hasDocument) return const SizedBox.shrink();
        return SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
            child: SizedBox(
              height: 52,
              child: ElevatedButton(
                onPressed: c.onSave,
                style: ElevatedButton.styleFrom(
                  backgroundColor: theme.primary,
                  foregroundColor: Colors.white,
                  shape:
                  RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                ),
                child: Text('Save',
                    style:
                    GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w500)),
              ),
            ),
          ),
        );
      }),
    );
  }

  // ══════════════ State 1: Document নেই → Upload flow ══════════════
  Widget _uploadFlowView(AppThemeService theme, MyDocumentsController c) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SizedBox(height: 8),
          Text('ID verification',
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(
                  fontSize: 18, fontWeight: FontWeight.w500, color: AppColors.dark)),
          const SizedBox(height: 8),
          Text(
            "Please upload a valid government-issued photo ID (such as a Passport, Driver's License, or National ID) to verify your identity.",
            textAlign: TextAlign.center,
            style: GoogleFonts.poppins(color: AppColors.grey, fontSize: 15, height: 1.4),
          ),
          const SizedBox(height: 24),
          TextField(
            controller: c.idNumberCtrl,
            decoration: _boxDecoration('Government-issued ID number'),
          ),
          const SizedBox(height: 16),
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
          Obx(() => c.error.value.isEmpty
              ? const SizedBox.shrink()
              : Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Text(c.error.value,
                style: const TextStyle(color: AppColors.error, fontSize: 13)),
          )),
        ],
      ),
    );
  }

  void _showPickerSheet(DocSlot slot, MyDocumentsController c) {
    Get.bottomSheet(
      Container(
        padding: const EdgeInsets.symmetric(vertical: 20),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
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

  Widget _uploadBox(DocSlot slot, MyDocumentsController c) {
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

  Widget _fileCard(AppThemeService theme, DocSlot slot,
      {required bool uploading, required MyDocumentsController c}) {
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
    if (normalized == 'pdf') {
      return SvgPicture.asset(ImagesLink.userJpgIcon, width: 42, height: 42);
    }
    if (normalized == 'jpg' || normalized == 'jpeg') {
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

  InputDecoration _boxDecoration(String label) {
    return InputDecoration(
      labelText: label,
      floatingLabelBehavior: FloatingLabelBehavior.auto,
      labelStyle: const TextStyle(color: AppColors.grey),
      floatingLabelStyle: const TextStyle(color: AppColors.grey),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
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

  // ══════════════ State 2: Document আছে → List view ══════════════
  Widget _documentListView(MyDocumentsController c) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 14, 20, 20),
      child: ListView.separated(
        itemCount: c.documents.length,
        separatorBuilder: (_, __) => const SizedBox(height: 18),
        itemBuilder: (_, i) {
          final file = c.documents[i];
          return _fileTile(
            file: file,
            onTap: () => Get.to(() => DocumentViewerScreen(file: file)),
          );
        },
      ),
    );
  }

  Widget _fileTile({required DocumentFileItem file, required VoidCallback onTap}) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        decoration: BoxDecoration(
          color: const Color(0xFFF0F0F0),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Row(
          children: [
            _fileIcon(file.fileName),
            const SizedBox(width: 10),
            Expanded(
              child: Text(file.fileName,
                  style: GoogleFonts.poppins(
                      fontSize: 14, fontWeight: FontWeight.w500, color: AppColors.black)),
            ),
            // screenshot এ থাকা eye icon — tap korle o viewer e jabe
            GestureDetector(
              onTap: onTap,
              child: const Icon(Icons.remove_red_eye_outlined,
                  color: AppColors.grey, size: 20),
            ),
          ],
        ),
      ),
    );
  }

  Widget _fileIcon(String fileName) {
    final ext = fileName.split('.').last.toLowerCase();
    if (ext == 'pdf') return SvgPicture.asset(ImagesLink.pdfIcon, width: 42, height: 42);
    if (ext == 'jpg' || ext == 'jpeg') {
      return SvgPicture.asset(ImagesLink.jpgIcon, width: 42, height: 42);
    }
    return Container(
      width: 46,
      height: 46,
      decoration: BoxDecoration(color: const Color(0xFFD4A431), borderRadius: BorderRadius.circular(6)),
      alignment: Alignment.center,
      child: Text(ext.toUpperCase(),
          style: GoogleFonts.poppins(fontSize: 8, fontWeight: FontWeight.w600, color: Colors.white)),
    );
  }
}