import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'order_provider.g.dart';

/// Represents a simple Order model for Speedy Badshah.
class OrderModel {
  final String id;
  final String status;

  OrderModel({required this.id, required this.status});

  factory OrderModel.fromDocument(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return OrderModel(
      id: doc.id,
      status: data['status'] ?? 'Unknown',
    );
  }
}

/// A Riverpod stream provider that listens to live active delivery dispatches.
/// Uses Firestore's .snapshots() to receive real-time updates and cache them.
@riverpod
Stream<List<OrderModel>> liveOrders(LiveOrdersRef ref) {
  return FirebaseFirestore.instance
      .collection('orders')
      .where('status', isEqualTo: 'Pending')
      .snapshots()
      .map((snapshot) {
    return snapshot.docs.map((doc) => OrderModel.fromDocument(doc)).toList();
  });
}

/// A provider class illustrating the optimistic UI update pattern.
class OrderService {
  /// Updates the order status locally instantly (Optimistic UI) and then
  /// synchronizes it with the cloud once the network is available.
  Future<void> acceptOrder(String orderId) async {
    final docRef = FirebaseFirestore.instance.collection('orders').doc(orderId);

    // This write operation is instantly applied to the local cache.
    // The StreamProvider listening to .snapshots() will immediately emit the new state,
    // causing the UI to update without waiting for a server response.
    // If the device is offline, Firestore queues this update and syncs it when back online.
    await docRef.update({'status': 'Accepted'});
  }
}
