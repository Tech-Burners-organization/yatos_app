import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:yatos/config/app_colors.dart';
import 'package:yatos/config/images_url.dart';
import 'package:yatos/features/user/home_screen/controller/home_controller.dart';
import 'package:yatos/features/user/home_screen/model/listing_model.dart';

class ListingCard extends StatelessWidget {
  final ListingModel listing;
  final VoidCallback? onTap;

  const ListingCard({super.key, required this.listing, this.onTap});

  @override
  Widget build(BuildContext context) {
    final c = Get.find<HomeController>();

    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        decoration: BoxDecoration(
          color: Color(0xFFF9F9F9),
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 10,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ───── ছবি ─────
            Stack(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(14)),
                  child: Image.asset(
                    listing.image,
                    width: double.infinity,
                    height: 180,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(
                      width: double.infinity,
                      height: 180,
                      color: const Color(0xFFE6E6E6),
                      child: const Icon(Icons.sailing,
                          size: 48, color: AppColors.grey),
                    ),
                  ),
                ),
                // Save/Favorite icon — এখন clickable
                Positioned(
                  top: 8,
                  right: 8,
                  child: GestureDetector(
                    onTap: () => c.toggleFavorite(listing.id),
                    child: Container(
                      width: 30,
                      height: 30,
                      decoration: BoxDecoration(
                        color: const Color(0xFF121212).withOpacity(0.4),
                        shape: BoxShape.circle,
                      ),
                      child: Center(
                        child: Obx(() {
                          final isFav = c.favoriteIds.contains(listing.id);
                          return SvgPicture.asset(
                            isFav
                                ? ImagesLink.favoriteIcon
                                : ImagesLink.favoriteOutline,
                            width: 20,
                            height: 20,
                            colorFilter: const ColorFilter.mode(
                              Colors.white,
                              BlendMode.srcIn,
                            ),
                          );
                        }),
                      ),
                    ),
                  ),
                ),
              ],
            ),

            // ───── তথ্য ─────
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(listing.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.poppins(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          color: AppColors.black)),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(Icons.star,
                          size: 16,
                          color: Color(0xFFFFBA19)),
                      const SizedBox(width: 4),
                      Text(listing.ratingLabel,
                          style: GoogleFonts.poppins(
                              fontSize: 12,
                              color: AppColors.black)),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      SvgPicture.asset(ImagesLink.locationIcon, height: 16,),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(listing.location,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: GoogleFonts.poppins(
                                fontSize: 12,
                                color: Color(0xFF2E2E2E))),
                      ),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text: listing.priceOnlyLabel,
                              style: GoogleFonts.poppins(
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                                color: const Color(0xFF12A01B),
                                height: 1.0,
                              ),
                            ),
                            TextSpan(
                              text: 'day',
                              style: GoogleFonts.poppins(
                                fontSize: 14,
                                fontWeight: FontWeight.w400,
                                color: AppColors.textColor,
                                height: 1.0,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}