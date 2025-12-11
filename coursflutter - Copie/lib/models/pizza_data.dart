import 'pizza.dart';

class PizzaData {
  static final List<Pizza> pizzas = [
    Pizza(
      id: 1,
      title: 'Barbecue',
      garniture: 'Bacon, oignons rouges, sauce BBQ',
      image: 'assets/images/Pizza/pizza-bbq.png',
      price: 6.5,
    ),
    Pizza(
      id: 2,
      title: 'Hawaï',
      garniture: 'Jambon, ananas',
      image: 'assets/images/Pizza/pizza-haw.png',
      price: 9.5,
    ),
    Pizza(
      id: 3,
      title: 'Épinards',
      garniture: 'Épinards, fromage de chèvre',
      image: 'assets/images/Pizza/pizza-epi.png',
      price: 8.5,
    ),
    Pizza(
      id: 4,
      title: 'Végétarienne',
      garniture: 'Tomates, champignons, poivrons',
      image: 'assets/images/Pizza/pizza-vegetarienne.png',
      price: 10.5,
    ),
  ];

  static List<Pizza> getPizzas() {
    return pizzas;
  }
}