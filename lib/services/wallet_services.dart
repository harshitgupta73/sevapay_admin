import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:sevapay_admin/model/wallet_model.dart';

class WalletServices{

  final _firestore = FirebaseFirestore.instance;

  Future<List<Wallet>> getAllWallets() async {
    return _firestore.collection('wallet').get().then((querySnapshot) {
      return querySnapshot.docs.map((doc) {
        return Wallet.fromMap(doc.data());
      }).toList();
    });
  }

  Future<Wallet> getWalletById(String walletId) async {
    return _firestore.collection('wallet').doc(walletId).get().then((doc) {
      return Wallet.fromMap(doc.data()!);
    });
  }

}