import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:yatos/config/app_colors.dart';
import 'package:yatos/config/images_url.dart';
import 'package:yatos/features/owner/chat_screen/view/chat_list_screen.dart';
import 'package:yatos/features/owner/home_screen/view/owner_home_screen.dart';
import 'package:yatos/features/owner/navigationbar/owner_navigationbar_controller.dart';
import 'package:yatos/features/owner/orders/view/orders_screen.dart';
import 'package:yatos/features/owner/profile/view/owner_profile_screen.dart';
import 'package:yatos/services/app_theme_service.dart';

class OwnerNavigationBarScreen extends StatelessWidget {
  const OwnerNavigationBarScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Get.find<AppThemeService>();
    final c = Get.put(OwnerNavigationbarController());

    const pages = [
      OwnerHomeScreen(),
      OrdersScreen(),
      OwnerChatListScreen(),
      OwnerProfileScreen(),
    ];

    return Scaffold(
      backgroundColor: Colors.white,

      body: Obx(() => IndexedStack(
        index: c.currentIndex.value,
        children: pages,
      )),

      bottomNavigationBar: Obx(() => Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          border: Border(
            top: BorderSide(color: Color(0xFFE7E8EA), width: 1),
          ),
        ),
        child: BottomNavigationBar(
          currentIndex: c.currentIndex.value,
          onTap: c.changeTab,
          type: BottomNavigationBarType.fixed,
          backgroundColor: Colors.white,
          elevation: 0,
          selectedItemColor: theme.primary,
          unselectedItemColor: AppColors.grey,
          selectedLabelStyle: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.w500),
          unselectedLabelStyle: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.w500),
          items: [
            _navItem(
              inactive: ImagesLink.listings,
              active: ImagesLink.listingsActive,
              label: 'My Listings',
              isActive: c.currentIndex.value == 0,
              theme: theme,
            ),
            _navItem(
              inactive: ImagesLink.order,
              active: ImagesLink.orderActive,
              label: 'Order',
              isActive: c.currentIndex.value == 1,
              theme: theme,
            ),
            _navItem(
              inactive: ImagesLink.chat,
              active: ImagesLink.chatActive,
              label: 'Chat',
              isActive: c.currentIndex.value == 2,
              theme: theme,
            ),
            _navItem(
              inactive: ImagesLink.profile,
              active: ImagesLink.profileActive,
              label: 'Profile',
              isActive: c.currentIndex.value == 3,
              theme: theme,
            ),
          ],
        ),
      )),
    );
  }

  BottomNavigationBarItem _navItem({
    required String inactive,
    required String active,
    required String label,
    required bool isActive,
    required AppThemeService theme,
  }) {
    return BottomNavigationBarItem(
      icon: SvgPicture.asset(
        inactive,
        width: 24,
        height: 24,
        //colorFilter: const ColorFilter.mode(AppColors.grey, BlendMode.srcIn),
      ),
      activeIcon: SvgPicture.asset(
        active,
        width: 24,
        height: 24,
        //colorFilter: ColorFilter.mode(theme.primary, BlendMode.srcIn),
      ),
      label: label,
    );
  }
}