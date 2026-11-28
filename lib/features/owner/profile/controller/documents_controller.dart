import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:yatos/features/owner/profile/model/document_file_item.dart';
import 'package:yatos/features/owner/profile/view/document_viewer_screen.dart';

class DocumentsController extends GetxController {
  // ───── Government-issued ID number ─────
  final idNumberCtrl = TextEditingController(text: '1234-1234-1234-1234');

  // ───── Government-issued ID এর ছবি (front/back) ─────
  final governmentIdFiles = const [
    DocumentFileItem(
      fileName: 'My National ID Front.JPG',
      imageUrl:
      'https://placehold.co/800x1000/EFEFEF/333333.png?text=National+ID+Front',
    ),
    DocumentFileItem(
      fileName: 'My National ID Back.JPG',
      imageUrl:
      'https://placehold.co/800x1000/EFEFEF/333333.png?text=National+ID+Back',
    ),
  ];

  // ───── Boat License এর ছবি ─────
  final boatLicenseFiles = const [
    DocumentFileItem(
      fileName: 'License.JPG',
      imageUrl:
      'https://placehold.co/800x1000/1a1a1a/ffffff.png?text=APPLICATION+FOR+PERMIT',
    ),
  ];

  @override
  void onClose() {
    idNumberCtrl.dispose();
    super.onClose();
  }

  // ───── ফাইলে ট্যাপ করলে full screen এ দেখাবে ─────
  void onFileTap(DocumentFileItem file) {
    Get.to(() => DocumentViewerScreen(file: file));
  }
}