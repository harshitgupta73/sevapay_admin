import 'package:cloud_firestore/cloud_firestore.dart';

import '../model/app_user.dart';

class UserServices{
  final _db = FirebaseFirestore.instance;

  /// Get all users
  Future<List<AppUser>> getAllUsers() async {
    final snapshot = await _db.collection("users").get();
    return snapshot.docs
        .map((doc) => AppUser.fromMap(doc.data()))
        .toList();
  }

  /// Get specific user by id
  Future<AppUser?> getUserById(String userId) async {
    final doc = await _db.collection("users").doc(userId).get();
    if (!doc.exists) return null;
    return AppUser.fromMap(doc.data()!);
  }
}