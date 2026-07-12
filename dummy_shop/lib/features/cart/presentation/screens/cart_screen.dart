import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/primary_button.dart';

import '../providers/cart_provider.dart';
import '../widgets/cart_item_card.dart';

class CartScreen extends ConsumerWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cartItems = ref.watch(cartProvider);

    final cartNotifier = ref.read(cartProvider.notifier);

    final totalItems = cartItems.fold<int>(
      0,
      (sum, item) => sum + item.quantity,
    );

    final totalPrice = cartItems.fold<double>(
      0,
      (sum, item) => sum + item.totalPrice,
    );

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(20),
      
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
      
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
      
              children: [
                Text(
                  "Your Cart",
      
                  style: TextStyle(
                    fontFamily: AppTheme.primaryFont,
      
                    fontSize: 28,
      
                    fontWeight: FontWeight.bold,
                  ),
                ),
      
                Text(
                  "$totalItems Items",
      
                  style: TextStyle(
                    fontFamily: AppTheme.primaryFont,
      
                    color: AppTheme.textSecondary,
      
                    fontSize: 16,
                  ),
                ),
              ],
            ),
      
            const SizedBox(height: 25),
      
            Expanded(
              child: cartItems.isEmpty
                  ? Center(
                      child: Text(
                        "Your cart is empty",
      
                        style: TextStyle(
                          fontFamily: AppTheme.primaryFont,
      
                          fontSize: 18,
      
                          color: AppTheme.textSecondary,
                        ),
                      ),
                    )
                  : ListView.builder(
                      physics: const BouncingScrollPhysics(),
      
                      itemCount: cartItems.length,
      
                      itemBuilder: (context, index) {
                        final item = cartItems[index];
      
                        return CartItemCard(
                          item: item,
      
                          onAdd: () {
                            cartNotifier.increaseQuantity(item.id);
                          },
      
                          onRemove: () {
                            cartNotifier.decreaseQuantity(item.id);
                          },
                        );
                      },
                    ),
            ),
      
            const SizedBox(height: 20),
      
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
      
              children: [
                Text(
                  "Total",
      
                  style: TextStyle(
                    fontFamily: AppTheme.primaryFont,
      
                    fontSize: 20,
      
                    fontWeight: FontWeight.w600,
                  ),
                ),
      
                Text(
                  "\$${totalPrice.toStringAsFixed(2)}",
      
                  style: TextStyle(
                    fontFamily: AppTheme.primaryFont,
      
                    fontSize: 22,
      
                    fontWeight: FontWeight.bold,
      
                    color: AppTheme.primary,
                  ),
                ),
              ],
            ),
      
            const SizedBox(height: 20),
      
            PrimaryButton(
              text: "Checkout",
      
              onPressed: cartItems.isEmpty
                  ? null
                  : () {
                      showDialog(
                        context: context,
      
                        builder: (context) {
                          return AlertDialog(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(25),
                            ),
      
                            content: Column(
                              mainAxisSize: MainAxisSize.min,
      
                              children: [
                                Container(
                                  height: 70,
      
                                  width: 70,
      
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
      
                                    color: Colors.green.shade100,
                                  ),
      
                                  child: const Icon(
                                    Icons.check,
      
                                    size: 45,
      
                                    color: Colors.green,
                                  ),
                                ),
      
                                const SizedBox(height: 20),
      
                                const Text(
                                  "Checkout Successful",
      
                                  style: TextStyle(
                                    fontSize: 20,
      
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
      
                                const SizedBox(height: 10),
      
                                const Text(
                                  "Your order has been placed successfully.",
      
                                  textAlign: TextAlign.center,
                                ),
      
                                const SizedBox(height: 20),
      
                                TextButton(
                                  onPressed: () {
                                    Navigator.pop(context);
                                  },
      
                                  child: const Text("Done"),
                                ),
                              ],
                            ),
                          );
                        },
                      );
                    },
            ),
          ],
        ),
      ),
    );
  }
}
