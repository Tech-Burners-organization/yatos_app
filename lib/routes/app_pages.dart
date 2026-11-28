// ============================================================
//  app_pages.dart
//  প্রতিটা route এর সাথে কোন screen দেখাবে সেটা এখানে map করা
//  GetX এর GetPage ব্যবহার করা হয়েছে
//  Binding = ওই screen এর controller কে GetX এ register করে
// ============================================================
import 'package:get/get.dart';
import 'package:yatos/features/owner/listings/view/boat_location_screen.dart';
import 'package:yatos/features/owner/listings/view/rental_information_screen.dart';
import 'package:yatos/features/owner/profile/controller/my_reviews_controller.dart';

// Shared
import 'package:yatos/features/splash_screen/splash_controller.dart';
import 'package:yatos/features/splash_screen/splash_screen.dart';
import 'package:yatos/features/user/navigationbar/user_navigationbar_screen.dart';
import 'package:yatos/features/user/profile/view/my_documents_screen.dart';
import 'package:yatos/features/welcome_screen/welcome_controller.dart';
import 'package:yatos/features/welcome_screen/welcome_screen.dart';
import 'package:yatos/features/onboarding/onboarding_controller.dart';
import 'package:yatos/features/onboarding/onboarding_screen.dart';
//Authentication
import 'package:yatos/features/authentication/view/forgot_password_screen.dart';
import 'package:yatos/features/authentication/view/login_screen.dart';
import 'package:yatos/features/authentication/view/verify_code_screen.dart';
import 'package:yatos/features/authentication/view/reset_password_screen.dart';
import 'package:yatos/features/authentication/view/create_account_screen.dart';
//Account Setup
import 'package:yatos/features/account_setup/view/account_setup_complete_screen.dart';
import 'package:yatos/features/account_setup/view/notification_permission_screen.dart';
import 'package:yatos/features/account_setup/view/phone_verify_screen.dart';
import 'package:yatos/features/account_setup/view/upload_documents_screen.dart';

// Notifications
import 'package:yatos/features/notifications/controller/notification_controller.dart';
import 'package:yatos/features/notifications/view/notification_screen.dart';

// USER — Home
import 'package:yatos/features/owner/listings/view/add_boat_screen.dart';
import 'package:yatos/features/owner/navigationbar/owner_navigationbar_screen.dart';


// OWNER — Profile
import '../features/owner/profile/view/account_details_screen.dart'
as owner_account;
import '../features/owner/profile/view/my_reviews_screen.dart';
import 'package:yatos/features/owner/listings/view/booking_settings_screen.dart';
import '../features/owner/profile/controller/owner_profile_controller.dart';

import 'app_routes.dart';

class AppPages {
  AppPages._();

  // অ্যাপ চালু হলে প্রথমে এই screen দেখাবে
  static const initial = AppRoutes.splash;

  static final pages = [

    // ════════════════════════════════════════
    //  SHARED SCREENS
    // ════════════════════════════════════════
    GetPage(name: AppRoutes.splash, page: () => const SplashScreen(), binding: BindingsBuilder(() => Get.lazyPut(() => SplashController())),),
    GetPage(name: AppRoutes.onboarding, page: () => const OnboardingScreen(), binding: BindingsBuilder(() => Get.lazyPut(() => OnboardingController())),),
    GetPage(name: AppRoutes.welcome, page: () => const WelcomeScreen(), binding: BindingsBuilder(() => Get.lazyPut(() => WelcomeController())),),

    // ─── Shared Authentication ───
    GetPage(name: AppRoutes.login, page: () => const LoginScreen(),),
    GetPage(name: AppRoutes.createAccount, page: () => const CreateAccountScreen(),),
    GetPage(name: AppRoutes.forgotPassword, page: () => const ForgotPasswordScreen(),),
    GetPage(name: AppRoutes.verifyCode, page: () => const VerifyCodeScreen(),),
    GetPage(name: AppRoutes.resetPassword, page: () => const ResetPasswordScreen(),),

    // ─── Shared Account Setup ───
    GetPage(name: AppRoutes.phoneVerify, page: () => const PhoneVerifyScreen(),),
    GetPage(name: AppRoutes.uploadDocuments, page: () => const UploadDocumentsScreen(),),
    GetPage(name: AppRoutes.notificationPermission, page: () => const NotificationPermissionScreen(),),
    GetPage(name: AppRoutes.accountSetupDone, page: () => const AccountSetupCompleteScreen(),),

    // ════════════════════════════════════════
    //  Notifications
    // ════════════════════════════════════════
    GetPage(name: AppRoutes.notifications, page: () => const NotificationScreen(), binding: BindingsBuilder(() => Get.lazyPut(() => NotificationController())),),

    // ════════════════════════════════════════
    //  USER — Home
    // ════════════════════════════════════════
    GetPage(name: AppRoutes.userMain, page: () => const UserNavigationBarScreen(),),

    // ════════════════════════════════════════
    //  USER — Profile
    // ════════════════════════════════════════
    GetPage(name: AppRoutes.userMyDocuments, page: () => const MyDocumentsScreen(),),

    // ════════════════════════════════════════
    //  OWNER — Home
    // ════════════════════════════════════════
    GetPage(name: AppRoutes.ownerMain, page: () => const OwnerNavigationBarScreen(),),
    GetPage(name: AppRoutes.bookingSettings, page: () => const BookingSettingsScreen(),),
    GetPage(name: AppRoutes.addBoat, page: () => const AddBoatScreen(),),
    GetPage(name: AppRoutes.addAircraft, page: () => const AddBoatScreen(),),
    GetPage(name: AppRoutes.rentalInformation, page: () => const RentalInformationScreen(),),
    GetPage(name: AppRoutes.boatLocation, page: () => const BoatLocationScreen(),),

    // ════════════════════════════════════════
    //  OWNER — Listings
    // ════════════════════════════════════════

    // ════════════════════════════════════════
    //  OWNER — Orders
    // ════════════════════════════════════════


    // ════════════════════════════════════════
    //  OWNER — Chat
    // ════════════════════════════════════════


    // ════════════════════════════════════════
    //  OWNER — Profile
    // ════════════════════════════════════════
    GetPage(name: AppRoutes.ownerAccountDetails, page: () => const owner_account.AccountDetailsScreen(), binding: BindingsBuilder(() => Get.lazyPut(() => OwnerProfileController())),),
    GetPage(name: AppRoutes.ownerMyReviews, page: () => const MyReviewsScreen(), binding: BindingsBuilder(() => Get.lazyPut(() => MyReviewsController())),),
  ];
}
