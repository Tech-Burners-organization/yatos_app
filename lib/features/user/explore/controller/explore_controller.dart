import 'package:get/get.dart';
import 'package:yatos/features/user/explore/model/search_model.dart';

class ExploreController extends GetxController {
  final query = ''.obs;
  final results = <SearchResult>[].obs;

  // Demo data — পরে API দিয়ে replace হবে
  static const _allResults = [
    SearchResult(boldPart: 'Miami Beach', lightPart: ', USA'),
    SearchResult(boldPart: 'Miami Beach', lightPart: ' – South beach Florida'),
    SearchResult(boldPart: 'Miami Beach', lightPart: ', Queensland, Australia'),
    SearchResult(boldPart: 'Miami Beach', lightPart: ' convention centre'),
    SearchResult(boldPart: 'Miami', lightPart: ' Marina'),
    SearchResult(boldPart: 'Monaco', lightPart: ', France'),
    SearchResult(boldPart: 'Maldives', lightPart: ', Indian Ocean'),
    SearchResult(boldPart: 'Caribbean', lightPart: ' Sea'),
    SearchResult(boldPart: 'Bali', lightPart: ', Indonesia'),
    SearchResult(boldPart: 'Dubai', lightPart: ' Marina, UAE'),
  ];

  void onSearch(String value) {
    query.value = value;
    if (value.trim().isEmpty) {
      results.clear();
      return;
    }
    final q = value.toLowerCase();
    results.value = _allResults
        .where((r) =>
    r.boldPart.toLowerCase().contains(q) ||
        r.lightPart.toLowerCase().contains(q))
        .toList();
  }

  void clear() {
    query.value = '';
    results.clear();
  }
}