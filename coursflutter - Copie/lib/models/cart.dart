import 'pizza.dart';

class CartItem {
  final Pizza pizza;
  int quantity;

  CartItem({required this.pizza, required this.quantity});
}

class Cart {
  final List<CartItem> items = [];

  void addPizza(Pizza pizza) {
    try {
      final item = items.firstWhere((item) => item.pizza.id == pizza.id);
      item.quantity++;
    } catch (e) {
      items.add(CartItem(pizza: pizza, quantity: 1));
    }
  }

  void removePizza(Pizza pizza) {
    items.removeWhere((item) => item.pizza.id == pizza.id);
  }

  double getTotalHT() {
    double total = 0;
    for (var item in items) {
      total += item.pizza.total * item.quantity;
    }
    return total;
  }

  double getTVA() {
    return getTotalHT() * 0.20;
  }

  double getTotalTTC() {
    return getTotalHT() + getTVA();
  }

  int getItemCount() {
    return items.length;
  }
}