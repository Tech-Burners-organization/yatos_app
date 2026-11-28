import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:yatos/config/app_colors.dart';
import 'package:yatos/config/images_url.dart';
import 'package:yatos/features/owner/profile/controller/documents_controller.dart';
import 'package:yatos/features/owner/profile/model/document_file_item.dart';

class AccountDocumentsScreen extends StatelessWidget {
  const AccountDocumentsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.put(DocumentsController());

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
        title: Text('Documents',
            style: GoogleFonts.poppins(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: AppColors.dark)),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 14, 20, 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ───── Government-issued ID ─────
              Text('Government-issued ID',
                  style: GoogleFonts.poppins(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: AppColors.black)),
              const SizedBox(height: 12),

              TextField(
                controller: c.idNumberCtrl,
                style: GoogleFonts.poppins(
                    fontSize: 15, color: AppColors.black),
                decoration: _boxDecoration('Government-issued ID number'),
              ),
              const SizedBox(height: 18),

              // Front/Back ফাইল tile গুলো
              ...c.governmentIdFiles.map(
                    (f) => Padding(
                  padding: const EdgeInsets.only(bottom: 18),
                  child: _fileTile(file: f, onTap: () => c.onFileTap(f)),
                ),
              ),
              const SizedBox(height: 10),

              // ───── Boat License ─────
              Text('Boat License',
                  style: GoogleFonts.poppins(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: AppColors.black)),
              const SizedBox(height: 12),

              ...c.boatLicenseFiles.map(
                    (f) => Padding(
                  padding: const EdgeInsets.only(bottom: 18),
                  child: _fileTile(file: f, onTap: () => c.onFileTap(f)),
                ),
              ),
            ],
          ),
        ),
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
      const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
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
    );
  }

  // ফাইলের extension দেখে ঠিক icon widget বেছে নেওয়া:
  // pdf → pdfIcon SVG, jpg/jpeg → jpgIcon SVG, png → আগের রঙিন বক্স (fallback)
  Widget _fileIcon(String fileName) {
    final ext = fileName.split('.').last.toLowerCase();

    if (ext == 'pdf') {
      return SvgPicture.asset(ImagesLink.pdfIcon, width: 42, height: 42);
    }
    if (ext == 'jpg' || ext == 'jpeg') {
      return SvgPicture.asset(ImagesLink.jpgIcon, width: 42, height: 42);
    }

    // png বা অন্য কোনো format — রঙিন বক্স fallback
    return Container(
      width: 46,
      height: 46,
      decoration: BoxDecoration(
        color: const Color(0xFFD4A431),
        borderRadius: BorderRadius.circular(6),
      ),
      alignment: Alignment.center,
      child: Text(ext.toUpperCase(),
          style: GoogleFonts.poppins(
              fontSize: 8, fontWeight: FontWeight.w600, color: Colors.white)),
    );
  }

  // JPG/PDF/PNG আইকন + ফাইলের নাম — ট্যাপ করলে full screen এ ছবি দেখাবে
  Widget _fileTile({
    required DocumentFileItem file,
    required VoidCallback onTap,
  }) {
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
          ],
        ),
      ),
    );
  }
}