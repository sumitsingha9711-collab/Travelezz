import 'package:cloud_firestore/cloud_firestore.dart';

class BlockchainMirrorService {
  static final FirebaseFirestore _db = FirebaseFirestore.instance;

  static Future<void> mirrorRegistration({
    required String address,
    required String name,
    required String emergencyContact,
    required String txHash,
  }) async {
    await _db.collection('tourists').doc(address).set({
      'name': name,
      'emergencyContact': emergencyContact,
      'registeredAt': DateTime.now().millisecondsSinceEpoch,
      'lastTx': txHash,
    }, SetOptions(merge: true));
  }

  static Future<void> mirrorSOS({
    required String address,
    required String message,
    required String lat,
    required String lng,
    required String txHash,
  }) async {
    await _db.collection('sos').add({
      'address': address,
      'message': message,
      'lat': lat,
      'lng': lng,
      'txHash': txHash,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }
}

