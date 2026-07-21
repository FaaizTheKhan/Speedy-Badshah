class WalletTransaction {
  final String id;
  final String captainId;
  final double amount;
  final String type; // 'earning', 'commission_deduction', 'topup'
  final DateTime timestamp;
  final String? orderId;

  WalletTransaction({
    required this.id,
    required this.captainId,
    required this.amount,
    required this.type,
    required this.timestamp,
    this.orderId,
  });

  factory WalletTransaction.fromJson(Map<String, dynamic> json) {
    return WalletTransaction(
      id: json['id'] as String,
      captainId: json['captainId'] as String,
      amount: (json['amount'] as num).toDouble(),
      type: json['type'] as String,
      timestamp: DateTime.parse(json['timestamp'] as String),
      orderId: json['orderId'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'captainId': captainId,
      'amount': amount,
      'type': type,
      'timestamp': timestamp.toIso8601String(),
      'orderId': orderId,
    };
  }
}
