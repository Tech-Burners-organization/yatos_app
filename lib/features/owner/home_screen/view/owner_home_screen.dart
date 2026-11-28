import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:yatos/config/app_colors.dart';
import 'package:yatos/config/images_url.dart';
import 'package:yatos/features/owner/home_screen/controller/owner_home_controller.dart';
import 'package:yatos/features/owner/home_screen/view/listing_card.dart';
import 'package:yatos/services/app_theme_service.dart';

class OwnerHomeScreen extends StatelessWidget {
  const OwnerHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Get.find<AppThemeService>();
    final c = Get.put(OwnerHomeController());

    return Scaffold(
      backgroundColor: Colors.white,

      floatingActionButton: Obx(() => c.listings.isEmpty
          ? const SizedBox.shrink()
          : GestureDetector(
        onTap: c.onAddListing,
        child: Container(
          width: 60,
          height: 60,
          decoration: BoxDecoration(
            color: theme.primary,
            shape: BoxShape.circle,
            border: Border.all(
              color: const Color(0xFFF5E9CE),
              width: 6,
            ),
          ),
          child: const Icon(Icons.add, color: Colors.white, size: 24),
        ),
      )),

      body: Container(
        color: const Color(0xFFFBF6EA),
        child: SafeArea(
          bottom: false,
          child: Container(
            color: Colors.white,
            child: Column(
              children: [
                // ───── উপরের অংশ: logo + Welcome নাম + ঘণ্টা ─────
                Container(
                  decoration: const BoxDecoration(
                    color: Color(0xFFFBF6EA),
                    border: Border(
                      bottom: BorderSide(color: Color(0xFFF9F9F9), width: 1),
                    ),
                  ),
                  padding: const EdgeInsets.fromLTRB(20, 10, 16, 10),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 28,
                        backgroundColor: AppColors.lightGrey,
                        backgroundImage: const AssetImage(ImagesLink.logo),
                      ),
                      const SizedBox(width: 12),
                      Obx(() => Text(
                        'Welcome ${c.userName.value}',
                        style: GoogleFonts.poppins(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: AppColors.black),
                      )),
                      const Spacer(),
                      IconButton(
                        icon: SvgPicture.asset(ImagesLink.notificationIcon),
                        onPressed: c.onNotification,
                      ),
                    ],
                  ),
                ),

                // ───── মাঝের অংশ: খালি হলে empty state, নাহলে তালিকা ─────
                Expanded(
                  child: Obx(() => c.listings.isEmpty
                      ? _emptyState(theme)
                      : ListView.builder(
                    padding:
                    const EdgeInsets.fromLTRB(20, 16, 20, 90),
                    itemCount: c.listings.length,
                    itemBuilder: (_, i) => ListingSummaryCard(
                      listing: c.listings[i],
                      onComplete: () =>
                          c.onCompleteListing(c.listings[i]),
                      onEdit: () => c.onEditListing(c.listings[i]),
                      onDelete: () => c.onDeleteListing(c.listings[i]),
                    ),
                  )),
                ),

                // ───── নিচের বাটন — শুধু তালিকা খালি থাকলে ─────
                Obx(() => c.listings.isEmpty
                    ? Padding(
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
                  child: SizedBox(
                    height: 52,
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: c.onAddListing,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: theme.primary,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment:
                        MainAxisAlignment.spaceBetween,
                        children: [
                          Text('Add Your First Listing.',
                              style: GoogleFonts.poppins(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w500)),
                          const Icon(Icons.arrow_forward, size: 22),
                        ],
                      ),
                    ),
                  ),
                )
                    : const SizedBox.shrink()),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _emptyState(AppThemeService theme) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              ImagesLink.sailing,
              width: 120,
              errorBuilder: (_, __, ___) =>
                  Icon(Icons.sailing, size: 90, color: theme.primary),
            ),
            const SizedBox(height: 16),
            Text(
              'Start earning by listing your boat or aircraft on YATOS.',
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(
                  fontSize: 16, height: 1.5, color: AppColors.black),
            ),
          ],
        ),
      ),
    );
  }
}