import 'dart:io';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:yatos/features/user/home_screen/model/listing_model.dart';
import 'package:yatos/features/user/home_screen/view/booking_information_screen.dart';

enum DocUploadStatus { empty, uploading, done }

class UploadDocSlot {
  final String title;
  final file = Rxn<File>();
  final status = DocUploadStatus.empty.obs;
  UploadDocSlot(this.title);
}

class UploadDocumentController extends GetxController {
  final ListingModel listing;
  UploadDocumentController(this.listing);

  final _picker = ImagePicker();

  late final List<UploadDocSlot> slots = [
    UploadDocSlot('Upload Font Side'),
    UploadDocSlot('Upload Back Side'),
  ];

  bool get allDone => slots.every((s) => s.status.value == DocUploadStatus.done);

  Future<void> pickImage(UploadDocSlot slot, ImageSource source) async {
    try {
      final picked = await _picker.pickImage(source: source);
      if (picked == null) return;
      slot.file.value = File(picked.path);
      slot.status.value = DocUploadStatus.uploading;
      await Future.delayed(const Duration(milliseconds: 1200));
      slot.status.value = DocUploadStatus.done;
    } catch (_) {
      Get.snackbar('Error', 'Could not open. Please try again.');
    }
  }

  void removeSlotFile(UploadDocSlot slot) {
    slot.file.value = null;
    slot.status.value = DocUploadStatus.empty;
  }

  String fileName(UploadDocSlot slot) {
    final p = slot.file.value?.path ?? '';
    if (p.isEmpty) return '';
    return p.split(RegExp(r'[/\\]')).last;
  }

  String fileExt(UploadDocSlot slot) {
    final n = fileName(slot);
    final i = n.lastIndexOf('.');
    return i == -1 ? '' : n.substring(i + 1).toUpperCase();
  }

  void onContinueAnyway() {
    Get.back();
    Get.to(() => BookingInformationScreen(listing: listing));
  }

  void onContinue() {
    if (!allDone) {
      Get.snackbar('Incomplete', 'Please upload both sides of your document.');
      return;
    }
    Get.to(() => BookingInformationScreen(listing: listing));
  }
}