import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:yatos/config/app_colors.dart';

// একটা heading + তার নিচের paragraph — একই কাঠামো ৩ জায়গাতেই লাগবে
// (Privacy Policy, Terms & Conditions, Safety & Compliance) তাই একবার বানিয়ে
// সবগুলোতে reuse করছি
class StaticPolicySection {
  final String heading;
  final String body;
  const StaticPolicySection({required this.heading, required this.body});
}

class StaticPolicyScreen extends StatelessWidget {
  final String title;
  final List<StaticPolicySection> sections;

  const StaticPolicyScreen({
    super.key,
    required this.title,
    required this.sections,
  });

  @override
  Widget build(BuildContext context) {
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
        title: Text(title,
            style: GoogleFonts.poppins(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: AppColors.dark)),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (final s in sections) ...[
                Text(s.heading,
                    style: GoogleFonts.poppins(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: Color(0xFF2E2E2E))),
                const SizedBox(height: 12),
                Text(s.body,
                    style: GoogleFonts.poppins(
                        fontSize: 14,
                        color: AppColors.black,
                        height: 1.6)),
                const SizedBox(height: 16),
              ],
            ],
          ),
        ),
      ),
    );
  }
}