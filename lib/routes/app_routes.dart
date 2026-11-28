// ============================================================
//  app_routes.dart
//  সব screen এর route name এখানে string হিসেবে আছে
//  Developer এই নাম ব্যবহার করে Get.toNamed('/login') করবে
// ============================================================

class AppRoutes {
  AppRoutes._();

  // ─── Shared (দুই role এর আগে) ───────────────────────────
  static const splash        = '/splash';
  static const onboarding    = '/onboarding';
  static const welcome       = '/welcome'; // User / Owner choose screen

  // ─── Shared Authentication (user/owner দুজনেই) ──
  static const login          = '/login';
  static const createAccount  = '/create-account';
  static const forgotPassword = '/forgot-password';
  static const verifyCode     = '/verify-code';
  static const resetPassword  = '/reset-password';

  // ─── Shared Account Setup ─────────────────────────────────
  static const phoneVerify        = '/phone-verify';
  static const uploadDocuments    = '/upload-documents';
  static const notificationPermission = '/notification-permission';
  static const accountSetupDone   = '/account-setup-done';

  // Notifications ─────────────────────────────────
  static const notifications       = '/notifications';

  // ─── USER: Home ──────────────────────────────────────────
  static const userMain           = '/user/main';
  static const userHome            = '/user/home';

  // ─── USER: Explore / Search ──────────────────────────────
  static const userSearch          = '/user/search';
  static const userBoatListing     = '/user/boat-listing';

  // ─── USER: Booking Flow ──────────────────────────────────
  static const userBookingFlow     = '/user/booking-flow';
  static const userBookingDetails  = '/user/booking-details';
  static const userExtraServices   = '/user/extra-services';
  static const userAddCard         = '/user/add-card';
  static const userBookingConfirm  = '/user/booking-confirm';

  // ─── USER: My Bookings ───────────────────────────────────
  static const userMyBookings      = '/user/my-bookings';
  static const userBookingDetail   = '/user/booking-detail';

  // ─── USER: Chat ──────────────────────────────────────────
  static const userChatList        = '/user/chat-list';
  static const userChatDetail      = '/user/chat-detail';

  // ─── USER: Profile ───────────────────────────────────────
  static const userProfile             = '/user/profile';
  static const userAccountDetails      = '/user/account-details';
  static const userSaved               = '/user/saved';
  static const userMyDocuments         = '/user/my-documents';
  static const userChangePassword      = '/user/change-password';
  static const userPrivacyPolicy       = '/user/privacy-policy';
  static const userTerms               = '/user/terms';
  static const userDeleteAccount       = '/user/delete-account';

  // ─── OWNER: Home ─────────────────────────────────────────
  static const ownerMain           = '/owner/main';
  static const ownerHome           = '/owner/home';
  static const bookingSettings = '/booking-settings';
  static const addBoat             = '/add-boat';
  static const addAircraft         = '/add-aircraft';
  static const rentalInformation   = '/rental-information';
  static const boatLocation        = '/boat-location';

  // ─── OWNER: Listings ─────────────────────────────────────
  static const ownerMyListings         = '/owner/my-listings';
  static const ownerEditListing        = '/owner/edit-listing';
  static const ownerDeleteListing      = '/owner/delete-listing';

  // OWNER: Add Boat Flow (8.1)
  static const ownerBoatInfo           = '/owner/boat/info';
  static const ownerBoatLocation       = '/owner/boat/location';
  static const ownerBoatDocuments      = '/owner/boat/documents';
  static const ownerBoatEquipment      = '/owner/boat/equipment';
  static const ownerBoatCalendar       = '/owner/boat/calendar';
  static const ownerBoatPricing        = '/owner/boat/pricing';
  static const ownerBoatExperiences    = '/owner/boat/experiences';
  static const ownerBoatExtraServices  = '/owner/boat/extra-services';
  static const ownerBoatPhotos         = '/owner/boat/photos';
  static const ownerBoatConfirm        = '/owner/boat/confirm';

  // OWNER: Add Aircraft Flow (8.2)
  static const ownerAircraftInfo       = '/owner/aircraft/info';
  static const ownerAircraftLocation   = '/owner/aircraft/location';
  static const ownerAircraftDocuments  = '/owner/aircraft/documents';
  static const ownerAircraftCalendar   = '/owner/aircraft/calendar';
  static const ownerAircraftPricing    = '/owner/aircraft/pricing';
  static const ownerAircraftPhotos     = '/owner/aircraft/photos';
  static const ownerAircraftConfirm    = '/owner/aircraft/confirm';

  // ─── OWNER: Orders ───────────────────────────────────────
  static const ownerOrders         = '/owner/orders';

  // ─── OWNER: Chat ─────────────────────────────────────────
  static const ownerChatList       = '/owner/chat-list';
  static const ownerChatDetail     = '/owner/chat-detail';

  // ─── OWNER: Profile ──────────────────────────────────────
  static const ownerProfile            = '/owner/profile';
  static const ownerEarnings           = '/owner/earnings';
  static const ownerAccountDetails     = '/owner/account-details';
  static const ownerSafetyCompliance   = '/owner/safety-compliance';
  static const ownerMyReviews          = '/owner/my-reviews';
  static const ownerChangePassword     = '/owner/change-password';
  static const ownerPrivacyPolicy      = '/owner/privacy-policy';
  static const ownerTerms              = '/owner/terms';
  static const ownerDeleteAccount      = '/owner/delete-account';
}