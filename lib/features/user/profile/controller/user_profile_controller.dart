import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:yatos/config/app_colors.dart';
import 'package:yatos/config/images_url.dart';
import 'package:yatos/features/owner/profile/model/owner_profile_model.dart';
import 'package:yatos/features/owner/profile/view/change_password_screen.dart';
import 'package:yatos/features/owner/profile/view/privacy_policy_screen.dart';
import 'package:yatos/features/owner/profile/view/terms_screen.dart';
import 'package:yatos/features/user/profile/view/my_documents_screen.dart';
import 'package:yatos/features/user/profile/view/saved_screen.dart';
import 'package:yatos/features/user/profile/view/user_account_details_screen.dart';


class UserProfileController extends GetxController {
  final _picker = ImagePicker();

  final name = 'Jackson graham'.obs;
  final email = 'jackson.graham@example.com'.obs;

  final photo = Rxn<File>();

  final menu = const [
    ProfileMenuItem(ImagesLink.userProfileActive, 'Account details'),
    ProfileMenuItem(ImagesLink.saveIcon, 'Saved'),
    ProfileMenuItem(ImagesLink.documentIcon, 'My Document'),
    ProfileMenuItem(ImagesLink.menuPasswordIcon, 'Change Password'),
    ProfileMenuItem(ImagesLink.userPrivacyIcon, 'Privacy Policy'),
    ProfileMenuItem(ImagesLink.userTermsIcon, 'Terms & Conditions'),
    ProfileMenuItem(ImagesLink.deleteUser, 'Delete Account'),
  ];

  // "My Document" Unverified / Verified status
  final isDocumentVerified = false.obs;

  void onMenuTap(String label) {
    if (label == 'Account details') {
      Get.to(() => const UserAccountDetailsScreen());
      return;
    }
    if (label == 'Saved') {
      Get.to(() => const SavedScreen());
      return;
    }
    if (label == 'My Document') {
      Get.to(() => const MyDocumentsScreen());
      return;
    }
    if (label == 'Change Password') {
      Get.to(() => const ChangePasswordScreen());
      return;
    }
    if (label == 'Privacy Policy') {
      Get.to(() => const PrivacyPolicyScreen());
      return;
    }
    if (label == 'Terms & Conditions') {
      Get.to(() => const TermsScreen());
      return;
    }
    if (label == 'Delete Account') {
      onDeleteAccount();
      return;
    }
  }

