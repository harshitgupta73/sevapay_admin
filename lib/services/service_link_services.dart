import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:sevapay_admin/model/cibil_link_model.dart';

import '../model/ServiceLinkModel.dart';

class ServiceLinkServices {
  final _firestore = FirebaseFirestore.instance;

  Future<void> addServiceLink(ServiceLinkModel serviceLink) async {
    final serviceId = await _firestore.collection('service_links').doc().id;
    serviceLink.id = serviceId;

    await _firestore
        .collection('service_links')
        .doc(serviceId)
        .set(serviceLink.toMap());
  }

  Future<void> updateServiceLink(ServiceLinkModel serviceLink) async {
    await _firestore
        .collection('service_links')
        .doc(serviceLink.id)
        .update(serviceLink.toMap());
  }

  Future<List<ServiceLinkModel>> getServiceLink() async {
    final snapshot = await _firestore.collection('service_links').get();

    if (snapshot.docs.isNotEmpty) {
      return snapshot.docs
          .map((doc) => ServiceLinkModel.fromMap(doc.data()))
          .toList();
    } else {
      return [];
    }
  }

  Future<void> addCibilLink(CibilLinkModel cibilLink) async {
    final cibilId = await _firestore.collection('cibil_links').doc().id;
    cibilLink.id = cibilId;
    await _firestore.collection('cibil_links').doc(cibilId).set(cibilLink.toMap());
  }

  Future<void> updateCibilLink(CibilLinkModel cibilLink) async {
    await _firestore.collection('cibil_links').doc(cibilLink.id).update(cibilLink.toMap());
  }

  Future<CibilLinkModel> getCibilLink() async {
    final snapshot = await _firestore.collection('cibil_links').get();
    if (snapshot.docs.isNotEmpty) {
      return CibilLinkModel.fromMap(snapshot.docs.first.data());
    } else {
      return CibilLinkModel(id: null, link: "");
    }
  }

}
