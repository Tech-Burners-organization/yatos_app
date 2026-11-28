import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:yatos/config/app_colors.dart';
import 'package:yatos/config/images_url.dart';
import 'package:yatos/features/user/chat_screen/controller/chat_controller.dart';
import 'package:yatos/features/user/chat_screen/model/message_model.dart';
import 'package:yatos/services/app_theme_service.dart';

class ChatDetailScreen extends StatelessWidget {
  final ChatOwner user;
  const ChatDetailScreen({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    final theme = Get.find<AppThemeService>();
    final c = Get.find<ChatController>();
    final textCtrl = TextEditingController();

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.dark),
          onPressed: () => Get.back(),
        ),
        titleSpacing: 0,
        title: Row(
          children: [
            CircleAvatar(
              radius: 20,
              backgroundColor: const Color(0xFFE6E6E6),
              foregroundImage: NetworkImage(user.image),
              child: Text(
                user.name.trim().isEmpty ? '?' : user.name.trim()[0].toUpperCase(),
                style: GoogleFonts.poppins(
                    fontSize: 15, fontWeight: FontWeight.w600, color: AppColors.dark),
              ),
            ),
            const SizedBox(width: 12),
            Text(user.name,
                style: GoogleFonts.poppins(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: AppColors.black)),
          ],
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            // ───── মেসেজের তালিকা ─────
            Expanded(
              child: Obx(() => ListView(
                padding: const EdgeInsets.symmetric(
                    horizontal: 16, vertical: 12),
                children: [
                  // "Today" চিপ
                  Center(child: _todayChip()),
                  const SizedBox(height: 12),
                  ...c.messages.map((m) => _bubble(theme, m)),
                ],
              )),
            ),

            // ───── নিচে টাইপ করার ঘর + পাঠানোর বোতাম ─────
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: textCtrl,
                      decoration: InputDecoration(
                        hintText: 'Type something...',
                        hintStyle: const TextStyle(color: AppColors.grey),
                        filled: true,
                        fillColor: const Color(0xFFF5F5F5),
                        contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 14),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  // পাঠানোর বোতাম
                  GestureDetector(
                    onTap: () {
                      c.sendMessage(textCtrl.text);
                      textCtrl.clear();
                    },
                    child: Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        color: theme.primary,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(12.0),
                        child: SvgPicture.asset(ImagesLink.sentIcon, height: 20,),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _todayChip() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
      decoration: BoxDecoration(
        color: const Color(0xFFF0F0F0),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text('Today',
          style: GoogleFonts.poppins(fontSize: 12, color: AppColors.textColor)),
    );
  }

  // একটা মেসেজ বুদবুদ — নিজের ডানে গোল্ড (লেজ ডান-নিচে), ওদের বাঁয়ে ধূসর (লেজ বাঁ-নিচে)
  Widget _bubble(AppThemeService theme, UserChatMessage m) {
    final isMe = m.isMe;
    final bubbleColor = isMe ? theme.primary : const Color(0xFFE5E5E5);

    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Column(
        crossAxisAlignment:
        isMe ? CrossAxisAlignment.end : CrossAxisAlignment.start,
        children: [
          Container(
            constraints: BoxConstraints(maxWidth: Get.width * 0.72),
            child: Stack(
              children: [
                // বুদবুদ
                Padding(
                  padding: const EdgeInsets.only(right: 3, left: 3),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 14, vertical: 8),
                    decoration: BoxDecoration(
                      color: bubbleColor,
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: Text(m.text,
                        style: GoogleFonts.poppins(
                            fontSize: 16,
                            height: 1.4,
                            color: isMe ? Colors.white : AppColors.black)),
                  ),
                ),
                // নিচের কোণে ছোট লেজ (Figma থেকে export করা ছবি)
                Positioned(
                  bottom: 0,
                  left: isMe ? null : -1,
                  right: isMe ? -1 : null,
                  child: isMe
                      ? ColorFiltered(
                    colorFilter: ColorFilter.mode(theme.primary, BlendMode.srcIn),
                    child: Image.asset(
                      ImagesLink.bubbleTailMe,
                      width: 16,
                      height: 20,
                      fit: BoxFit.contain,
                      errorBuilder: (_, __, ___) =>
                      const SizedBox(width: 16, height: 20),
                    ),
                  )
                      : Image.asset(
                    ImagesLink.bubbleTailOther,
                    width: 16,
                    height: 20,
                    fit: BoxFit.contain,
                    errorBuilder: (_, __, ___) =>
                    const SizedBox(width: 16, height: 20),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 4),
          Text(m.time,
              style: GoogleFonts.poppins(
                  fontSize: 11, fontWeight: FontWeight.w500, color: AppColors.textColor)),
        ],
      ),
    );
  }
}