import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import '../../domain/entities/cart_entity.dart';


class CartNotifier extends StateNotifier<List<CartItemEntity>> {
  CartNotifier() : super([]);

  void addToCart(CartItemEntity item) {
    final existingIndex = state.indexWhere((element) => element.id == item.id);

    if (existingIndex >= 0) {
      final existingItem = state[existingIndex];

      state = [
        ...state.sublist(0, existingIndex),

        existingItem.copyWith(quantity: existingItem.quantity + 1),

        ...state.sublist(existingIndex + 1),
      ];
    } else {
      state = [...state, item];
    }
  }

  void increaseQuantity(int id) {
    state = state.map((item) {
      if (item.id == id) {
        return item.copyWith(quantity: item.quantity + 1);
      }

      return item;
    }).toList();
  }

  void decreaseQuantity(int id) {
    state = state.map((item) {
      if (item.id == id && item.quantity > 1) {
        return item.copyWith(quantity: item.quantity - 1);
      }

      return item;
    }).toList();
  }

  void removeItem(int id) {
    state = state.where((item) => item.id != id).toList();
  }

  double get total {
    return state.fold(0, (sum, item) => sum + item.totalPrice);
  }
}

final cartProvider = StateNotifierProvider<CartNotifier, List<CartItemEntity>>((
  ref,
) {
  return CartNotifier();
});
