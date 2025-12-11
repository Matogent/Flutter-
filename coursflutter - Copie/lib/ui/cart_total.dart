// fichier lib/ui/cart_total.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../models/cart.dart';

class CartTotal extends StatelessWidget {
  final format = NumberFormat("###.00 €");

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12.0),
      height: 220, // Ajustez la hauteur selon votre design
      child: Consumer<Cart>( // 🚨 Utilisation du Consumer
        builder: (context, cart, child) {
          final double totalTTC = cart.totalPrice();
          const double tvaRate = 0.20; // 20%
          final double totalHT = totalTTC / (1 + tvaRate);
          final double tva = totalTTC - totalHT;

          if (totalTTC == 0) {
            return const Center (
              child: Text('Le panier est vide pour l\'instant.'),
            );
          } else {
            return Column(
              children: [
                Table(
                  columnWidths: const {
                    0: FlexColumnWidth(2),
                    1: FlexColumnWidth(1),
                  },
                  children: [
                    TableRow(children: [const Text('TOTAL HT:'), Text(format.format(totalHT), textAlign: TextAlign.right)]),
                    TableRow(children: [const Text('TVA (20%):'), Text(format.format(tva), textAlign: TextAlign.right)]),
                    TableRow(children: [const Text('TOTAL TTC:'), Text(format.format(totalTTC), textAlign: TextAlign.right)]),
                  ],
                ),
                // 🚨 Bouton de Validation (si requis par le TP)
                Padding(
                  padding: const EdgeInsets.only(top: 16.0),
                  child: ElevatedButton(
                    onPressed: () {
                      // Logique de validation
                    },
                    child: const Text('VALIDER LE PANIER'),
                  ),
                ),
              ],
            );
          }
        },
      ),
    );
  }
}