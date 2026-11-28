import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dart:io';
import 'package:google_fonts/google_fonts.dart';
import 'package:yatos/features/owner/profile/model/document_file_item.dart';

// Documents তালিকার কোনো ফাইলে ট্যাপ করলে এই screen এ full-size ছবি দেখাবে
// (কালো ব্যাকগ্রাউন্ড, Figma design অনুযায়ী)
class DocumentViewerScreen extends StatelessWidget {
  final DocumentFileItem file;

  const DocumentViewerScreen({super.key, required this.file});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Get.back(),
        ),
        title: Text(
          // .JPG বাদ দিয়ে শুধু নাম দেখাচ্ছি (Figma তে "License" দেখানো ছিল)
          file.fileName.replaceAll(RegExp(r'\.jpe?g', caseSensitive: false), ''),
          style: GoogleFonts.poppins(
              fontSize: 16, fontWeight: FontWeight.w500, color: Colors.white),
        ),
      ),
      body: SafeArea(
        child: Center(
          child: InteractiveViewer(
            minScale: 1,
            maxScale: 4,
            child: _buildImage(file.imageUrl),
          ),
        ),
      ),
    );
  }

  Widget _buildImage(String path) {
    final isNetwork = path.startsWith('http://') || path.startsWith('https://');

    if (isNetwork) {
      return Image.network(
        path,
        fit: BoxFit.contain,
        width: double.infinity,
        loadingBuilder: (context, child, progress) {
          if (progress == null) return child;
          return const Center(child: CircularProgressIndicator(color: Colors.white));
        },
        errorBuilder: (context, error, stackTrace) => const Center(
          child: Icon(Icons.broken_image, color: Colors.white38, size: 60),
        ),
      );
    }

    // local device file (image_picker theke asha path)
    return Image.file(
      File(path),
      fit: BoxFit.contain,
      width: double.infinity,
      errorBuilder: (context, error, stackTrace) => const Center(
        child: Icon(Icons.broken_image, color: Colors.white38, size: 60),
      ),
    );
  }
}