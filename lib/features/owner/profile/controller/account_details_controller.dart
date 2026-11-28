import 'package:get/get.dart';
import 'package:yatos/features/owner/profile/view/account_documents_screen.dart';
import 'package:yatos/features/owner/profile/view/edit_profile_screen.dart';

class AccountDetailsController extends GetxController {
  // ───── Edit Profile এ যাওয়া ─────
  void onEditProfile() {
    Get.to(() => const EditProfileScreen());
  }

  // ───── Document screen এ যাওয়া ─────
  void onDocument() {
   Get.to(() => const AccountDocumentsScreen());
  }
}