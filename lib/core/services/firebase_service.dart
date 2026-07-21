import 'package:cloud_firestore/cloud_firestore.dart';

/// Represents a simple Order model for Speedy Badshah.
class OrderModel {
  final String id;
  final String status;
  final String customerName;
  final String pickupLocation;
  final String deliveryLocation;
  final String packageType;
  final double price;

  OrderModel({
    required this.id,
    required this.status,
    required this.customerName,
    required this.pickupLocation,
    required this.deliveryLocation,
    required this.packageType,
    required this.price,
  });

  factory OrderModel.fromDocument(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return OrderModel(
      id: doc.id,
      status: data['status'] ?? 'pending',
      customerName: data['customerName'] ?? 'Unknown',
      pickupLocation: data['pickupLocation'] ?? 'Unknown',
      deliveryLocation: data['deliveryLocation'] ?? 'Unknown',
      packageType: data['packageType'] ?? 'Unknown',
      price: (data['price'] ?? 0.0).toDouble(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'status': status,
      'customerName': customerName,
      'pickupLocation': pickupLocation,
      'deliveryLocation': deliveryLocation,
      'packageType': packageType,
      'price': price,
    };
  }
}

/// A service to initialize and configure Firebase/Firestore
class FirebaseService {
  /// Initializes Firestore with offline persistence enabled.
  /// This ensures that during 4G/5G network drops, the app can still
  /// read cached data and queue writes for when the network returns.
  static void initializeFirestore() {
    FirebaseFirestore.instance.settings = const Settings(
      persistenceEnabled: true,
      cacheSizeBytes: Settings.CACHE_SIZE_UNLIMITED,
    );
  }
}
