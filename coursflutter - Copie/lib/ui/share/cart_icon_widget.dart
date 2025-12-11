import 'package:flutter/material.dart';
import '../../models/cart.dart';
import '../panier.dart';

class CartIconWidget extends StatefulWidget {
  final Cart _cart;

  const CartIconWidget(this._cart, {super.key});

  @override
  State<CartIconWidget> createState() => _CartIconWidgetState();
}

class _CartIconWidgetState extends State<CartIconWidget> {
  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: Stack(
        clipBehavior: Clip.none,
        children: [
          const Icon(Icons.shopping_cart),
          if (widget._cart.totalItems() > 0)
            Positioned(
              right: -5,
              top: -5,
              child: Container(
                padding: const EdgeInsets.all(3),
                decoration: BoxDecoration(
                  color: Colors.red,
                  borderRadius: BorderRadius.circular(10),
                ),
                constraints: const BoxConstraints(
                  minWidth: 16,
                  minHeight: 16,
                ),
                child: Text(
                  widget._cart.totalItems().toString(),
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 10,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
        ],
      ),
      onPressed: () async {
        // La navigation doit attendre un résultat (Future)
        await Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => Panier(widget._cart),
          ),
        );
        // Après le retour de la page Panier, on met à jour l'icône
        setState(() {});
      },
    );
  }
}