import 'package:flutter/material.dart';
import 'models/menu.dart';
import 'models/cart.dart';
import 'ui/pizza_list.dart';
import 'ui/home_page.dart';
import 'ui/share/appbar_widget.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pizzéria Delice',
      theme: ThemeData(
        primarySwatch: Colors.red,
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}
