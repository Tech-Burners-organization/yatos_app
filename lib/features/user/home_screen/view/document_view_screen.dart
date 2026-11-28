import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

// Local File (uploaded document) full-screen এ দেখার জন্য
class DocumentViewScreen extends StatelessWidget {
  final File file;
  const DocumentViewScreen({super.key, required this.file});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close, color: Colors.white),
          onPressed: () => Get.back(),
        ),
      ),
      body: Center(
        child: InteractiveViewer(
          minScale: 0.8,
          maxScale: 4,
          child: Image.file(file, fit: BoxFit.contain),
        ),
      ),
    );
  }
}