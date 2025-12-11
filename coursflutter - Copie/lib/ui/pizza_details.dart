import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/pizza.dart';
import '../models/cart.dart';
import '../models/option_item.dart';
import 'share/appbar_widget.dart';
import 'share/buy_button_widget.dart';
import 'share/pizza_style.dart';
import 'share/total_widget.dart';

class PizzaDetails extends StatefulWidget {
  final Pizza pizza;
  final Cart cart;

  const PizzaDetails({Key? key, required this.pizza, required this.cart})
      : super(key: key);

  @override
  State<PizzaDetails> createState() => _PizzaDetailsState();
}

class _PizzaDetailsState extends State<PizzaDetails> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarWidget(title: 'Détail', cart: widget.cart),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ListTile(
              title: Text(
                widget.pizza.title,
                style: PizzeriaStyle.titleTextStyle,
              ),
            ),
            Container(
              height: 200.0,
              width: MediaQuery.of(context).size.width,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8.0),
              ),
              // <CHANGE> Utiliser Image.network pour charger depuis le web service
              child: Image.network(
                widget.pizza.image,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    color: Colors.grey[300],
                    child: const Center(child: Icon(Icons.image_not_supported)),
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Text(
                widget.pizza.garniture,
                style: PizzeriaStyle.bodyTextStyle,
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Pâte', style: PizzeriaStyle.labelTextStyle),
                        _buildDropDownPates(),
                      ],
                    ),
                  ),
                  const SizedBox(width: 16.0),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Taille', style: PizzeriaStyle.labelTextStyle),
                        _buildDropDownTailles(),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Sauce', style: PizzeriaStyle.labelTextStyle),
                  _buildDropDownSauces(),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: TotalWidget(price: widget.pizza.total),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: BuyButtonWidget(pizza: widget.pizza, cart: widget.cart),
            ),
            const SizedBox(height: 16.0),
          ],
        ),
      ),
    );
  }

  Widget _buildDropDownPates() {
    return DropdownButton<OptionItem>(
      isExpanded: true,
      value: widget.pizza.pate,
      items: _buildDropDownItem(widget.pizza.pates),
      onChanged: (OptionItem? newValue) {
        setState(() {
          widget.pizza.pate = newValue!;
        });
      },
    );
  }

  Widget _buildDropDownTailles() {
    return DropdownButton<OptionItem>(
      isExpanded: true,
      value: widget.pizza.taille,
      items: _buildDropDownItem(widget.pizza.tailles),
      onChanged: (OptionItem? newValue) {
        setState(() {
          widget.pizza.taille = newValue!;
        });
      },
    );
  }

  Widget _buildDropDownSauces() {
    return DropdownButton<OptionItem>(
      isExpanded: true,
      value: widget.pizza.sauce,
      items: _buildDropDownItem(widget.pizza.sauces),
      onChanged: (OptionItem? newValue) {
        setState(() {
          widget.pizza.sauce = newValue!;
        });
      },
    );
  }

  List<DropdownMenuItem<OptionItem>> _buildDropDownItem(
      List<OptionItem> items) {
    return items
        .map((item) => DropdownMenuItem<OptionItem>(
      value: item,
      child: Text(item.label),
    ))
        .toList();
  }
}