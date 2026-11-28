import 'dart:ui';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:yatos/config/app_colors.dart';
import 'package:yatos/config/images_url.dart';
import 'package:share_plus/share_plus.dart';
import 'package:yatos/features/user/home_screen/controller/boat_listing_details_controller.dart';
import 'package:yatos/features/user/home_screen/model/listing_model.dart';
import 'package:yatos/features/user/home_screen/view/listing_reviews_screen.dart';

class BoatListingDetailsScreen extends StatelessWidget {
  final ListingModel listing;
  const BoatListingDetailsScreen({super.key, required this.listing});

  @override
  Widget build(BuildContext context) {
    final c = Get.put(BoatListingDetailsController(listing));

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
        title: Text('Boat Information',
            style: GoogleFonts.poppins(
                fontSize: 16, fontWeight: FontWeight.w500, color: AppColors.black)),
        actions: [
          IconButton(
            icon: Obx(() => SvgPicture.asset(
              c.isFavorite.value
                  ? ImagesLink.favoriteIcon
                  : ImagesLink.favoriteOutline,
            )),
            onPressed: c.toggleFavorite,
          ),
          IconButton(
            icon: SvgPicture.asset(ImagesLink.shareIcon),
            onPressed: () {
              Share.share(
                '${listing.title} - ${listing.pricePerDay}\n${listing.location}',
                subject: listing.title,
              );
            },
          ),
          const SizedBox(width: 4),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 10, 20, 30),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Image carousel + dot indicator ──
            _imageCarousel(c),
            const SizedBox(height: 16),

            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ── Title ──
                Text(listing.title,
                    style: GoogleFonts.poppins(
                        fontSize: 16, fontWeight: FontWeight.w500, color: AppColors.black)),
                const SizedBox(height: 8),

                // ── Location + Price ──
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        SvgPicture.asset(ImagesLink.locationIcon),
                        const SizedBox(width: 8),
                        Text(listing.location,
                            style: GoogleFonts.poppins(fontSize: 14, color: Color(0xFF2E2E2E))),
                      ],
                    ),
                    RichText(
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: listing.priceOnlyLabel,
                            style: GoogleFonts.poppins(
                                fontSize: 16, fontWeight: FontWeight.w500, color: const Color(0xFF12A01B)),
                          ),
                          TextSpan(
                            text: 'day',
                            style: GoogleFonts.poppins(
                                fontSize: 14, fontWeight: FontWeight.w400, color: AppColors.textColor),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),

                // ── Owner card ──
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF0EEFE),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Row(
                    children: [
                      const CircleAvatar(
                        radius: 24,
                        backgroundColor: Color(0xFFE0E0E0),
                        child: Icon(Icons.person, color: AppColors.grey),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Ralph Edwards',
                                style: GoogleFonts.poppins(
                                    fontSize: 14, fontWeight: FontWeight.w500, color: AppColors.black)),
                            const SizedBox(height:  2),
                            Text('Boat Owner | Licenced',
                                style: GoogleFonts.poppins(fontSize: 12, color: AppColors.black)),
                          ],
                        ),
                      ),
                      GestureDetector(
                        onTap: () => Get.snackbar('Chat', 'Chat screen শীঘ্রই আসছে।'),
                        child: Container(
                          width: 42,
                          height: 42,
                          decoration: const BoxDecoration(
                            color: AppColors.userPrimary,
                            shape: BoxShape.circle,
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: SvgPicture.asset(ImagesLink.bubbleChat),
                          )
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                const Divider(color: Color(0xFFE6E6E6), height: 1),
                const SizedBox(height: 16),
                // ── Info chips row ──
                Row(
                  children: [
                    _infoChip(ImagesLink.diagonalIcon, '12m/40ft'),
                    const SizedBox(width: 8),
                    _infoChip(ImagesLink.captainIcon, 'Self-Pilot'),
                    const SizedBox(width: 8),
                    _infoChip(ImagesLink.capacityIcon, 'Capacity: ${listing.capacity}'),
                  ],
                ),
                const SizedBox(height: 16),
                const Divider(color: Color(0xFFE6E6E6), height: 1),
                const SizedBox(height: 16),
                // ── Location ──
                _sectionTitle('Location'),
                const SizedBox(height: 16),
                Text('Miami Marina, Fort Lauderdale, USA',
                    style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w500, color: Color(0xFF2E2E2E))),
                const SizedBox(height: 12),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(child: _locationColumn('Pickup Location',
                        BoatListingDetailsController.pickupOptions)),
                    const SizedBox(width: 10),
                    Expanded(child: _locationColumn('Drop-off Location',
                        BoatListingDetailsController.dropoffOptions)),
                  ],
                ),
                const SizedBox(height: 16),
                const Divider(color: Color(0xFFE6E6E6), height: 1),
                const SizedBox(height: 16),
                // ── About this boat ──
                _sectionTitle('About this boat'),
                const SizedBox(height: 12),
                Obx(() => RichText(
                  text: TextSpan(
                    style: GoogleFonts.poppins(fontSize: 14, color: AppColors.black, height: 1.5),
                    children: [
                      TextSpan(
                        text: c.isDescriptionExpanded.value
                            ? 'Experience unmatched luxury on the water with our premium yacht collection. Perfect for private getaways, celebrations, or corporate events, each yacht offers a blend of elegance, comfort and world-class service.'
                            : 'Experience unmatched luxury on the water with our premium yacht collection. Perfect for private getaways, celebrations, or corporate events, each yacht offers a blend of elegance, ',
                      ),
                      TextSpan(
                        text: c.isDescriptionExpanded.value ? ' Show less' : 'Show more...',
                        style: GoogleFonts.poppins(
                            fontSize: 14, fontWeight: FontWeight.w500, color: AppColors.userPrimary),
                        recognizer: TapGestureRecognizer()..onTap = c.toggleDescription,
                      ),
                    ],
                  ),
                )),
                const SizedBox(height: 16),

                const Divider(color: Color(0xFFE6E6E6), height: 1),
                const SizedBox(height: 16),

                // ── Details (expandable) ──
                Obx(() => _expandableSection(
                  title: 'Details',
                  expanded: c.isDetailsExpanded.value,
                  onTap: c.toggleDetails,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Rental Conditions:',
                          style: GoogleFonts.poppins(
                              fontSize: 14, fontWeight: FontWeight.w500, color: Color(0xFF2E2E2E))),
                      const SizedBox(height: 12),
                      _detailRow('Type of rental', 'Bareboat'),
                      _detailRow('Rental start and\nend time', '09:30 AM to 07:30 PM'),
                      const SizedBox(height: 16),
                      Text('Boat:',
                          style: GoogleFonts.poppins(
                              fontSize: 14, fontWeight: FontWeight.w500, color: Color(0xFF2E2E2E))),
                      const SizedBox(height: 12),
                      _detailRow('Boat type', 'A Yacht'),
                      _detailRow('Model', listing.title.split(' - ').last),
                      _detailRow('Brand', listing.title.split(' - ').last),
                      _detailRow('Length (m)', '12'),
                      _detailRow('Length (in ft)', '40'),
                      _detailRow('Boarding capacity', '${listing.capacity}'),
                    ],
                  ),
                )),
                const SizedBox(height: 16),
                const Divider(color: Color(0xFFEEEEEE), height: 1),
                const SizedBox(height: 16),

                // ── Activities, Amenities & Equipment ──
                Obx(() => _expandableSection(
                  title: 'Activities, Amenities & Equipment',
                  expanded: c.isAmenitiesExpanded.value,
                  onTap: c.toggleAmenities,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Activities',
                          style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w500, color: Color(0xFF2E2E2E))),
                      const SizedBox(height: 12),
                      _chipWrap(BoatListingDetailsController.activities),
                      const SizedBox(height: 16),
                      Text('Amenities', style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w500, color: Color(0xFF2E2E2E))),
                      const SizedBox(height: 12),
                      _chipWrap(BoatListingDetailsController.amenities, withIcon: true),
                      const SizedBox(height: 16),
                      Text('Equipment',
                          style: GoogleFonts.poppins(
                              fontSize: 14, fontWeight: FontWeight.w500, color: Color(0xFF2E2E2E))),
                      const SizedBox(height: 12),
                      _chipWrap(BoatListingDetailsController.equipment, withIcon: true),
                    ],
                  ),
                )),
              ],
            ),
          ],
        ),
      ),

      // ── Book Now bottom bar ──
      bottomNavigationBar: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // ── Rating row ──
              GestureDetector(
                onTap: () => Get.to(() => ListingReviewsScreen(listing: listing)),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF0F0F0),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.star,
                        size: 24,
                        color: Color(0xFFFFBA19),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        listing.ratingLabel,
                        style: GoogleFonts.poppins(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: AppColors.black,
                        ),
                      ),
                      const Spacer(),
                      const Icon(
                        Icons.arrow_forward,
                        size: 22,
                        color: AppColors.black,
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 12),

              // ── Book Now button ──
              SizedBox(
                height: 52,
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: c.bookNow,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.userPrimary,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  child: Text(
                    'Book Now',
                    style: GoogleFonts.poppins(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ── ছবি carousel + dot indicator ──
  Widget _imageCarousel(BoatListingDetailsController c) {
    // এখন শুধু ১টা ছবি আছে listing model এ, তাই একই ছবি ৫বার repeat — future এ listing.images (List<String>) হলে map করবেন
    final images = List.generate(5, (_) => listing.image);

    return ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: Stack(
        children: [
          SizedBox(
            height: 220,
            child: PageView.builder(
              itemCount: images.length,
              onPageChanged: (i) => c.imageIndex.value = i,
              itemBuilder: (_, i) => Image.asset(
                images[i],
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(color: const Color(0xFFE6E6E6)),
              ),
            ),
          ),
          Positioned(
            bottom: 8,
            left: 0,
            right: 0,
            child: Center(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(50),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 3, vertical: 3),
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.3),
                      borderRadius: BorderRadius.circular(50),
                    ),
                    child: Obx(() => Row(
                      mainAxisSize: MainAxisSize.min,
                      children: List.generate(images.length, (i) => AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        margin: const EdgeInsets.symmetric(horizontal: 2),
                        width: 6,
                        height: 6,
                        decoration: BoxDecoration(
                          color: c.imageIndex.value == i
                              ? const Color(0xFFD4A431)
                              : const Color(0xFF8E8E8E),
                          borderRadius: BorderRadius.circular(3),
                        ),
                      )),
                    )),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _sectionTitle(String t) => Text(t,
      style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w500, color: AppColors.black));

  Widget _infoChip(String iconAsset, String label) {
    return Container(
      height: 30,
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: const Color(0xFFF9F9F9),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          SvgPicture.asset(iconAsset, width: 18, height: 18, color: AppColors.black),
          const SizedBox(width: 6),
          Text(label,
              style: GoogleFonts.poppins(
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                  color: Color(0xFF2E2E2E))),
        ],
      ),
    );
  }

  Widget _locationColumn(String title, List<String> options) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w500, color: AppColors.textColor)),
        const SizedBox(height: 6),
        Container(
          width: 171,
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: const Color(0xFFF9F9F9),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (int i = 0; i < options.length; i++) ...[
                Text(options[i],
                    style: GoogleFonts.poppins(fontSize: 14, color: AppColors.black)),
                if (i != options.length - 1) const SizedBox(height: 8),
              ],
            ],
          ),
        ),
      ],
    );
  }

  Widget _expandableSection({
    required String title,
    required bool expanded,
    required VoidCallback onTap,
    required Widget child,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GestureDetector(
          onTap: onTap,
          behavior: HitTestBehavior.opaque,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(title,
                  style: GoogleFonts.poppins(
                      fontSize: 16, fontWeight: FontWeight.w500, color: AppColors.black)),
              Icon(expanded ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
                  color: AppColors.black),
            ],
          ),
        ),
        if (expanded) Padding(padding: const EdgeInsets.only(top: 16), child: child),
      ],
    );
  }

  Widget _detailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Text(label,
                style: GoogleFonts.poppins(fontSize: 14, color: AppColors.textColor2)),
          ),
          Text(value,
              style: GoogleFonts.poppins(
                  fontSize: 14, fontWeight: FontWeight.w500, color: Color(0xFF2E2E2E))),
        ],
      ),
    );
  }

  Widget _chipWrap(List<String> items, {bool withIcon = false}) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: items.map((item) {
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
          decoration: BoxDecoration(
            color: const Color(0xFFF9F9F9),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (withIcon) ...[
                SvgPicture.asset(_iconFor(item), width: 18, height: 18, color: Colors.black),
                const SizedBox(width: 6),
              ],
              Text(item,
                  style: GoogleFonts.poppins(
                      fontSize: 12,
                      color: AppColors.black)),
            ],
          ),
        );
      }).toList(),
    );
  }

  String _iconFor(String item) {
    switch (item) {
      case 'Sound System':
        return ImagesLink.speaker;
      case 'Outdoor Speakers':
        return ImagesLink.outerSpeaker;
      case 'Water Toys':
        return ImagesLink.waterToys;
      case 'Bluetooth':
        return ImagesLink.bluetooth;
      case 'Wi-Fi':
        return ImagesLink.wifi;
      case 'Food & Drink':
        return ImagesLink.foodDrink;
      case 'Towels & Toiletries':
        return ImagesLink.towels;
      case 'Diving equipment':
        return ImagesLink.divingEquipment;
      default:
        return ImagesLink.bluetooth;
    }
  }
}