  // ───── ছবি বাছাই sheet ─────
  void pickPhoto() {
    Get.bottomSheet(
      Container(
        padding: const EdgeInsets.symmetric(vertical: 20),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Choose an Action',
                      style: GoogleFonts.poppins(
                          fontSize: 18,
                          fontWeight: FontWeight.w500,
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
                _getImage(ImageSource.camera);
              },
            ),
            const SizedBox(height: 12),
            _actionRow(
              image: ImagesLink.galleryImg,
              label: 'Choose by Gallery',
              onTap: () {
                Get.back();
                _getImage(ImageSource.gallery);
              },
            ),
            const SizedBox(height: 12),
          ],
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
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
          decoration: BoxDecoration(
            color: const Color(0xFFF1F6FC),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: [
              Image.asset(image,
                  width: 42,
                  height: 42,
                  errorBuilder: (_, __, ___) => const Icon(
                      Icons.image_outlined,
                      color: AppColors.grey,
                      size: 42)),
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

  Future<void> _getImage(ImageSource source) async {
    try {
      final picked = await _picker.pickImage(source: source);
      if (picked == null) return;
      photo.value = File(picked.path);
    } catch (_) {
      Get.snackbar('Error', 'Could not open. Please try again.');
    }
  }

  @override
  void onClose() {
    super.onClose();
  }

  // ───── Delete Account dialog ─────
  void onDeleteAccount() {
    Get.dialog(
      Dialog(
        backgroundColor: Colors.white,
        insetPadding: const EdgeInsets.symmetric(horizontal: 20),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Padding(
          padding: EdgeInsets.fromLTRB(
            20,
            30,
            20,
            24 + MediaQuery.of(Get.context!).viewInsets.bottom,
          ),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 52,
                    height: 52,
                    decoration: const BoxDecoration(
                      color: Color(0xFFFDE8E4),
                      shape: BoxShape.circle,
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: SvgPicture.asset(ImagesLink.deleteIcon),
                    ),
                  ),
                ),
                const SizedBox(height: 18),
                SizedBox(
                  width: double.infinity,
                  child: Text('Deleting your account is permanent.',
                      textAlign: TextAlign.center,
                      style: GoogleFonts.poppins(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          color: AppColors.black)),
                ),
                const SizedBox(height: 14),
                _bulletLine('Your profile, booking history, and saved boats will be removed.'),
                const SizedBox(height: 10),
                _bulletLine("You won't be able to log in again with this account."),
                const SizedBox(height: 10),
                _bulletLine('This action cannot be undone.'),
                const SizedBox(height: 18),
                SizedBox(
                  width: double.infinity,
                  child: Text('Are you sure you want to continue?',
                      textAlign: TextAlign.center,
                      style: GoogleFonts.poppins(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          color: AppColors.black)),
                ),
                const SizedBox(height: 18),
                Row(
                  children: [
                    Expanded(
                      child: SizedBox(
                        height: 46,
                        child: OutlinedButton(
                          onPressed: () {
                            Get.back();
                          },
                          style: OutlinedButton.styleFrom(
                            backgroundColor: const Color(0xFFF3F3F3),
                            side: BorderSide.none,
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16)),
                          ),
                          child: Text('Cancel',
                              style: GoogleFonts.poppins(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w500,
                                  color: AppColors.black)),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: SizedBox(
                        height: 46,
                        child: ElevatedButton(
                          onPressed: () {
                            Get.back();
                            Get.snackbar('Account deleted',
                                'Your account has been deleted (demo).');
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFFF67A61),
                            foregroundColor: Colors.white,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16)),
                          ),
                          child: Text('Yes, Delete',
                              style: GoogleFonts.poppins(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w500)),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _bulletLine(String text) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('•  ',
            style: GoogleFonts.poppins(
                fontSize: 14, color: const Color(0xFF2E2E2E))),
        Expanded(
          child: Text(text,
              style: GoogleFonts.poppins(
                  fontSize: 14,
                  color: const Color(0xFF2E2E2E),
                  height: 1.4)),
        ),
      ],
    );
  }

  // ───── Log Out dialog ─────
  void onLogout() {
    Get.dialog(
      Dialog(
        backgroundColor: Colors.white,
        insetPadding: const EdgeInsets.symmetric(horizontal: 20),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 30, 20, 30),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 52,
                height: 52,
                decoration: const BoxDecoration(
                  color: Color(0xFFFDE8E4),
                  shape: BoxShape.circle,
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: SvgPicture.asset(ImagesLink.logoutPopup),
                ),
              ),
              const SizedBox(height: 20),
              Text('Are you sure you want to log out?',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.poppins(
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                      color: AppColors.black)),
              const SizedBox(height: 30),
              Row(
                children: [
                  Expanded(
                    child: SizedBox(
                      height: 46,
                      child: OutlinedButton(
                        onPressed: () => Get.back(),
                        style: OutlinedButton.styleFrom(
                          backgroundColor: const Color(0xFFF3F3F3),
                          side: BorderSide.none,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16)),
                        ),
                        child: Text('Cancel',
                            style: GoogleFonts.poppins(
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                                color: AppColors.black)),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: SizedBox(
                      height: 46,
                      child: ElevatedButton(
                        onPressed: () {
                          Get.back();
                          Get.snackbar(
                              'Logged out', 'You have been logged out.');
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFF67A61),
                          foregroundColor: Colors.white,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16)),
                        ),
                        child: Text('Yes, Logout',
                            style: GoogleFonts.poppins(
                                fontSize: 14,
                                fontWeight: FontWeight.w500)),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}