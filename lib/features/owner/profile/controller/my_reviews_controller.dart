import 'package:get/get.dart';
import 'package:yatos/features/owner/profile/model/my_review_model.dart';

class MyReviewsController extends GetxController {
  // ───── উপরের summary ─────
  final averageRating = 5.0;
  final totalReviews = 200;

  // ৫★ থেকে ১★ পর্যন্ত কয়টা রিভিউ (index 0 = 5★, index 4 = 1★)
  final starCounts = const [140, 50, 7, 2, 1];

  // ───── ৫টা badge (Figma অনুযায়ী) ─────
  final badges = const [
    'Exceeded\nExpectations',
    'Smooth\nBooking',
    'Well\nOrganized',
    'Responsive\nOwner',
    'Clear\nInstructions',
  ];

  // ───── Filter chip গুলো ─────
  final filters = const ['Most Recent', 'Boat', 'Aircraft', 'Highest', 'Lowest'];
  final selectedFilter = 'Most Recent'.obs;

  // ───── নমুনা রিভিউ তালিকা ─────
  final _allReviews = const [
    ReviewItem(
      name: 'Diana Prince',
      avatarUrl: 'https://randomuser.me/api/portraits/women/68.jpg',
      rating: 5,
      timeAgo: '1 day ago',
      comment:
      'The boat was super clean and easy to handle. The owner was friendly and gave great tips. Highly recommended!',
      category: 'boat',
    ),
    ReviewItem(
      name: 'Carlos Martin',
      avatarUrl: 'https://randomuser.me/api/portraits/men/32.jpg',
      rating: 5,
      timeAgo: '1 day ago',
      comment:
      'Everything was as listed. Enjoyed our family outing — will book again.',
      category: 'aircraft',
    ),
    ReviewItem(
      name: 'Paula Irving',
      avatarUrl: 'https://randomuser.me/api/portraits/women/44.jpg',
      rating: 5,
      timeAgo: '1 day ago',
      comment:
      'Smooth communication and the boat matched the photos perfectly.',
      category: 'boat',
    ),
  ];

  // ───── filter অনুযায়ী তালিকা ফিল্টার করা ─────
  List<ReviewItem> get reviews {
    final f = selectedFilter.value;
    if (f == 'Boat') {
      return _allReviews.where((r) => r.category == 'boat').toList();
    }
    if (f == 'Aircraft') {
      return _allReviews.where((r) => r.category == 'aircraft').toList();
    }
    if (f == 'Highest') {
      final list = [..._allReviews];
      list.sort((a, b) => b.rating.compareTo(a.rating));
      return list;
    }
    if (f == 'Lowest') {
      final list = [..._allReviews];
      list.sort((a, b) => a.rating.compareTo(b.rating));
      return list;
    }
    // 'Most Recent' — এখন যেভাবে আছে সেভাবেই (নতুন থেকে পুরনো ধরে নিচ্ছি)
    return _allReviews;
  }

  void onFilterTap(String filter) {
    selectedFilter.value = filter;
  }
}