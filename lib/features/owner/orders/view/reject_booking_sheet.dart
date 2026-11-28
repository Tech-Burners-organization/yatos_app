import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:yatos/config/app_colors.dart';
import 'package:yatos/services/app_theme_service.dart';

// Reject করার আগে Confirmation bottom sheet — কারণ বাছাই
// onSubmit(reason) — Submit চাপলে বাছাই করা কারণ ফেরত দেয়
class RejectBookingSheet extends StatefulWidget {
  final void Function(String reason) onSubmit;
  const RejectBookingSheet({super.key, required this.onSubmit});

  @override
  State<RejectBookingSheet> createState() => _RejectBookingSheetState();
}

class _RejectBookingSheetState extends State<RejectBookingSheet> {
  final theme = Get.find<AppThemeService>();

  final _reasons = const [
    'Slot not available',
    'Price mismatch',
    'Boat maintenance or issue',
    'Incomplete user information',
    'Other reason',
  ];

  String? _selected;
  final _otherText = TextEditingController();

  bool get _isOther => _selected == 'Other reason';

  @override
  void dispose() {
    _otherText.dispose();
    super.dispose();
  }

  void _submit() {
    if (_selected == null) {
      Get.snackbar('Select a reason', 'Please choose a reason first.');
      return;
    }
    // Other হলে লেখা কারণ, নাহলে বাছাই করা কারণ
    final reason = _isOther ? _otherText.text.trim() : _selected!;
    widget.onSubmit(reason);
  }

  @override
  Widget build(BuildContext context) {
    final keyboard = MediaQuery.of(context).viewInsets.bottom;
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: SingleChildScrollView(
        // কীবোর্ডের সমান ফাঁকা scroll এর নিচে — sheet নিচেই আটকে থাকবে
        padding: EdgeInsets.only(top: 16, bottom: 24 + keyboard),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // শিরোনাম + ✕ (দুপাশে padding)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Confirmation',
                      style: GoogleFonts.poppins(
                          fontSize: 18,
                          fontWeight: FontWeight.w500,
                          color: AppColors.black)),
                  GestureDetector(
                    onTap: () => Get.back(),
                    child: const Icon(Icons.close, color: AppColors.dark),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            // দুই ধার ছোঁয়া আড়াআড়ি লাইন (padding নেই)
            const Divider(height: 1, thickness: 1, color: Color(0xFFEEEEEE)),
            const SizedBox(height: 16),

            // বাকি সব দুপাশে padding সহ
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: SafeArea(
                top: false,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: Text(
                          'Are you sure you want to reject this booking?',
                          textAlign: TextAlign.center,
                          style: GoogleFonts.poppins(
                              fontSize: 18,
                              fontWeight: FontWeight.w500,
                              color: AppColors.black)),
                    ),
                    const SizedBox(height: 8),
                    Center(
                      child: Text(
                        'This action will cancel the request from the user. Please choose a reason below. The user will be notified.',
                        textAlign: TextAlign.center,
                        style: GoogleFonts.poppins(
                            fontSize: 16,
                            height: 1.4,
                            color: AppColors.grey),
                      ),
                    ),
                    const SizedBox(height: 20),

                    Text('Select option',
                        style: GoogleFonts.poppins(
                            fontSize: 18,
                            fontWeight: FontWeight.w500,
                            color: AppColors.black)),
                    const SizedBox(height: 8),

                    // কারণগুলো
                    ..._reasons.map((r) => _radioRow(r)),

                    // Other reason হলে text box
                    if (_isOther) ...[
                      const SizedBox(height: 8),
                      TextField(
                        controller: _otherText,
                        maxLines: 4,
                        decoration: InputDecoration(
                          hintText: 'Reason',
                          hintStyle: const TextStyle(color: AppColors.grey),
                          contentPadding: const EdgeInsets.all(12),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide:
                            const BorderSide(color: Color(0xFFE6E6E6)),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide:
                            const BorderSide(color: Color(0xFFE6E6E6)),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(color: theme.primary),
                          ),
                        ),
                      ),
                    ],
                    const SizedBox(height: 20),

                    SizedBox(
                      height: 52,
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: _submit,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: theme.primary,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                        child: Text('Submit',
                            style: GoogleFonts.poppins(
                                fontSize: 16, fontWeight: FontWeight.w500)),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _radioRow(String reason) {
    final selected = _selected == reason;
    return GestureDetector(
      onTap: () => setState(() => _selected = reason),
      behavior: HitTestBehavior.opaque,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Row(
          children: [
            // বাছাই করলে গোল্ড বৃত্তে সাদা টিক, নাহলে খালি ধূসর বৃত্ত
            Container(
              width: 22,
              height: 22,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: selected ? theme.primary : Colors.white,
                border: selected
                    ? null
                    : Border.all(color: const Color(0xFFCFCFCF), width: 1.5),
              ),
              child: selected
                  ? const Icon(Icons.check, color: Colors.white, size: 14)
                  : null,
            ),
            const SizedBox(width: 10),
            Text(reason,
                style: GoogleFonts.poppins(
                    fontSize: 14, color: AppColors.textColor2)),
          ],
        ),
      ),
    );
  }
}