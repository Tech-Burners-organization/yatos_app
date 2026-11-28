import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:yatos/config/app_colors.dart';
import 'package:yatos/config/images_url.dart';
import 'package:yatos/features/owner/listings/controller/complete_listing_controller.dart';
import 'package:yatos/features/owner/listings/model/listing_model.dart';
import 'package:yatos/features/owner/listings/view/complete_listing_screen.dart';
import 'package:yatos/features/owner/home_screen/view/listing_type_sheet.dart';
import 'package:yatos/routes/app_routes.dart';
import 'package:yatos/services/app_theme_service.dart';
import 'package:yatos/services/listing_service.dart';

class OwnerHomeController extends GetxController {
  final _service = Get.find<ListingService>();

  // TODO: server যুক্ত হলে এখানে আসল নাম বসবে।
  final userName = 'Jackson'.obs;

  // সব listing — service থেকে (পুরো app জুড়ে টিকে থাকে)
  RxList<Listing> get listings => _service.listings;

  void onAddListing() {
    Get.bottomSheet(
      const ListingTypeSheet(),
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(26)),
      ),
      isScrollControlled: false,
    );
  }

  // কার্ডের Complete Listing / Edit Listing বাটন → hub খোলে
  void onCompleteListing(Listing listing) {
    if (Get.isRegistered<CompleteListingController>()) {
      Get.delete<CompleteListingController>();
    }
    Get.put(CompleteListingController(listing));
    Get.to(() => const CompleteListingScreen());
  }

  // Edit Listing — hub এই খোলে (সেখান থেকে যেকোনো section edit করা যায়)
  void onEditListing(Listing listing) => onCompleteListing(listing);

  // Delete Listing — আগে confirm dialog দেখাই
  void onDeleteListing(Listing listing) {
    final theme = Get.find<AppThemeService>();
    final noun = listing.isAircraft ? 'aircraft' : 'boat';

    Get.dialog(
      Dialog(
        backgroundColor: Colors.white,
        insetPadding: const EdgeInsets.symmetric(horizontal: 20),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 30, 20, 30),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // লাল ট্র্যাশ ব্যাজ
              Container(
                width: 52,
                height: 52,
                decoration: const BoxDecoration(
                  color: Color(0xFFFDDFD9),
                  shape: BoxShape.circle,
                ),
                child: Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: SvgPicture.asset(ImagesLink.deleteIcon,),
                ),
              ),
              const SizedBox(height: 16),
              Text('Delete This Listing?',
                  style: GoogleFonts.poppins(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: AppColors.black)),
              const SizedBox(height: 8),
              Text(
                'Are you sure you want to delete your $noun listing ?',
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(
                    fontSize: 14, height: 1.4, color: Color(0xFF2E2E2E)),
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  // Cancel
                  Expanded(
                    child: SizedBox(
                      height: 50,
                      child: OutlinedButton(
                        onPressed: () => Get.back(),
                        style: OutlinedButton.styleFrom(
                          backgroundColor: const Color(0xFFF3F3F3),
                          side: BorderSide.none,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                        child: Text('Cancel',
                            style: GoogleFonts.poppins(
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                                color: AppColors.black)),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  // Yes, Delete
                  Expanded(
                    child: SizedBox(
                      height: 50,
                      child: ElevatedButton(
                        onPressed: () {
                          _service.remove(listing);
                          Get.back();
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFF67A61),
                          foregroundColor: Colors.white,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                        child: Text('Yes,Delete',
                            style: GoogleFonts.poppins(
                                fontSize: 16, fontWeight: FontWeight.w500)),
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

  void onNotification() {
    Get.toNamed(AppRoutes.notifications);
  }
}