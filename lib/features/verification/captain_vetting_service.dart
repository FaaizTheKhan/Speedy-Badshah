import 'package:cloud_firestore/cloud_firestore.dart';

class CaptainVettingService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<void> submitDocuments({
    required String captainId,
    required String cnicUrl,
    required String licenseUrl,
    required String registrationUrl,
  }) async {
    // In reality, images would be uploaded to Firebase Storage and URLs passed here
    await _firestore.collection('captains').doc(captainId).update({
      'vettingStatus': 'pending',
      'documents': {
        'cnic': cnicUrl,
        'license': licenseUrl,
        'registration': registrationUrl,
      }
    });
  }

  Future<bool> checkApprovalStatus(String captainId) async {
    final doc = await _firestore.collection('captains').doc(captainId).get();
    if (doc.exists && doc.data() != null) {
      return doc.data()!['vettingStatus'] == 'approved';
    }
    return false;
  }
}
