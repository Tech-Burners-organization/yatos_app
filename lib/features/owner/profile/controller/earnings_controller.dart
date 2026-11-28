import 'package:get/get.dart';
import 'package:yatos/features/owner/profile/model/earnings_model.dart';

class EarningsController extends GetxController {
  // ───── মূল Earnings screen এর নমুনা data ─────
  final personalBalance = '\$3090.82';

  final earningThisMonthLabel = 'Earning in May';
  final earningThisMonth = '\$1360.82';

  final activeOrders = '10 (\$840)';

  final earningToDate = '\$1540.00';
  final withdrawnToDate = '\$2110.00';

  // ───── Earnings to date তালিকা (নমুনা) ─────
  final earnings = const [
    EarningEntry(name: 'Jackson graham', bookingId: '#ABC123455678', date: '12 June, 2025', amount: '\$360', type: 'boat'),
    EarningEntry(name: 'Jenny Wilson', bookingId: '#ABC123455678', date: '08 June, 2025', amount: '\$1120', type: 'air'),
    EarningEntry(name: 'Jane Cooper', bookingId: '#ABC123455678', date: '06 June, 2025', amount: '\$450', type: 'boat'),
    EarningEntry(name: 'Darrell Steward', bookingId: '#ABC123455678', date: '02 June, 2025', amount: '\$580', type: 'boat'),
    EarningEntry(name: 'Darlene Robertson', bookingId: '#ABC123455678', date: '28 May, 2025', amount: '\$670', type: 'air'),
    EarningEntry(name: 'Wade Warren', bookingId: '#ABC123455678', date: '25 May, 2025', amount: '\$1250', type: 'boat'),
    EarningEntry(name: 'Theresa Webb', bookingId: '#ABC123455678', date: '22 May, 2025', amount: '\$1110', type: 'air'),
  ];

  // ───── Withdrawn to date তালিকা (নমুনা) ─────
  final withdrawals = const [
    WithdrawEntry(date: '12 June, 2025', amount: '\$1000', type: 'boat'),
    WithdrawEntry(date: '25 May, 2025', amount: '\$2000', type: 'air'),
    WithdrawEntry(date: '15 May, 2025', amount: '\$1500', type: 'boat'),
    WithdrawEntry(date: '01 May, 2025', amount: '\$800', type: 'boat'),
    WithdrawEntry(date: '28 April, 2025', amount: '\$600', type: 'air'),
    WithdrawEntry(date: '25 April, 2025', amount: '\$1250', type: 'boat'),
    WithdrawEntry(date: '24 May, 2025', amount: '\$1110', type: 'air'),
    WithdrawEntry(date: '25 May, 2025', amount: '\$1250', type: 'boat'),
  ];

  void onWithdraw() {
    Get.snackbar('Withdraw', 'Withdraw flow coming soon.');
  }
}