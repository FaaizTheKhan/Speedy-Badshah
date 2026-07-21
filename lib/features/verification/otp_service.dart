import 'dart:math';
import 'package:cloud_firestore/cloud_firestore.dart';

class OTPService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  /// Generates a random 4-digit OTP
  static String generateOTP() {
    final random = Random();
    int code = 1000 + random.nextInt(9000);
    return code.toString();
  }

  /// Attaches an OTP to an order
  Future<void> attachOTPToOrder(String orderId) async {
    final String otp = generateOTP();
    await _firestore.collection('orders').doc(orderId).update({
      'otp': otp,
    });
  }

  /// Validates the provided OTP against the order's stored OTP
  Future<bool> validateOTP(String orderId, String inputOTP) async {
    try {
      final doc = await _firestore.collection('orders').doc(orderId).get();
      if (doc.exists && doc.data() != null) {
        final storedOTP = doc.data()!['otp'] as String?;
        return storedOTP == inputOTP;
      }
      return false;
    } catch (e) {
      return false;
    }
  }
}
