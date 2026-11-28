import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:yatos/config/app_colors.dart';
import 'package:yatos/config/images_url.dart';
import 'package:yatos/features/user/explore/controller/explore_controller.dart';
import 'package:yatos/services/app_theme_service.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Get.find<AppThemeService>();
    final c = Get.put(ExploreController());
    final textCtrl = TextEditingController();

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        automaticallyImplyLeading: false,
        titleSpacing: 20,
        title: _searchBar(theme, c, textCtrl),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 20),
            child: GestureDetector(
              onTap: () {},
              child: SvgPicture.asset(ImagesLink.filterIcon, height: 24),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: Obx(() {
          final q = c.query.value;
          final list = c.results;

          // খালি search — শুধু image দেখাবে
          if (q.isEmpty) {
            return _emptyState(showText: false);
          }

          // কিছু টাইপ করা হয়েছে কিন্তু result নেই
          if (list.isEmpty) {
            return _emptyState(showText: true);
          }

          // result আছে
          return ListView.builder(
            padding: const EdgeInsets.symmetric(vertical: 8),
            itemCount: list.length,
            itemBuilder: (_, i) {
              final item = list[i];
              return _resultTile(theme, item, () {
                // TODO: এই location দিয়ে boat listing screen এ যাবে
                Get.snackbar(
                    '${item.boldPart}${item.lightPart}', 'Selected (demo)');
              });
            },
          );
        }),
      ),
    );
  }

  // ───── Search bar ─────
  Widget _searchBar(
      AppThemeService theme,
      ExploreController c,
      TextEditingController textCtrl) {
    return Obx(() => Container(
      height: 48,
      decoration: BoxDecoration(
        color: const Color(0xFFF9F9F9),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          const SizedBox(width: 14),
          SvgPicture.asset(ImagesLink.searchActive),
          const SizedBox(width: 8),
          Expanded(
            child: TextField(
              controller: textCtrl,
              onChanged: c.onSearch,
              autofocus: true,
              style: GoogleFonts.poppins(
                  fontSize: 14, color: AppColors.black),
              decoration: InputDecoration(
                hintText: 'Search location',
                hintStyle: GoogleFonts.poppins(
                    fontSize: 14, color: AppColors.grey),
                border: InputBorder.none,
                isDense: true,
                contentPadding: EdgeInsets.zero,
              ),
            ),
          ),
          // X বোতাম — কিছু টাইপ করলে দেখাবে
          if (c.query.value.isNotEmpty)
            GestureDetector(
              onTap: () {
                textCtrl.clear();
                c.clear();
              },
              child: const Padding(
                padding: EdgeInsets.symmetric(horizontal: 10),
                child: Icon(Icons.close,
                    color: AppColors.grey, size: 18),
              ),
            ),
        ],
      ),
    ));
  }

  // ───── No results ─────
  Widget _emptyState({required bool showText}) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(
            ImagesLink.searchEmpty,
            width: 120,
            errorBuilder: (_, __, ___) => const Icon(
              Icons.search_off,
              size: 70,
              color: Color(0xFFBBBBBB),
            ),
          ),
          if (showText) ...[
            const SizedBox(height: 10),
            Text(
              'No results found.\nPlease try a different search.',
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(
                fontSize: 15,
                color: AppColors.black,
                height: 1.5,
              ),
            ),
          ],
        ],
      ),
    );
  }

  // ───── একটা result tile ─────
  Widget _resultTile(
      AppThemeService theme, dynamic item, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        child: Row(
          children: [
            // Location pin badge
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: Color(0xFFF0EEFE),
                borderRadius: BorderRadius.circular(6),
              ),
              child: Padding(
                padding: const EdgeInsets.all(10.0),
                child: SvgPicture.asset(ImagesLink.locationIcon, color: Color(0xFF6558F5),),
              )
            ),
            const SizedBox(width: 14),
            // Bold + light text
            Expanded(
              child: RichText(
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: item.boldPart,
                      style: GoogleFonts.poppins(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          color: AppColors.black),
                    ),
                    TextSpan(
                      text: item.lightPart,
                      style: GoogleFonts.poppins(
                          fontSize: 16,
                          fontWeight: FontWeight.w400,
                          color: AppColors.textColor),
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
}