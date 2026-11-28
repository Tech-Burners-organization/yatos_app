// একটা রিভিউয়ের তথ্য
class ReviewItem {
  final String name;
  final String avatarUrl;
  final int rating; // ১ থেকে ৫
  final String timeAgo;
  final String comment;
  final String category; // filter chip এর জন্য: 'boat' / 'aircraft'

  const ReviewItem({
    required this.name,
    required this.avatarUrl,
    required this.rating,
    required this.timeAgo,
    required this.comment,
    required this.category,
  });
}