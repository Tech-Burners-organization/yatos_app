import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:yatos/config/app_colors.dart';
import 'package:yatos/features/user/chat_screen/controller/chat_controller.dart';
import 'package:yatos/features/user/chat_screen/model/message_model.dart';
import 'package:yatos/features/user/chat_screen/view/chat_detail_screen.dart';

class ChatListScreen extends StatelessWidget {
  const ChatListScreen({super.key});

  static const double _avatarRadius = 24;

  @override
  Widget build(BuildContext context) {
    final c = Get.put(ChatController());

    return Scaffold(
      backgroundColor: Colors.white,
      body: Container(
        color: const Color(0xFFF0EEFE),
        child: SafeArea(
          bottom: false,
          child: Container(
            color: Colors.white,
            child: Column(
              children: [
                Container(
                  width: double.infinity,
                  color: const Color(0xFFF0EEFE),
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
                  child: Text('Chat',
                      style: GoogleFonts.poppins(
                          fontSize: 18,
                          fontWeight: FontWeight.w500,
                          color: AppColors.black)),
                ),

                Expanded(
                  child: ListView.separated(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 20, vertical: 12),
                    itemCount: c.users.length,
                    separatorBuilder: (_, __) => const Padding(
                      padding: EdgeInsets.only(left: _avatarRadius * 2 + 12),
                      child: Divider(height: 1, color: Color(0xFFEEEEEE)),
                    ),
                    itemBuilder: (_, i) => _userTile(c.users[i]),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _userTile(ChatOwner u) {
    return GestureDetector(
      onTap: () => Get.to(() => ChatDetailScreen(user: u)),
      behavior: HitTestBehavior.opaque,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _avatar(u),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(u.name,
                            style: GoogleFonts.poppins(
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                                color: AppColors.black)),
                      ),
                      Text(u.time,
                          style: GoogleFonts.poppins(
                              fontSize: 12, color: const Color(0xFF919191))),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(u.lastMessage,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.poppins(
                          fontSize: 14, color: AppColors.textColor)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _avatar(ChatOwner u) {
    final letter = u.name.trim().isEmpty
        ? '?'
        : u.name.trim()[0].toUpperCase();

    return CircleAvatar(
      radius: _avatarRadius,
      backgroundColor: const Color(0xFFE6E6E6),
      foregroundImage: NetworkImage(u.image),
      child: Text(
        letter,
        style: GoogleFonts.poppins(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: AppColors.dark),
      ),
    );
  }
}