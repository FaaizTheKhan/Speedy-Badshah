import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../core/models/order_model.dart';

part 'dispatch_feed_provider.g.dart';

/// Listens for orders marked 'broadcasted'.
/// In a production environment with GeoFlutterFire or Geohashes,
/// this query would also filter by proximity to the Captain's location.
@riverpod
Stream<List<OrderModel>> dispatchFeed(Ref ref) {
  return FirebaseFirestore.instance
      .collection('orders')
      .where('status', isEqualTo: 'broadcasted')
      .snapshots()
      .map((snapshot) {
    return snapshot.docs.map((doc) => OrderModel.fromJson({...doc.data(), 'id': doc.id})).toList();
  });
}
