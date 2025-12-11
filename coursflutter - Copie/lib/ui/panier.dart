import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/cart.dart';
import 'share/appbar_widget.dart';
import 'share/pizza_style.dart';

class Panier extends StatefulWidget {
  final Cart cart;

  const Panier({Key? key, required this.cart}) : super(key: key);

  @override
  State<Panier> createState() => _PanierState();
}

class _PanierState extends State<Panier> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarWidget(title: 'Panier', cart: widget.cart),
      body: Column(
        children: [
          Expanded(
            child: widget.cart.items.isEmpty
                ? const Center(
              child: Text('Votre panier est vide'),
            )
                : ListView.builder(
              itemCount: widget.cart.items.length,
              itemBuilder: (context, index) {
                final item = widget.cart.items[index];
                return Card(
                  margin: const EdgeInsets.all(8.0),
                  child: ListTile(
                    title: Text(item.pizza.title),
                    subtitle: Text(
                      'Pâte: ${item.pizza.pate.label}, '
                          'Taille: ${item.pizza.taille.label}, '
                          'Sauce: ${item.pizza.sauce.label}',
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text('x${item.quantity}'),
                        const SizedBox(width: 16.0),
                        Text(
                          NumberFormat.currency(
                            locale: 'fr_FR',
                            symbol: '€',
                            decimalDigits: 2,
                          ).format(item.pizza.total * item.quantity),
                        ),
                        const SizedBox(width: 16.0),
                        IconButton(
                          icon: const Icon(Icons.delete),
                          onPressed: () {
                            setState(() {
                              widget.cart.removePizza(item.pizza);
                            });
                          },
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          Container(
            padding: const EdgeInsets.all(16.0),
            decoration: BoxDecoration(
              border: Border(top: BorderSide(color: Colors.grey[300]!)),
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Total HT:'),
                    Text(
                      NumberFormat.currency(
                        locale: 'fr_FR',
                        symbol: '€',
                        decimalDigits: 2,
                      ).format(widget.cart.getTotalHT()),
                    ),
                  ],
                ),
                const SizedBox(height: 8.0),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('TVA (20%):'),
                    Text(
                      NumberFormat.currency(
                        locale: 'fr_FR',
                        symbol: '€',
                        decimalDigits: 2,
                      ).format(widget.cart.getTVA()),
                    ),
                  ],
                ),
                const SizedBox(height: 12.0),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Total TTC:',
                        style: PizzeriaStyle.labelTextStyle),
                    Text(
                      NumberFormat.currency(
                        locale: 'fr_FR',
                        symbol: '€',
                        decimalDigits: 2,
                      ).format(widget.cart.getTotalTTC()),
                      style: PizzeriaStyle.labelTextStyle,
                    ),
                  ],
                ),
                const SizedBox(height: 16.0),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    minimumSize: const Size(double.infinity, 50),
                  ),
                  onPressed: widget.cart.items.isEmpty
                      ? null
                      : () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Commande validée!'),
                      ),
                    );
                  },
                  child: const Text('Valider la commande'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}