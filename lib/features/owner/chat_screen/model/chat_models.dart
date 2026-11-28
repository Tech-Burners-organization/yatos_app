// Chat তালিকার একজন মানুষ
class ChatUser {
  final String name;
  final String image;       // asset path
  final String lastMessage; // শেষ মেসেজ (তালিকায় দেখায়)
  final String time;        // "9:41 AM"
  const ChatUser({
    required this.name,
    required this.image,
    required this.lastMessage,
    required this.time,
  });
}

// একটা মেসেজ (chat detail এ)
class ChatMessage {
  final String text;
  final String time;   // "10:05 AM"
  final bool isMe;     // true = আমার (owner) মেসেজ, ডানে গোল্ড; false = ওদের, বাঁয়ে ধূসর
  const ChatMessage({
    required this.text,
    required this.time,
    required this.isMe,
  });
}