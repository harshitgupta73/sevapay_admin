import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:sevapay_admin/model/announcement_model.dart';

// class AnnouncementServices{
//   final _firestore = FirebaseFirestore.instance;
//
//   Future<void> addAnnouncement(AnnouncementModel announcement) async {
//     String announcementId = _firestore.collection('announcement').doc().id;
//     announcement.id = announcementId;
//     await _firestore.collection('announcement').doc(announcementId).set({
//       ...announcement.toMap(),
//       "createdAt": FieldValue.serverTimestamp(),
//     });
//   }
//
//   Future<AnnouncementModel?> getLatestAnnouncement() async {
//     final snapshot = await _firestore
//         .collection('announcement')
//         .orderBy("createdAt", descending: true)
//         .limit(1)
//         .get();
//
//     if (snapshot.docs.isNotEmpty) {
//       return AnnouncementModel.fromMap(snapshot.docs.first.data());
//     }
//     return null;
//   }
//
//   Future<List<AnnouncementModel>> getAllAnnouncements() async {
//     final snapshot = await _firestore
//         .collection('announcement')
//         .orderBy("createdAt", descending: true)
//         .get();
//
//     return snapshot.docs
//         .map((doc) => AnnouncementModel.fromMap(doc.data()))
//         .toList();
//   }
//
//   Future<void> deleteAnnouncement(String announcementId) async{
//     await _firestore.collection('announcement').doc(announcementId).delete();
//   }
//
//   Future<void> updateAnnouncement(AnnouncementModel announcement) async {
//     await _firestore.collection('announcement').doc(announcement.id).update({
//       ...announcement.toMap(),
//       "updatedAt": FieldValue.serverTimestamp(),
//     });
//   }
//
// }

class AnnouncementServices {
  final _firestore = FirebaseFirestore.instance;

  /// Add or update announcement by category
  Future<void> upsertAnnouncement(AnnouncementModel announcement) async {
    final docRef = _firestore.collection('announcement').doc(announcement.category);

    await docRef.set({
      ...announcement.toMap(),
      "createdAt": FieldValue.serverTimestamp(),
      "updatedAt": FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));
  }

  /// Get announcement by category
  Future<AnnouncementModel?> getAnnouncementByCategory(String category) async {
    final doc = await _firestore.collection('announcement').doc(category).get();
    if (doc.exists) {
      return AnnouncementModel.fromMap(doc.data()!);
    }
    return null;
  }

  /// Get all announcements
  Future<List<AnnouncementModel>> getAllAnnouncements() async {
    final snapshot = await _firestore
        .collection('announcement')
        .orderBy("createdAt", descending: true)
        .get();

    return snapshot.docs.map((doc) => AnnouncementModel.fromMap(doc.data())).toList();
  }
}
