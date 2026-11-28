import 'package:get/get.dart';
import 'package:yatos/features/user/chat_screen/model/message_model.dart';

class ChatController extends GetxController {
  // ───── নমুনা chat তালিকা (backend নেই, তাই এগুলো দেখাবে) ─────
  final users = const [
    ChatOwner(
      name: 'Jackson Graham',
      image: 'https://randomuser.me/api/portraits/men/1.jpg',
      lastMessage: 'Just bring a valid ID and your booking...',
      time: '9:41 AM',
    ),
    ChatOwner(
      name: 'Anthony Cook',
      image: 'https://randomuser.me/api/portraits/men/2.jpg',
      lastMessage: 'Yes, we do offer sunset cruises — I can...',
      time: '9:41 AM',
    ),
    ChatOwner(
      name: 'Lois Lane',
      image: 'https://randomuser.me/api/portraits/women/3.jpg',
      lastMessage: 'Hello',
      time: '9:41 AM',
    ),
    ChatOwner(
      name: 'Edward Evans',
      image: 'https://randomuser.me/api/portraits/men/4.jpg',
      lastMessage: 'This boat is ideal for up to 10 guests.',
      time: '9:41 AM',
    ),
    ChatOwner(
      name: 'Diana Prince',
      image: 'https://randomuser.me/api/portraits/women/5.jpg',
      lastMessage: 'Yes, our captain will give you a short...',
      time: '9:41 AM',
    ),
    ChatOwner(
      name: 'Harleen Quinzel',
      image: 'https://randomuser.me/api/portraits/women/6.jpg',
      lastMessage: 'Hello',
      time: '9:41 AM',
    ),
    ChatOwner(
      name: 'James Phillips',
      image: 'https://randomuser.me/api/portraits/men/7.jpg',
      lastMessage: 'Hello',
      time: '9:41 AM',
    ),
  ];

  // ───── একটা কথোপকথনের নমুনা মেসেজ (Figma অনুযায়ী) ─────
  // isMe=false → ওদের (বাঁয়ে ধূসর), isMe=true → আমার (ডানে গোল্ড)
  final messages = <UserChatMessage>[
    UserChatMessage(
        text: 'Hi! Is the boat available this weekend?',
        time: '10:05 AM',
        isMe: false),
    UserChatMessage(
        text: 'Hello! Yes, the boat is available for your selected date.',
        time: '10:02 AM',
        isMe: true),
    UserChatMessage(
        text: 'Can I bring my own food and drinks on board?',
        time: '10:20 AM',
        isMe: false),
    UserChatMessage(
        text: "Absolutely, you're welcome to bring your own food and drinks.",
        time: '10:10 AM',
        isMe: true),
    UserChatMessage(
        text: 'Do we need to bring any ID or documents?',
        time: '10:50 AM',
        isMe: false),
    UserChatMessage(
        text: 'Just bring a valid ID and your booking confirmation.',
        time: '10:30 AM',
        isMe: true),
  ].obs;

  // Type something… এ লেখা পাঠালে তালিকায় যোগ হয় (নিজের মেসেজ)
  void sendMessage(String text) {
    final t = text.trim();
    if (t.isEmpty) return;
    messages.add(UserChatMessage(text: t, time: 'Now', isMe: true));
  }
}