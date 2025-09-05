// models/transaction_model.dart

class TransactionModel {
  String? transactionId;
  String name;
  final String time;
  final double amount;
  String? status; // pending, success, failed
  final double balanceAfter;
  final bool isCredit; // true = credit, false = debit

  TransactionModel({
    this.transactionId,
    required this.name,
    required this.time,
    this.status,
    required this.amount,
    required this.balanceAfter,
    required this.isCredit,
  });

  /// Convert object to Map (for Firestore)
  Map<String, dynamic> toMap() {
    return {
      "transactionId": transactionId,
      "name": name,
      "time": time,
      "status": status,
      "amount": amount,
      "balanceAfter": balanceAfter,
      "isCredit": isCredit,
    };
  }

  /// Create object from Map (from Firestore)
  factory TransactionModel.fromMap(Map<String, dynamic> map) {
    return TransactionModel(
      transactionId: map["transactionId"] ?? "",
      name: map["name"] ?? "",
      time: map["time"] ?? "",
      status: map["status"] ?? "Pending",
      amount: (map["amount"] as num?)?.toDouble() ?? 0.0,
      balanceAfter: (map["balanceAfter"] as num?)?.toDouble() ?? 0.0,
      isCredit: map["isCredit"] ?? false,
    );
  }
}

