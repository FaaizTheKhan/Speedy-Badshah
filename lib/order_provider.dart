import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'core/services/firebase_service.dart';

part 'order_provider.g.dart';

// Since we cannot connect to an actual Firebase instance in this environment,
// we provide a mock state notifier that acts like Firebase.

@riverpod
class LiveOrders extends _$LiveOrders {
  @override
  List<OrderModel> build() {
    return [
      OrderModel(
        id: "JOB-702",
        customerName: "Salman Shah",
        pickupLocation: "I-8 Markaz, Islamabad",
        deliveryLocation: "G-11/3 Street 12, Islamabad",
        packageType: "Documents 📄",
        price: 180,
        status: "pending",
      ),
      OrderModel(
        id: "JOB-418",
        customerName: "Ayesha Bibi",
        pickupLocation: "F-6 Kohsar Market, Islamabad",
        deliveryLocation: "E-11/2 Rawal Arcade, Islamabad",
        packageType: "Food Delivery 🍔",
        price: 240,
        status: "pending",
      )
    ];
  }

  void acceptOrder(String orderId) {
    // In a real app, this would use FirebaseService/Firestore to update the doc.
    state = state.map((order) {
      if (order.id == orderId) {
        return OrderModel(
          id: order.id,
          status: 'accepted',
          customerName: order.customerName,
          pickupLocation: order.pickupLocation,
          deliveryLocation: order.deliveryLocation,
          packageType: order.packageType,
          price: order.price,
        );
      }
      return order;
    }).toList();
  }

  void addOrder(OrderModel newOrder) {
    state = [...state, newOrder];
  }
}
