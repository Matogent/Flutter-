import 'pizza.dart';

class CartItem {
  final Pizza pizza;
  int quantity = 1;

  CartItem(this.pizza, int i);

  double get total => pizza.price * quantity;

  num? get subTotal => null;
}