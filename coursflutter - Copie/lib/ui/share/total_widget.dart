import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'pizza_style.dart';

class TotalWidget extends StatelessWidget {
  final double price;

  const TotalWidget({Key? key, required this.price}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey[200],
        border: Border.all(color: Colors.black),
      ),
      padding: const EdgeInsets.all(16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Text(
              'Total:',
              style: PizzeriaStyle.labelTextStyle,
              textAlign: TextAlign.left,
            ),
          ),
          Expanded(
            child: Text(
              NumberFormat.currency(
                locale: 'fr_FR',
                symbol: '€',
                decimalDigits: 2,
              ).format(price),
              style: PizzeriaStyle.priceTextStyle,
              textAlign: TextAlign.right,
            ),
          ),
        ],
      ),
    );
  }
}