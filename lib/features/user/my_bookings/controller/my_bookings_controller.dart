import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:yatos/config/images_url.dart';
import 'package:yatos/features/user/my_bookings/model/user_booking.dart';

class MyBookingsController extends GetxController {
  // 0 = Active, 1 = Past
  final tabIndex = 0.obs;
  void changeTab(int i) => tabIndex.value = i;

  final all = <UserBooking>[
    UserBooking(
      boatTitle: 'A Yacht Boat - Sunseeker Predator 74 XPS',
      boatImage: ImagesLink.yachtSample,
      boatType: 'Yacht',
      ownerName: 'Ralph Edwards',
      ownerImage: ImagesLink.userSample,
      ownerRole: 'Boat Owner · Licensed',
      bookingDate: '12 June, 2025',
      arrivalTime: '09:30 AM',
      bookingId: '#ABC123455678',
      passengers: 4,
      rentalType: 'Self-Pilot',
      status: UserBookingStatus.pending,
    ),
    UserBooking(
      boatTitle: 'A Yacht Boat - Sunseeker Predator 74 XPS',
      boatImage: ImagesLink.yachtSample,
      boatType: 'Yacht',
      ownerName: 'Ralph Edwards',
      ownerImage: ImagesLink.userSample,
      ownerRole: 'Boat Owner · Licensed',
      bookingDate: '12 June, 2025',
      arrivalTime: '09:30 AM',
      bookingId: '#ABC123455678',
      passengers: 4,
      rentalType: 'Self-Pilot',
      status: UserBookingStatus.upcoming,
    ),
    UserBooking(
      boatTitle: 'A Yacht Boat - Sunseeker Predator 74 XPS',
      boatImage: ImagesLink.yachtSample,
      boatType: 'Yacht',
      ownerName: 'Ralph Edwards',
      ownerImage: ImagesLink.userSample,
      ownerRole: 'Boat Owner · Licensed',
      bookingDate: '12 June, 2025',
      arrivalTime: '09:30 AM',
      bookingId: '#ABC123455678',
      passengers: 4,
      rentalType: 'Self-Pilot',
      status: UserBookingStatus.picked,
    ),
    UserBooking(
      boatTitle: 'A Yacht Boat - Sunseeker Predator 74 XPS',
      boatImage: ImagesLink.yachtSample,
      boatType: 'Yacht',
      ownerName: 'Ralph Edwards',
      ownerImage: ImagesLink.userSample,
      ownerRole: 'Boat Owner · Licensed',
      bookingDate: '12 June, 2025',
      arrivalTime: '09:30 AM',
      bookingId: '#ABC123455678',
      passengers: 4,
      rentalType: 'Self-Pilot',
      status: UserBookingStatus.completed,
    ),
    UserBooking(
      boatTitle: 'A Yacht Boat - Sunseeker Predator 74 XPS',
      boatImage: ImagesLink.yachtSample,
      boatType: 'Yacht',
      ownerName: 'Ralph Edwards',
      ownerImage: ImagesLink.userSample,
      ownerRole: 'Boat Owner · Licensed',
      bookingDate: '12 June, 2025',
      arrivalTime: '09:30 AM',
      bookingId: '#ABC123455678',
      passengers: 4,
      rentalType: 'Self-Pilot',
      status: UserBookingStatus.cancelled,
    ),
  ].obs;

  List<UserBooking> get active => all.where((b) => b.isActive).toList();
  List<UserBooking> get past => all.where((b) => !b.isActive).toList();

  // status অনুযায়ী badge color
  Color statusColor(UserBookingStatus s) {
    switch (s) {
      case UserBookingStatus.pending:
        return const Color(0xFFD16852);
      case UserBookingStatus.upcoming:
        return const Color(0xFFB48B2A);
      case UserBookingStatus.picked:
        return const Color(0xFF0F1C2E);
      case UserBookingStatus.dropped:
        return const Color(0xFF564BD0);
      case UserBookingStatus.completed:
        return const Color(0xFF12A01B);
      case UserBookingStatus.cancelled:
        return const Color(0xFFD16852);
    }
  }

  void cancel(UserBooking b, {String? reason}) {
    b.status = UserBookingStatus.cancelled;
    all.refresh();
  }

  void markDropped(UserBooking b) {
    b.status = UserBookingStatus.dropped;
    all.refresh();
  }

  void complete(UserBooking b) {
    b.status = UserBookingStatus.completed;
    all.refresh();
  }
}