class ApprovedWithdrawalRequestModel {
  final String userId;
  final String transactionId;
  final double amount;
  final String approvedAt;

  ApprovedWithdrawalRequestModel({
    required this.userId,
    required this.transactionId,
    required this.amount,
    required this.approvedAt,
  });

  Map<String, dynamic> toMap() => {
    "userId": userId,
    "transactionId": transactionId,
    "amount": amount,
    "approvedAt": approvedAt,
  };

  factory ApprovedWithdrawalRequestModel.fromMap(Map<String, dynamic> map) {

    return ApprovedWithdrawalRequestModel(
      userId: map["userId"],
      transactionId: map["transactionId"],
      amount: map["amount"],
      approvedAt: map["approvedAt"],
    );
  }
}

class RejectedWithdrawalRequestModel {
  final String userId;
  final String transactionId;
  final double amount;
  final String rejectedAt;
  final String reason; // optional

  RejectedWithdrawalRequestModel({
    required this.userId,
    required this.transactionId,
    required this.amount,
    required this.rejectedAt,
    this.reason = "Not specified",
  });

  Map<String, dynamic> toMap() => {
    "userId": userId,
    "transactionId": transactionId,
    "amount": amount,
    "rejectedAt": rejectedAt,
    "reason": reason,
  };

  factory RejectedWithdrawalRequestModel.fromMap(Map<String, dynamic> map) {
    return RejectedWithdrawalRequestModel(
      userId: map["userId"],
      transactionId: map["transactionId"],
      amount: map["amount"],
      rejectedAt: map["rejectedAt"],
      reason: map["reason"],
    );
  }
}
