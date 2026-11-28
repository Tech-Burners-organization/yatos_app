// একটা boat/aircraft listing এর সব তথ্য
class ListingModel {
  final String id;
  final String title;        // "A Yacht Boat - Sunseeker Predator 74 XPS"
  final String image;        // asset path বা network url
  final String location;     // "Miami Marina, USA"
  final double pricePerDay;  // 250.0
  final double rating;       // 4.1
  final int reviewCount;     // 200
  final String type;         // 'boat' বা 'air'
  final String boatType;     // "Yacht" / "Pontoon" / "Helicopter" ...
  final String rentalType;   // "Self-Pilot" / "With Captain" / "Both"
  final int capacity;        // 8
  final String category;     // "Family & Friend Gathering" / "Business Meeting" ...
  final String country;      // "United States"
  final String city;         // "Miami"

  const ListingModel({
    required this.id,
    required this.title,
    required this.image,
    required this.location,
    required this.pricePerDay,
    required this.rating,
    required this.reviewCount,
    required this.type,
    required this.boatType,
    required this.rentalType,
    required this.capacity,
    required this.category,
    required this.country,
    required this.city,
  });

  String get priceOnlyLabel => '\$${pricePerDay.toStringAsFixed(0)}/';
  String get ratingLabel => '$rating ($reviewCount)';
}