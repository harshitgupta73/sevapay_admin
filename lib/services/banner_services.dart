
import 'package:cloud_firestore/cloud_firestore.dart';
import '../model/banner_model.dart';

class BannerServices{

  final _firestore = FirebaseFirestore.instance;

  Future<void> addBanner(BannerModel banner) async{
    String bannerId = _firestore.collection('banner').doc().id;
    banner.id = bannerId;
    await _firestore.collection('banner').doc(bannerId).set(banner.toMap());
  }

  Future<void> deleteBanner(String bannerId) async{
    await _firestore.collection('banner').doc(bannerId).delete();
  }

  Future<List<BannerModel>> getAllBanners() async{
    final querySnapshot = await _firestore.collection('banner').get();
    return querySnapshot.docs.map((doc) => BannerModel.fromMap(doc.data())).toList();
  }

}