import 'package:get/get.dart';
import 'package:yatos/features/owner/listings/model/listing_model.dart';

// সব listing এক জায়গায় রাখে — পুরো app জুড়ে টিকে থাকে।
// AddBoat স্ক্রিন এতে যোগ করে, Home screen এখান থেকে দেখায়।
class ListingService extends GetxService {
  final listings = <Listing>[].obs;

  void add(Listing listing) => listings.add(listing);

  void remove(Listing listing) => listings.remove(listing);

  bool get hasListings => listings.isNotEmpty;
}