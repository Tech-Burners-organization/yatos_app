import 'package:get/get.dart';
import 'package:yatos/routes/app_routes.dart';

class WelcomeController extends GetxController {
  // কোনটা select হয়েছে: '' = কিছু না, 'user', বা 'owner'
  final selected = ''.obs;

  void chooseUser() {
    selected.value = 'user'; // বাটন নীল হবে
    _goNext('user');
  }

  void chooseOwner() {
    selected.value = 'owner'; // বাটন সোনালি হবে
    _goNext('owner');
  }

  // রঙ দেখানোর জন্য একটু থেমে তারপর onboarding এ যায়
  void _goNext(String role) {
    Future.delayed(const Duration(milliseconds: 300), () {
      Get.toNamed(AppRoutes.onboarding, arguments: role);
    });
  }
}