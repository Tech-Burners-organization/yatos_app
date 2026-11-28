import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:yatos/features/owner/profile/model/document_file_item.dart';

enum DocUploadStatus { empty, uploading, done }

class DocSlot {
  final String title;
  final file = Rxn<File>();
  final status = DocUploadStatus.empty.obs;
  DocSlot(this.title);
}

class MyDocumentsController extends GetxController {
  final _picker = ImagePicker();
  final idNumberCtrl = TextEditingController();

  // ── আগে থেকে upload করা document (server theke ashbe) ──
  final documents = <DocumentFileItem>[].obs;

  // documents khali thakle upload UI, na thakle list UI
  bool get hasDocument => documents.isNotEmpty;

  // ── Upload flow er slot (Front / Back) ──
  late final List<DocSlot> slots = [
    DocSlot('Front of ID proof'),
    DocSlot('Back of ID proof'),
  ];

  final error = ''.obs;

  @override
  void onInit() {
    super.onInit();
    _loadExistingDocuments();
  }

  // TODO: real API theke user er existing document fetch kore
  // documents.assignAll(result) korte hobe. Ekhon demo hisebe khali.
  void _loadExistingDocuments() {
    // documents.assignAll([
    //   DocumentFileItem(fileName: 'My National ID Front.JPG', imageUrl: '...'),
    //   DocumentFileItem(fileName: 'My National ID Back.JPG', imageUrl: '...'),
    // ]);
  }

  @override
  void onClose() {
    idNumberCtrl.dispose();
    super.onClose();
  }

  Future<void> pickImage(DocSlot slot, ImageSource source) async {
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

  void removeSlotFile(DocSlot slot) {
    slot.file.value = null;
    slot.status.value = DocUploadStatus.empty;
  }

  String fileName(DocSlot slot) {
    final p = slot.file.value?.path ?? '';
    if (p.isEmpty) return '';
    return p.split(RegExp(r'[/\\]')).last;
  }

  String fileExt(DocSlot slot) {
    final n = fileName(slot);
    final i = n.lastIndexOf('.');
    return i == -1 ? '' : n.substring(i + 1).toUpperCase();
  }

  void onSave() {
    error.value = '';
    if (idNumberCtrl.text.trim().isEmpty) {
      error.value = 'Please enter your ID number.';
      return;
    }
    for (final slot in slots) {
      if (slot.status.value != DocUploadStatus.done) {
        error.value = 'Please upload ${slot.title}.';
        return;
      }
    }

    // TODO: real e ekhane backend e upload kore response theke
    // actual imageUrl (network) pete hobe. Ekhon demo hisebe local path
    // diye document list e add korlam, jate state switch kore
    // list-view dekhano jay.
    documents.assignAll([
      for (final slot in slots)
        DocumentFileItem(
          fileName: fileName(slot),
          imageUrl: slot.file.value?.path ?? '',
        ),
    ]);

    Get.snackbar('Success', 'Document saved.');
  }
}