// Chat তালিকার একজন মানুষ
class ChatOwner {
  final String name;
  final String image;       // asset path
  final String lastMessage; // শেষ মেসেজ (তালিকায় দেখায়)
  final String time;        // "9:41 AM"
  const ChatOwner({
    required this.name,
    required this.image,
    required this.lastMessage,
    required this.time,
  });
}

// একটা মেসেজ (chat detail এ)
class UserChatMessage {
  final String text;
  final String time;   // "10:05 AM"
  final bool isMe;
  const UserChatMessage({
    required this.text,
    required this.time,
    required this.isMe,
  });
}