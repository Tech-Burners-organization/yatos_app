import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:yatos/config/app_colors.dart';
import 'package:yatos/config/images_url.dart';
import 'package:yatos/features/owner/listings/model/listing_model.dart';

// একটা কাগজের অবস্থা
enum DocStatus { empty, uploading, done }

// একটা কাগজের ঘর
class DocItem {
  final String title;       // "Boat License"
  final String uploadLabel; // "Upload document"
  final file = Rxn<File>();
  final status = DocStatus.empty.obs;
  DocItem(this.title, this.uploadLabel);
}

class DocumentController extends GetxController {
  final Listing listing;
  DocumentController(this.listing);

  final _picker = ImagePicker();

  late final List<DocItem> docs;

  @override
  void onInit() {
    super.onInit();
    docs = listing.isAircraft
        ? [
      DocItem('Aircraft License (Registration Certificate)',
          'Upload document'),
      DocItem('Airworthiness Certificate', 'Upload document'),
      DocItem('Recent Inspection Report', 'Upload report'),
      DocItem('Safety Compliance Document', 'Upload Document'),
      DocItem('Pilot License', 'Upload document'),
      DocItem('Aircraft Insurance Certificate', 'Upload document'),
    ]
        : [
      DocItem('Boat License', 'Upload document'),
      DocItem('Boat Registration Document', 'Upload document'),
      DocItem('Recent Inspection Report', 'Upload report'),
      DocItem('Safety Compliance Document', 'Upload Document'),
      DocItem('Boat Insurance Certificate', 'Upload document'),
    ];

    // আগে আপলোড করা থাকলে ফিরিয়ে আনি
    for (final d in docs) {
      final path = listing.documents[d.title];
      if (path != null && path.isNotEmpty) {
        d.file.value = File(path);
        d.status.value = DocStatus.done;
      }
    }
  }

  // ───── Camera/Gallery বাছাই sheet ─────
  void pickFor(DocItem item) {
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
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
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
                  _getImage(item, ImageSource.camera);
                },
              ),
              const SizedBox(height: 12),
              _actionRow(
                image: ImagesLink.galleryImg,
                label: 'Choose by Gallery',
                onTap: () {
                  Get.back();
                  _getImage(item, ImageSource.gallery);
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
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
          decoration: BoxDecoration(
            color: const Color(0xFFF1F6FC),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Row(
            children: [
              Image.asset(
                image,
                width: 42,
                height: 42,
                errorBuilder: (_, __, ___) => const Icon(
                  Icons.image_outlined,
                  color: AppColors.grey,
                  size: 42,
                ),
              ),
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

  Future<void> _getImage(DocItem item, ImageSource source) async {
    try {
      final picked = await _picker.pickImage(source: source);
      if (picked == null) return;
      item.file.value = File(picked.path);
      item.status.value = DocStatus.uploading;
      // backend নেই — তাই অল্প সময় "Uploading" দেখিয়ে Completed
      await Future.delayed(const Duration(milliseconds: 1200));
      item.status.value = DocStatus.done;
    } catch (_) {
      Get.snackbar('Error', 'Could not open. Please try again.');
    }
  }

  void remove(DocItem item) {
    item.file.value = null;
    item.status.value = DocStatus.empty;
  }

  // ফাইলের নাম (path এর শেষ অংশ)
  String fileName(DocItem item) {
    final p = item.file.value?.path ?? '';
    if (p.isEmpty) return '';
    return p.split(RegExp(r'[/\\]')).last;
  }

  // ফাইলের ধরন (JPG/PDF...)
  String fileExt(DocItem item) {
    final n = fileName(item);
    final i = n.lastIndexOf('.');
    return i == -1 ? '' : n.substring(i + 1).toUpperCase();
  }

  bool get allDone => docs.every((d) => d.status.value == DocStatus.done);

  void onSave() {
    if (!allDone) {
      Get.snackbar('Incomplete', 'Please upload all documents.');
      return;
    }
    // listing এ সেভ + hub এ টিক
    final map = <String, String>{};
    for (final d in docs) {
      map[d.title] = d.file.value?.path ?? '';
    }
    listing.documents = map;
    listing.documentDone.value = true;
    Get.back();
  }
}