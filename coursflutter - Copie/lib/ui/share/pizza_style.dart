import 'package:flutter/material.dart';

class PizzeriaStyle {
  static const TextStyle baseTextStyle = TextStyle(
    fontFamily: 'Roboto',
    color: Colors.black,
    fontSize: 14.0,
  );

  static final TextStyle titleTextStyle = baseTextStyle.copyWith(
    fontSize: 20.0,
    fontWeight: FontWeight.bold,
  );

  static final TextStyle bodyTextStyle = baseTextStyle.copyWith(
    fontSize: 14.0,
  );

  static final TextStyle labelTextStyle = baseTextStyle.copyWith(
    fontSize: 16.0,
    fontWeight: FontWeight.w600,
  );

  static final TextStyle priceTextStyle = baseTextStyle.copyWith(
    fontSize: 18.0,
    fontWeight: FontWeight.bold,
    color: Colors.green,
  );
}