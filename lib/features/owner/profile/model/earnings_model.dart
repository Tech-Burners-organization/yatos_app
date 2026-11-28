// Earnings to date তালিকার একটা আইটেম (কার কাছ থেকে কত আয়)
class EarningEntry {
  final String name;       // "Jackson graham"
  final String bookingId;  // "#ABC123455678"
  final String date;       // "12 June, 2025"
  final String amount;     // "$360"
  final String type;       // 'boat' বা 'air' — All/Boat/Air ট্যাবে ভাগ করতে
  const EarningEntry({
    required this.name,
    required this.bookingId,
    required this.date,
    required this.amount,
    required this.type,
  });
}

// Withdrawn to date তালিকার একটা আইটেম
class WithdrawEntry {
  final String date;    // "12 June, 2025"
  final String amount;  // "$1000"
  final String type;    // 'boat' বা 'air'
  const WithdrawEntry({
    required this.date,
    required this.amount,
    required this.type,
  });
}