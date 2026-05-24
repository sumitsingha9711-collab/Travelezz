import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:geolocator/geolocator.dart';

class FirebaseService {
  static final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  static final FirebaseAuth _auth = FirebaseAuth.instance;

  // Save tourist registration data
  static Future<void> saveTouristData(Map<String, dynamic> touristData) async {
    try {
      final User? user = _auth.currentUser;
      if (user != null) {
        await _firestore.collection('tourists').doc(user.uid).set(touristData);
      }
    } catch (e) {
      print('Error saving tourist data: $e');
      rethrow;
    }
  }

  // Get tourist data
  static Future<Map<String, dynamic>?> getTouristData() async {
    try {
      final User? user = _auth.currentUser;
      if (user != null) {
        final doc = await _firestore.collection('tourists').doc(user.uid).get();

        if (doc.exists) {
          return doc.data();
        }
      }
      return null;
    } catch (e) {
      print('Error getting tourist data: $e');
      return null;
    }
  }

  // Save location tracking data
  static Future<void> saveLocationData(Position position, String status) async {
    try {
      final User? user = _auth.currentUser;
      if (user != null) {
        final locationData = {
          'userId': user.uid,
          'latitude': position.latitude,
          'longitude': position.longitude,
          'accuracy': position.accuracy,
          'altitude': position.altitude,
          'speed': position.speed,
          'heading': position.heading,
          'status': status,
          'timestamp': FieldValue.serverTimestamp(),
        };

        await _firestore.collection('location_tracking').add(locationData);
      }
    } catch (e) {
      print('Error saving location data: $e');
    }
  }

  // Get location history for a user
  static Stream<QuerySnapshot> getLocationHistory() {
    final User? user = _auth.currentUser;
    if (user != null) {
      return _firestore
          .collection('location_tracking')
          .where('userId', isEqualTo: user.uid)
          .orderBy('timestamp', descending: true)
          .limit(50)
          .snapshots();
    }
    return const Stream.empty();
  }

  // Update tourist status
  static Future<void> updateTouristStatus(bool isActive) async {
    try {
      final User? user = _auth.currentUser;
      if (user != null) {
        await _firestore.collection('tourists').doc(user.uid).update({
          'isActive': isActive,
          'lastUpdated': FieldValue.serverTimestamp(),
        });
      }
    } catch (e) {
      print('Error updating tourist status: $e');
    }
  }

  // Create panic alert
  static Future<void> createPanicAlert(Position? position) async {
    try {
      final User? user = _auth.currentUser;
      if (user != null) {
        final panicData = {
          'userId': user.uid,
          'latitude': position?.latitude,
          'longitude': position?.longitude,
          'timestamp': FieldValue.serverTimestamp(),
          'status': 'active',
          'resolved': false,
        };

        await _firestore.collection('panic_alerts').add(panicData);
      }
    } catch (e) {
      print('Error creating panic alert: $e');
    }
  }

  // Get panic alerts for a user
  static Stream<QuerySnapshot> getPanicAlerts() {
    final User? user = _auth.currentUser;
    if (user != null) {
      return _firestore
          .collection('panic_alerts')
          .where('userId', isEqualTo: user.uid)
          .orderBy('timestamp', descending: true)
          .snapshots();
    }
    return const Stream.empty();
  }
}

