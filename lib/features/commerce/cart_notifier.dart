import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../core/models/menu_item.dart';

part 'cart_notifier.g.dart';

@riverpod
class CartNotifier extends _$CartNotifier {
  @override
  List<MenuItem> build() {
    return [];
  }

  void addItem(MenuItem item) {
    state = [...state, item];
  }

  void removeItem(String id) {
    state = state.where((item) => item.id != id).toList();
  }

  double get subtotal => state.fold(0, (total, item) => total + item.price);
}
