class OrderModel {
  final String id;
  final String customerId;
  final String? captainId;
  // updated states: placed -> accepted_by_vendor -> preparing -> ready_for_pickup -> rider_assigned -> picked_up -> en_route_dropoff -> delivered
  final String status;
  final String pickupLocation;
  final String deliveryLocation;
  final String packageType;
  final double price;
  final String? otp;

  OrderModel({
    required this.id,
    required this.customerId,
    this.captainId,
    required this.status,
    required this.pickupLocation,
    required this.deliveryLocation,
    required this.packageType,
    required this.price,
    this.otp,
  });

  factory OrderModel.fromJson(Map<String, dynamic> json) {
    return OrderModel(
      id: json['id'] as String,
      customerId: json['customerId'] as String,
      captainId: json['captainId'] as String?,
      status: json['status'] as String,
      pickupLocation: json['pickupLocation'] as String,
      deliveryLocation: json['deliveryLocation'] as String,
      packageType: json['packageType'] as String,
      price: (json['price'] as num).toDouble(),
      otp: json['otp'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'customerId': customerId,
      'captainId': captainId,
      'status': status,
      'pickupLocation': pickupLocation,
      'deliveryLocation': deliveryLocation,
      'packageType': packageType,
      'price': price,
      'otp': otp,
    };
  }
}
