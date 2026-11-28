import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:yatos/config/app_colors.dart';
import 'package:yatos/config/images_url.dart';
import 'package:yatos/features/notifications/controller/notification_controller.dart';
import 'package:yatos/features/notifications/model/notification_item.dart';
import 'package:yatos/services/app_theme_service.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Get.find<AppThemeService>();
    final c = Get.find<NotificationController>();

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
        title: Text('Notifications',
            style: GoogleFonts.poppins(
                fontSize: 16, fontWeight: FontWeight.w500, color: AppColors.dark)),
      ),
      body: SafeArea(
        child: Obx(() {
          if (c.notifications.isEmpty) return _emptyState();

          return ListView(
            padding: const EdgeInsets.only(top: 12, bottom: 20),
            children: [
              for (final group in c.dateGroups) ...[
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 12, 20, 10),
                  child: Text(group,
                      style: GoogleFonts.poppins(
                          fontSize: 16, fontWeight: FontWeight.w500, color: AppColors.black)),
                ),
                for (int i = 0; i < c.byGroup(group).length; i++) ...[
                  _notificationTile(theme, c, c.byGroup(group)[i]),
                  if (i != c.byGroup(group).length - 1)
                    const Divider(height: 1, color: Color(0xFFEEEEEE)),
                ],
              ],
            ],
          );
        }),
      ),
    );
  }

  Widget _notificationTile(
      AppThemeService theme, NotificationController c, NotificationItem item) {
    return GestureDetector(
      onTap: () => c.markRead(item),
      child: Container(
        width: double.infinity,
        // unread হলে এই background edge-to-edge থাকবে (কোনো horizontal margin নেই),
        // read হলে transparent — তাই horizontal padding শুধু ভেতরের content এ
        color: item.isRead ? Colors.white : const Color(0xFFEFEEFD),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                color: theme.primary,
                borderRadius: BorderRadius.circular(4),
              ),
              alignment: Alignment.center,
              child: SvgPicture.asset(ImagesLink.bellIcon),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(item.title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: GoogleFonts.poppins(
                                fontSize: 14, fontWeight: FontWeight.w500, color: AppColors.black)),
                      ),
                      const SizedBox(width: 8),
                      Text(item.timeAgo,
                          style: GoogleFonts.poppins(fontSize: 12, color: AppColors.textColor)),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(item.description,
                      style: GoogleFonts.poppins(fontSize: 14, color: AppColors.textColor, height: 1.4)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _emptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.notifications_none, size: 72, color: AppColors.grey),
            const SizedBox(height: 16),
            Text('No notifications yet',
                style: GoogleFonts.poppins(
                    fontSize: 16, fontWeight: FontWeight.w500, color: AppColors.black)),
            const SizedBox(height: 8),
            Text('We\'ll let you know when something new comes up.',
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(fontSize: 14, color: AppColors.grey, height: 1.5)),
          ],
        ),
      ),
    );
  }
}