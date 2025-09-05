import 'transaction_model.dart';

class PendingWithdrawalModel {
  final String walletId;
  final String userId;
  final TransactionModel transaction;

  PendingWithdrawalModel({
    required this.walletId,
    required this.userId,
    required this.transaction,
  });

  factory PendingWithdrawalModel.fromMap(Map<String, dynamic> map) {
    return PendingWithdrawalModel(
      walletId: map['walletId'],
      userId: map['userId'],
      transaction: TransactionModel.fromMap(map['transaction']),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'walletId': walletId,
      'userId': userId,
      'transaction': transaction.toMap(),
    };
  }
}
