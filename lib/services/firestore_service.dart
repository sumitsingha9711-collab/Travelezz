import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // Create or update tourist profile
  Future<void> upsertTouristProfile({
    required String uid,
    required String fullName,
    required String phone,
    required List<Map<String, dynamic>> emergencyContacts,
    required String digitalId,
  }) async {
    await _db.collection('tourists').doc(uid).set({
      'fullName': fullName,
      'phone': phone,
      'emergencyContacts': emergencyContacts,
      'digitalId': digitalId,
      'updatedAt': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));
  }

  // Fetch tourist profile
  Future<DocumentSnapshot<Map<String, dynamic>>> getTouristProfile(String uid) {
    return _db.collection('tourists').doc(uid).get();
  }
}
