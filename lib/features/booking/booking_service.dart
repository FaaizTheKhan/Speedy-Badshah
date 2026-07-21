import 'package:cloud_firestore/cloud_firestore.dart';
import '../../core/models/order_model.dart';

class BookingService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<void> createBroadcastedOrder(OrderModel order) async {
    try {
      // The requirement dictates orders start as 'broadcasted'
      final Map<String, dynamic> data = order.toJson();
      data['status'] = 'broadcasted';
      data['createdAt'] = FieldValue.serverTimestamp();

      await _firestore.collection('orders').doc(order.id).set(data);
    } catch (e) {
      throw Exception('Failed to broadcast order: \$e');
    }
  }
}
