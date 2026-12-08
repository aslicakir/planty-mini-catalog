import 'package:flutter/material.dart';

import '../models/cart.dart';
import '../screens/cart_screen.dart';

class CartButton extends StatelessWidget {
  const CartButton({super.key, required this.cart});
  final Cart cart;

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: cart,
    builder: (context, child) => Padding(
      padding: const EdgeInsets.only(right: 12),
      child: IconButton(
        tooltip: 'Sepetim',
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute<void>(builder: (_) => CartScreen(cart: cart)),
        ),
        icon: Badge(
          isLabelVisible: cart.count > 0,
          label: Text('${cart.count}'),
          child: const Icon(Icons.shopping_bag_outlined),
        ),
      ),
    ),
  );
}
