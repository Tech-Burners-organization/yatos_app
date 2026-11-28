import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:yatos/config/images_url.dart';
import 'package:yatos/features/owner/orders/model/booking.dart';

class OrdersController extends GetxController {
  // 0 = Active, 1 = Past
  final tabIndex = 0.obs;
  void changeTab(int i) => tabIndex.value = i;

  // ───── নমুনা booking (backend নেই, তাই আপাতত এগুলো দেখাবে) ─────
  final all = <Booking>[
    Booking(
      boatTitle: 'A Yacht Boat - Sunseeker Predator 74 XPS',
      boatImage: ImagesLink.yachtSample,
      boatType: 'Yacht',
      guestName: 'Jackson graham',
      guestImage: ImagesLink.userSample,
      bookingDate: '12 June, 2025',
      arrivalTime: '09:30 AM',
      bookingId: '#ABC123455678',
      passengers: 4,
      rentalType: 'Self-Pilot',
      status: BookingStatus.newRequest,
      isPerSeat: true,
      boatCapacity: 14,
      bookedSeats: 6,
    ),
    Booking(
      boatTitle: 'A Yacht Boat - Sunseeker Predator 74 XPS',
      boatImage: ImagesLink.yachtSample,
      boatType: 'Yacht',
      guestName: 'Jackson graham',
      guestImage: ImagesLink.userSample,
      bookingDate: '12 June, 2025',
      arrivalTime: '09:30 AM',
      bookingId: '#ABC123455678',
      passengers: 4,
      rentalType: 'Self-Pilot',
      status: BookingStatus.upcoming,
    ),
    Booking(
      boatTitle: 'A Yacht Boat - Sunseeker Predator 74 XPS',
      boatImage: ImagesLink.yachtSample,
      boatType: 'Yacht',
      guestName: 'Jackson graham',
      guestImage: ImagesLink.userSample,
      bookingDate: '12 June, 2025',
      arrivalTime: '09:30 AM',
      bookingId: '#ABC123455678',
      passengers: 4,
      rentalType: 'Self-Pilot',
      status: BookingStatus.picked,
    ),
    Booking(
      boatTitle: 'A Yacht Boat - Sunseeker Predator 74 XPS',
      boatImage: ImagesLink.yachtSample,
      boatType: 'Yacht',
      guestName: 'Jackson graham',
      guestImage: ImagesLink.userSample,
      bookingDate: '12 June, 2025',
      arrivalTime: '09:30 AM',
      bookingId: '#ABC123455678',
      passengers: 4,
      rentalType: 'Self-Pilot',
      status: BookingStatus.completed,
    ),
    Booking(
      boatTitle: 'A Yacht Boat - Sunseeker Predator 74 XPS',
      boatImage: ImagesLink.yachtSample,
      boatType: 'Yacht',
      guestName: 'Jackson graham',
      guestImage: ImagesLink.userSample,
      bookingDate: '12 June, 2025',
      arrivalTime: '09:30 AM',
      bookingId: '#ABC123455678',
      passengers: 4,
      rentalType: 'Self-Pilot',
      status: BookingStatus.cancelled,
    ),
  ].obs;

  // চলমান booking
  List<Booking> get active => all.where((b) => b.isActive).toList();
  // শেষ হওয়া booking
  List<Booking> get past => all.where((b) => !b.isActive).toList();

  // status অনুযায়ী ব্যাজের রঙ (লেখা + হালকা background)
  Color statusColor(BookingStatus s) {
    switch (s) {
      case BookingStatus.newRequest:
        return const Color(0xFFD16852);
      case BookingStatus.upcoming:
        return const Color(0xFFB48B2A);
      case BookingStatus.picked:
        return const Color(0xFF0F1C2E);
      case BookingStatus.dropped:
        return const Color(0xFF564BD0);
      case BookingStatus.completed:
        return const Color(0xFF12A01B);
      case BookingStatus.cancelled:
        return const Color(0xFFD16852);
      case BookingStatus.rejected:
        return const Color(0xFF6F6F6F);
    }
  }

  // ───── booking এর status বদলানোর কাজ ─────
  void _setStatus(Booking b, BookingStatus s) {
    b.status = s;
    all.refresh();
  }

  void accept(Booking b) => _setStatus(b, BookingStatus.upcoming);
  void reject(Booking b, {String? reason}) {
    b.rejectReason = reason ?? '';
    _setStatus(b, BookingStatus.rejected);
  }
  void markPicked(Booking b) => _setStatus(b, BookingStatus.picked);
  void markDropped(Booking b) => _setStatus(b, BookingStatus.dropped);
  void complete(Booking b) => _setStatus(b, BookingStatus.completed);
}