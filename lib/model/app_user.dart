import 'dart:convert';

class AppUser {
  final String id; // Firebase UID
  final String email;
  final String displayName;
  final String contactNo;
  final String? profileImageUrl;
  final String? address;
  final String? accountNo;
  final String? ifsc;
  final String? bankName;
  final String? branchName;
  final String? aadhaarNo;
  final String? panNo;
  final DateTime createdAt;
  final DateTime updatedAt;

  const AppUser({
    required this.id,
    required this.email,
    required this.displayName,
    required this.contactNo,
    this.profileImageUrl,
    this.address,
    this.accountNo,
    this.ifsc,
    this.bankName,
    this.branchName,
    this.aadhaarNo,
    this.panNo,
    required this.createdAt,
    required this.updatedAt,
  });

  AppUser copyWith({
    String? id,
    String? email,
    String? displayName,
    String? contactNo,
    String? profileImageUrl,
    String? address,
    String? accountNo,
    String? ifsc,
    String? bankName,
    String? branchName,
    String? aadhaarNo,
    String? panNo,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return AppUser(
      id: id ?? this.id,
      email: email ?? this.email,
      displayName: displayName ?? this.displayName,
      contactNo: contactNo ?? this.contactNo,
      profileImageUrl: profileImageUrl ?? this.profileImageUrl,
      address: address ?? this.address,
      accountNo: accountNo ?? this.accountNo,
      ifsc: ifsc ?? this.ifsc,
      bankName: bankName ?? this.bankName,
      branchName: branchName ?? this.branchName,
      aadhaarNo: accountNo ?? this.aadhaarNo,
      panNo: panNo ?? this.panNo,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  Map<String, dynamic> toMap() => {
    'id': id,
    'email': email,
    'displayName': displayName,
    'contactNo': contactNo,
    'profileImageUrl': profileImageUrl,
    'address': address,
    'accountNo': accountNo,
    'ifsc': ifsc,
    'bankName': bankName,
    'branchName': branchName,
    'aadhaarNo': aadhaarNo,
    'panNo': panNo,
    'createdAt': createdAt.toIso8601String(),
    'updatedAt': updatedAt.toIso8601String(),
  };

  factory AppUser.fromMap(Map<String, dynamic> map) => AppUser(
    id: map['id'] as String,
    email: map['email'] as String,
    displayName: map['displayName'] as String,
    contactNo: map['contactNo'] as String,
    profileImageUrl: map['profileImageUrl'] as String?,
    address: map['address'] as String?,
    accountNo: map['accountNo'] as String?,
    ifsc: map['ifsc'] as String?,
    bankName: map['bankName'] as String?,
    branchName: map['branchName'] as String?,
    aadhaarNo: map['aadhaarNo'] as String?,
    panNo: map['panNo'] as String?,
    createdAt: DateTime.parse(map['createdAt'] as String),
    updatedAt: DateTime.parse(map['updatedAt'] as String),
  );

  String toJson() => json.encode(toMap());
  factory AppUser.fromJson(String source) => AppUser.fromMap(json.decode(source) as Map<String, dynamic>);
}