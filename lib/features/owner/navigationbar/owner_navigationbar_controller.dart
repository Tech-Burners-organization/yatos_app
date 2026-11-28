import 'package:get/get.dart';

class OwnerNavigationbarController extends GetxController {

  final currentIndex = 0.obs;

  void changeTab(int index) => currentIndex.value = index;
}