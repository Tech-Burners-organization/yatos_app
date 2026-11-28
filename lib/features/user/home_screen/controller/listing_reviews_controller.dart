import 'package:get/get.dart';
import 'package:yatos/features/user/home_screen/model/listing_model.dart';

class ReviewItem {
  final String name;
  final String avatarUrl;
  final int rating;
  final String timeAgo;
  final String comment;

  const ReviewItem({
    required this.name,
    required this.avatarUrl,
    required this.rating,
    required this.timeAgo,
    required this.comment,
  });
}

class ListingReviewsController extends GetxController {
  final ListingModel listing;
  ListingReviewsController(this.listing);

  double get averageRating => listing.rating;
  int get totalReviews => listing.reviewCount;

  // ৫★ → ১★ পর্যন্ত breakdown count (mock — future এ API থেকে আসবে)
  final starCounts = <int>[140, 50, 7, 2, 1];

  final badges = const [
    'Exceeded\nExpectations',
    'Smooth\nBooking',
    'Well\nOrganized',
    'Responsive\nOwner',
    'Clear\nInstructions',
  ];

  final filters = const ['Most Recent', 'Highest', 'Lowest'];
  final selectedFilter = 'Most Recent'.obs;

  final _allReviews = <ReviewItem>[
    const ReviewItem(
      name: 'Diana Prince',
      avatarUrl: 'https://randomuser.me/api/portraits/women/44.jpg',
      rating: 5,
      timeAgo: '1 day ago',
      comment:
      'The boat was super clean and easy to handle. The owner was friendly and gave great tips. Highly recommended!',
    ),
    const ReviewItem(
      name: 'Carlos Martin',
      avatarUrl: 'https://randomuser.me/api/portraits/men/32.jpg',
      rating: 5,
      timeAgo: '1 day ago',
      comment: 'Everything was as listed. Enjoyed our family outing — will book again.',
    ),
    const ReviewItem(
      name: 'Paula Irving',
      avatarUrl: 'https://randomuser.me/api/portraits/women/68.jpg',
      rating: 5,
      timeAgo: '2 days ago',
      comment: 'Great experience overall, smooth booking process and a responsive owner.',
    ),
  ];

  final reviews = <ReviewItem>[].obs;

  @override
  void onInit() {
    super.onInit();
    _applyFilter();
  }

  void onFilterTap(String label) {
    selectedFilter.value = label;
    _applyFilter();
  }

  void _applyFilter() {
    final list = [..._allReviews];
    switch (selectedFilter.value) {
      case 'Highest':
        list.sort((a, b) => b.rating.compareTo(a.rating));
        break;
      case 'Lowest':
        list.sort((a, b) => a.rating.compareTo(b.rating));
        break;
      default:
      // Most Recent — ইতিমধ্যে recency অনুযায়ী list করা আছে
        break;
    }
    reviews.value = list;
  }
}