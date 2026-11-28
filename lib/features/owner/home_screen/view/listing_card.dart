import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:yatos/config/app_colors.dart';
import 'package:yatos/config/images_url.dart';
import 'package:yatos/features/owner/listings/model/listing_model.dart';
import 'package:yatos/services/app_theme_service.dart';

// Home screen এ একটা listing
// - বাকি থাকলে: "Complete Listing" বাটন
// - complete হলে: দাম + নিচে Edit / Delete বার
class ListingSummaryCard extends StatelessWidget {
  final Listing listing;
  final VoidCallback onComplete;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const ListingSummaryCard({
    super.key,
    required this.listing,
    required this.onComplete,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Get.find<AppThemeService>();

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: const Color(0xFFF9F9F9),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ───── ছবি ─────
          ClipRRect(
            borderRadius:
            const BorderRadius.vertical(top: Radius.circular(14)),
            child: listing.photo != null
                ? Image.file(
              listing.photo!,
              height: 180,
              width: double.infinity,
              fit: BoxFit.cover,
            )
                : Container(
              height: 180,
              width: double.infinity,
              color: const Color(0xFFE6E6E6),
              child: const Icon(Icons.sailing,
                  size: 60, color: AppColors.grey),
            ),
          ),
          const SizedBox(height: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12.0),
                child: Text(
                  listing.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.poppins(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: AppColors.black),
                ),
              ),
              const SizedBox(height: 12),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12.0),
                child: Row(
                  children: [
                    Expanded(
                        child: _info(ImagesLink.yachtIcon,
                            'Type: ${listing.boatType}')),
                    Expanded(
                        child: _info(
                            ImagesLink.diagonalIcon, listing.lengthText)),
                  ],
                ),
              ),
              const SizedBox(height: 10),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12.0),
                child: Row(
                  children: [
                    Expanded(
                        child: _info(
                            ImagesLink.captainIcon, listing.rentalType)),
                    Expanded(
                        child: _info(ImagesLink.capacityIcon,
                            'Capacity: ${listing.capacity}')),
                  ],
                ),
              ),
              const SizedBox(height: 10),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12.0),
                child: _info(ImagesLink.locationIcon, listing.address),
              ),
              const SizedBox(height: 10),

              // complete হলে দাম + Edit/Delete, নাহলে Complete Listing বাটন
              Obx(() => listing.isComplete.value
                  ? Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12.0),
                    child: Align(
                      alignment: Alignment.centerRight,
                      child: RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text: listing.price.isEmpty
                                  ? '\$0'
                                  : '\$${listing.price}',
                              style: GoogleFonts.poppins(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xFF12A01B)),
                            ),
                            TextSpan(
                              text: '/day',
                              style: GoogleFonts.poppins(
                                  fontSize: 14, color: AppColors.grey),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Divider(height: 1, color: Color(0xFFE6E6E6)),

                  // Edit | Delete বার
                  Row(
                    children: [
                      Expanded(
                        child: _actionBtn(
                          iconPath: ImagesLink.noteEdit,
                          label: 'Edit Listing',
                          color: AppColors.black,
                          onTap: onEdit,
                        ),
                      ),
                      Container(
                        width: 1,
                        height: 40,
                        color: const Color(0xFFE6E6E6),
                      ),
                      Expanded(
                        child: _actionBtn(
                          iconPath: ImagesLink.delete,
                          label: 'Delete Listing',
                          color: const Color(0xFFF67A61),
                          onTap: onDelete,
                        ),
                      ),
                    ],
                  ),
                ],
              )
                  : Padding(
                    padding: const EdgeInsets.only(left: 12, right: 12, bottom: 12),
                    child: SizedBox(
                                    height: 50,
                                    width: double.infinity,
                                    child: ElevatedButton(
                    onPressed: onComplete,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: theme.primary,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    child: Text('Complete Listing',
                        style: GoogleFonts.poppins(
                            fontSize: 15, fontWeight: FontWeight.w500)),
                                    ),
                                  ),
                  )),
            ],
          ),
        ],
      ),
    );
  }

  // Edit / Delete button
  Widget _actionBtn({
    required String iconPath,
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 9),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(
              iconPath,
              width: 18,
              height: 18,
              colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
              placeholderBuilder: (_) =>
              const SizedBox(width: 18, height: 18),
            ),
            const SizedBox(width: 6),
            Text(label,
                style: GoogleFonts.poppins(
                    fontSize: 14, fontWeight: FontWeight.w400, color: color)),
          ],
        ),
      ),
    );
  }

  Widget _info(String iconPath, String text) {
    return Row(
      children: [
        SvgPicture.asset(
          iconPath,
          width: 20,
          height: 20,
          placeholderBuilder: (_) => const SizedBox(width: 20, height: 20),
        ),
        const SizedBox(width: 6),
        Flexible(
          child: Text(
            text,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: GoogleFonts.poppins(fontSize: 13, color: AppColors.grey),
          ),
        ),
      ],
    );
  }
}