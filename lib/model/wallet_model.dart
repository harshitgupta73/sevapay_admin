

import 'package:sevapay_admin/model/transaction_model.dart';

class Wallet {
  final String walletId;
  final double balance;
  final List<TransactionModel>? transactions; // Could be a list of transaction objects
  final DateTime createdAt;
  final DateTime updatedAt;

  Wallet({
    required this.walletId,
    required this.balance,
    this.transactions,
    required this.createdAt,
    required this.updatedAt,
  });

  Map<String, dynamic> toMap() => {
    'walletId': walletId,
    'balance': balance,
    'transactions': transactions?.map((t) => t.toMap()).toList(),
    'createdAt': createdAt.toIso8601String(),
    'updatedAt': updatedAt.toIso8601String(),
  };

  factory Wallet.fromMap(Map<String, dynamic> map) => Wallet(
    walletId: map['walletId'] ?? '',
    balance: (map['balance'] ?? 0).toDouble(),
    transactions: (map['transactions'] != null)
        ? List<TransactionModel>.from(
      (map['transactions'] as List).map(
            (x) => TransactionModel.fromMap(x as Map<String, dynamic>),
      ),
    )
        : [],
    createdAt: DateTime.parse(map['createdAt']),
    updatedAt: DateTime.parse(map['updatedAt']),
  );
}
