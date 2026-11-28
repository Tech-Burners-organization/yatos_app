import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:yatos/config/app_colors.dart';
import 'package:yatos/config/images_url.dart';
import 'package:yatos/features/owner/profile/model/owner_profile_model.dart';
import 'package:yatos/features/user/profile/controller/user_profile_controller.dart';
import 'package:yatos/services/app_theme_service.dart';

class UserProfileScreen extends StatelessWidget {
  const UserProfileScreen({super.key});

  // user header bg — screenshot এর হালকা বেগুনি
  static const _headerBg = Color(0xFFF0EEFE);

  @override
  Widget build(BuildContext context) {
    final theme = Get.find<AppThemeService>();
    final c = Get.put(UserProfileController());

    return Scaffold(
      backgroundColor: Colors.white,
      body: Container(
        color: _headerBg,
        child: SafeArea(
          bottom: false,
          child: Container(
            color: Colors.white,
            child: Column(
              children: [
                // ───── Header (হালকা বেগুনি) ─────
                Container(
                  width: double.infinity,
                  color: _headerBg,
                  padding: const EdgeInsets.fromLTRB(20, 14, 20, 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Profile',
                          style: GoogleFonts.poppins(
                              fontSize: 18,
                              fontWeight: FontWeight.w500,
                              color: AppColors.black)),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          // ছবি + edit বোতাম
                          Stack(
                            children: [
                              Obx(() => CircleAvatar(
                                radius: 32,
                                backgroundColor: Colors.white,
                                backgroundImage: c.photo.value != null
                                    ? FileImage(c.photo.value!)
                                    : null,
                                child: c.photo.value == null
                                    ? SvgPicture.asset(
                                  ImagesLink.profile,
                                  height: 32,
                                )
                                    : null,
                              )),
                              Positioned(
                                bottom: 0,
                                left: 0,
                                child: GestureDetector(
                                  onTap: c.pickPhoto,
                                  child: Container(
                                    width: 20,
                                    height: 20,
                                    decoration: BoxDecoration(
                                      color: theme.primary,
                                      shape: BoxShape.circle,
                                      border: Border.all(
                                          color: Colors.white, width: 2),
                                    ),
                                    child: Obx(() => Icon(
                                      c.photo.value == null
                                          ? Icons.add
                                          : Icons.edit,
                                      color: Colors.white,
                                      size: 11,
                                    )),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(width: 14),
                          // নাম + ইমেইল
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Obx(() => Text(c.name.value,
                                    style: GoogleFonts.poppins(
                                        fontSize: 18,
                                        fontWeight: FontWeight.w500,
                                        color: AppColors.black))),
                                const SizedBox(height: 4),
                                Obx(() => Text(c.email.value,
                                    style: GoogleFonts.poppins(
                                        fontSize: 14,
                                        color: AppColors.black))),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                // ───── Menu তালিকা + Log Out ─────
                Expanded(
                  child: ListView.separated(
                    padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
                    itemCount: c.menu.length + 1, // +1 = Log Out
                    separatorBuilder: (_, i) {
                      if (i == c.menu.length - 1) {
                        return const SizedBox(height: 36);
                      }
                      return const Divider(
                          height: 1, color: Color(0xFFEEEEEE));
                    },
                    itemBuilder: (_, i) {
                      if (i < c.menu.length) {
                        return _menuTile(theme, c, c.menu[i]);
                      }
                      // Log Out বোতাম
                      return Center(
                        child: GestureDetector(
                          onTap: c.onLogout,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 20, vertical: 12),
                            decoration: BoxDecoration(
                              color: const Color(0xFFFDDFD9),
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                SvgPicture.asset(ImagesLink.logoutIcon),
                                const SizedBox(width: 8),
                                Text('Log Out',
                                    style: GoogleFonts.poppins(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w400,
                                        color: const Color(0xFFD16852))),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _menuTile(
      AppThemeService theme, UserProfileController c, ProfileMenuItem m) {
    return InkWell(
      onTap: () => c.onMenuTap(m.label),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 15),
        child: Row(
          children: [
            SvgPicture.asset(
              m.iconPath,
              width: 24,
              height: 24,
              placeholderBuilder: (_) =>
              const SizedBox(width: 24, height: 24),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(m.label,
                  style: GoogleFonts.poppins(
                      fontSize: 16, color: AppColors.black)),
            ),

            // "My Document" এ Unverified / Verified badge
            if (m.label == 'My Document')
              Obx(() => Container(
                margin: const EdgeInsets.only(right: 6),
                padding: const EdgeInsets.symmetric(
                    horizontal: 10, vertical: 3),
                decoration: BoxDecoration(
                  color: c.isDocumentVerified.value
                      ? const Color(0xFFE6F9F0)
                      : const Color(0xFFFFF3E6),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  c.isDocumentVerified.value ? 'Verified' : 'Unverified',
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: c.isDocumentVerified.value
                        ? const Color(0xFF27AE60)
                        : const Color(0xFFEA8A3B),
                  ),
                ),
              )),

            const Icon(Icons.chevron_right,
                color: AppColors.black, size: 22),
          ],
        ),
      ),
    );
  }
}