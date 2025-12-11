import 'package:flutter/material.dart';
import '../../models/pizza.dart';
import '../../models/cart.dart';

class BuyButtonWidget extends StatelessWidget {
  final Pizza pizza;
  final Cart cart;

  const BuyButtonWidget({
    Key? key,
    required this.pizza,
    required this.cart,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.red,
      ),
      onPressed: () {
        cart.addPizza(pizza);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${pizza.title} ajoutée au panier'),
            duration: const Duration(seconds: 2),
          ),
        );
      },
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.shopping_cart),
          const SizedBox(width: 5),
          const Text('Commander'),
        ],
      ),
    );
  }
}