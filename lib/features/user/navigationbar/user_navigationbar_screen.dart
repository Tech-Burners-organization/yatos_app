import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:yatos/config/app_colors.dart';
import 'package:yatos/config/images_url.dart';
import 'package:yatos/features/user/chat_screen/view/chat_list_screen.dart';
import 'package:yatos/features/user/explore/view/search_screen.dart';
import 'package:yatos/features/user/home_screen/view/home_screen.dart';
import 'package:yatos/features/user/my_bookings/view/my_bookings_screen.dart';
import 'package:yatos/features/user/navigationbar/user_navigationbar_controller.dart';
import 'package:yatos/features/user/profile/view/user_profile_screen.dart';
import 'package:yatos/services/app_theme_service.dart';

// ─── Placeholder screens (পরে একে একে replace হবে) ───────────────────────────

class _PlaceholderScreen extends StatelessWidget {
  final String title;
  const _PlaceholderScreen(this.title);

  @override
  Widget build(BuildContext context) {
    final theme = Get.find<AppThemeService>();
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Text(
          title,
          style: GoogleFonts.poppins(
            fontSize: 30,
            fontWeight: FontWeight.w900,
            color: theme.primary,
          ),
        ),
      ),
    );
  }
}

// ─── Navigation Screen ────────────────────────────────────────────────────────

class UserNavigationBarScreen extends StatelessWidget {
  const UserNavigationBarScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Get.find<AppThemeService>();
    final c = Get.put(UserNavigationbarController());

    const pages = [
      HomeScreen(),
      SearchScreen(),
      MyBookingsScreen(),
      ChatListScreen(),
      UserProfileScreen(),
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
              inactive: ImagesLink.home,
              active: ImagesLink.homeActive,
              label: 'Home',
              isActive: c.currentIndex.value == 0,
            ),
            _navItem(
              inactive: ImagesLink.search,
              active: ImagesLink.searchActive,
              label: 'Search',
              isActive: c.currentIndex.value == 1,
            ),
            _navItem(
              inactive: ImagesLink.order,
              active: ImagesLink.userOrderActive,
              label: 'My Booking',
              isActive: c.currentIndex.value == 2,
            ),
            _navItem(
              inactive: ImagesLink.chat,
              active: ImagesLink.userChatActive,
              label: 'Chat',
              isActive: c.currentIndex.value == 3,
            ),
            _navItem(
              inactive: ImagesLink.profile,
              active: ImagesLink.userProfileActive,
              label: 'Profile',
              isActive: c.currentIndex.value == 4,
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
  }) {
    return BottomNavigationBarItem(
      icon: SvgPicture.asset(inactive, width: 24, height: 24),
      activeIcon: SvgPicture.asset(active, width: 24, height: 24),
      label: label,
    );
  }
}