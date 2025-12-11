import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/pizza.dart';
import '../../models/cart.dart';

class BuyRemoveButtons extends StatelessWidget {
  final Pizza _pizza;

  const BuyRemoveButtons(this._pizza, {super.key});

  @override
  Widget build(BuildContext context) {
    // Utilise context.read pour appeler les méthodes sans reconstruire ce widget
    final cart = context.read<Cart>();

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Bouton Retirer (-)
        IconButton(
          icon: const Icon(Icons.remove_circle_outline, color: Colors.red),
          onPressed: () {
            cart.removeProduct(_pizza);
          },
        ),
        // Bouton Ajouter (+)
        IconButton(
          icon: const Icon(Icons.add_circle_outline, color: Colors.green),
          onPressed: () {
            cart.addProduct(_pizza);
          },
        ),
      ],
    );
  }
}