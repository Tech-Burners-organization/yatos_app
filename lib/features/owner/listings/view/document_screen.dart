import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:yatos/config/app_colors.dart';
import 'package:yatos/config/images_url.dart';
import 'package:yatos/features/owner/listings/controller/document_controller.dart';
import 'package:yatos/services/app_theme_service.dart';

// Document section — ৫টা কাগজ আপলোড
class DocumentScreen extends StatelessWidget {
  const DocumentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Get.find<AppThemeService>();
    final c = Get.find<DocumentController>();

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
        title: Text('Document',
            style: GoogleFonts.poppins(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: AppColors.dark)),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Upload Required Documents',
                  style: GoogleFonts.poppins(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: AppColors.black)),
              const SizedBox(height: 16),

              // ৫টা কাগজ
              ...c.docs.map((d) => Padding(
                padding: const EdgeInsets.only(bottom: 18),
                child: _docBlock(theme, c, d),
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
              onPressed: c.onSave,
              style: ElevatedButton.styleFrom(
                backgroundColor: theme.primary,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              child: Text('Save',
                  style: GoogleFonts.poppins(
                      fontSize: 16, fontWeight: FontWeight.w500)),
            ),
          ),
        ),
      ),
    );
  }

  // একটা কাগজ: শিরোনাম + (খালি হলে upload box / নাহলে file card)
  Widget _docBlock(
      AppThemeService theme, DocumentController c, DocItem d) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(d.title,
            style: GoogleFonts.poppins(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: AppColors.black)),
        const SizedBox(height: 10),
        Obx(() {
          switch (d.status.value) {
            case DocStatus.empty:
              return _uploadBox(c, d);
            case DocStatus.uploading:
              return _fileCard(theme, c, d, uploading: true);
            case DocStatus.done:
              return _fileCard(theme, c, d, uploading: false);
          }
        }),
      ],
    );
  }

  // খালি — dashed upload বক্স
  Widget _uploadBox(DocumentController c, DocItem d) {
    return GestureDetector(
      onTap: () => c.pickFor(d),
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
            color: const Color(0xFFFAFAFA),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Column(
            children: [
              SvgPicture.asset(ImagesLink.uploadIcon),
              const SizedBox(height: 8),
              Text(d.uploadLabel,
                  style: GoogleFonts.poppins(
                      fontSize: 14, color: Color(0xFF2E2E2E))),
              const SizedBox(height: 4),
              Text('PDF, JPG, JPEG, PNG of less than 5MB',
                  style: GoogleFonts.poppins(
                      fontSize: 12, color: AppColors.grey)),
            ],
          ),
        ),
      ),
    );
  }

  // আপলোড হওয়া/হচ্ছে — file card
  Widget _fileCard(
      AppThemeService theme, DocumentController c, DocItem d,
      {required bool uploading}) {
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
          _fileBadge(c.fileExt(d)),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(c.fileName(d),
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
                      SvgPicture.asset(ImagesLink.checkmarkBadge, height: 18,),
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
          // uploading হলে লাল X, হয়ে গেলে লাল trash — দুটোই remove করে
          GestureDetector(
            onTap: () => c.remove(d),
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

  // ফাইলের ধরন ব্যাজ (JPG/PDF)
  Widget _fileBadge(String ext) {
    final normalized = ext.toLowerCase();

    if (normalized == 'pdf') {
      return SvgPicture.asset(ImagesLink.pdfIcon, width: 42, height: 42);
    }
    if (normalized == 'jpg' || normalized == 'jpeg') {
      return SvgPicture.asset(ImagesLink.jpgIcon, width: 42, height: 42);
    }

    // png বা অন্য format — রঙিন বক্স fallback
    return Container(
      width: 42,
      height: 42,
      decoration: BoxDecoration(
        color: const Color(0xFFFFF3E6),
        borderRadius: BorderRadius.circular(8),
      ),
      alignment: Alignment.center,
      child: Text(ext.isEmpty ? 'FILE' : ext.toUpperCase(),
          style: GoogleFonts.poppins(
              fontSize: 10,
              fontWeight: FontWeight.w700,
              color: const Color(0xFFEA8A3B))),
    );
  }
}