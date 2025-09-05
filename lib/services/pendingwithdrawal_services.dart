import 'package:cloud_firestore/cloud_firestore.dart';

import '../model/approved_model.dart';
import '../model/pending_withdrwal_model.dart';

class PendingWithdrawalServices {
  final _firestore = FirebaseFirestore.instance;

  Future<void> approveWithdrawal(PendingWithdrawalModel request) async {
    final walletRef = _firestore.collection("wallet").doc(request.userId);

    await _firestore.runTransaction((txn) async {
      final snap = await txn.get(walletRef);
      if (!snap.exists) throw Exception("Wallet not found");

      final data = snap.data()!;
      final List transactions = data["transactions"] ?? [];

      final index = transactions.indexWhere(
        (t) => t["transactionId"] == request.transaction.transactionId,
      );

      if (index == -1) throw Exception("Transaction not found");

      // Update transaction
      transactions[index]["status"] = "success";
      transactions[index]["time"] = DateTime.now().toIso8601String();

      txn.update(walletRef, {
        "transactions": transactions,
        "updatedAt": DateTime.now().toIso8601String(),
      });
    });

    // Save to approved collection
    final approved = ApprovedWithdrawalRequestModel(
      userId: request.userId,
      transactionId: request.transaction.transactionId!,
      amount: request.transaction.amount,
      approvedAt: DateTime.now().toIso8601String(),
    );

    await _firestore
        .collection("approved_withdrawals")
        .doc(request.transaction.transactionId)
        .set(approved.toMap());
  }

  Future<void> rejectWithdrawal(PendingWithdrawalModel request) async {
    final walletRef = _firestore.collection("wallet").doc(request.userId);

    await _firestore.runTransaction((txn) async {
      final snap = await txn.get(walletRef);
      if (!snap.exists) throw Exception("Wallet not found");

      final data = snap.data()!;
      final List transactions = data["transactions"] ?? [];
      final currentBalance = (data["balance"] ?? 0).toDouble();

      final index = transactions.indexWhere(
        (t) => t["transactionId"] == request.transaction.transactionId,
      );

      if (index == -1) throw Exception("Transaction not found");

      // Update transaction
      transactions[index]["status"] = "rejected";
      transactions[index]["time"] = DateTime.now().toIso8601String();

      // Refund balance
      final refund = request.transaction.amount;

      txn.update(walletRef, {
        "transactions": transactions,
        "balance": currentBalance + refund,
        "updatedAt": DateTime.now().toIso8601String(),
      });
    });

    // Save to rejected collection
    final rejected = RejectedWithdrawalRequestModel(
      userId: request.userId,
      transactionId: request.transaction.transactionId!,
      amount: request.transaction.amount,
      rejectedAt: DateTime.now().toIso8601String(),
    );

    await _firestore
        .collection("rejected_withdrawals")
        .doc(request.transaction.transactionId)
        .set(rejected.toMap());
  }

  Future<List<ApprovedWithdrawalRequestModel>> getApprovedWithdrawals() async {
    final snapshot = await _firestore
        .collection("approved_withdrawals")
        .orderBy("approvedAt", descending: true)
        .get();
    return snapshot.docs
        .map((doc) => ApprovedWithdrawalRequestModel.fromMap(doc.data()))
        .toList();
  }

  Future<List<RejectedWithdrawalRequestModel>> getRejectedWithdrawals() async {
    final snapshot = await _firestore
        .collection("rejected_withdrawals")
        .orderBy("rejectedAt", descending: true)
        .get();

    return snapshot.docs
        .map((doc) => RejectedWithdrawalRequestModel.fromMap(doc.data()))
        .toList();
  }
}
