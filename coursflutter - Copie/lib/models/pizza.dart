import 'option_item.dart';

class Pizza {
  final int id;
  final String title;
  final String garniture;
  final String image;
  final double price;

  late OptionItem pate;
  late OptionItem taille;
  late OptionItem sauce;

  Pizza({
    required this.id,
    required this.title,
    required this.garniture,
    required this.image,
    required this.price,
  }) {
    _initializeOptions();
  }

  void _initializeOptions() {
    pates = [
      OptionItem('Fine', 0),
      OptionItem('Épaisse', 1.0),
      OptionItem('Farcie', 1.5),
    ];

    tailles = [
      OptionItem('Petite', 0),
      OptionItem('Moyenne', 2.0),
      OptionItem('Grande', 3.5),
    ];

    sauces = [
      OptionItem('Tomate', 0),
      OptionItem('Crème', 0.5),
      OptionItem('BBQ', 0.5),
    ];

    pate = pates[0];
    taille = tailles[0];
    sauce = sauces[0];
  }

  late List<OptionItem> pates;
  late List<OptionItem> tailles;
  late List<OptionItem> sauces;

  double get total {
    return price + pate.supplement + taille.supplement + sauce.supplement;
  }

  factory Pizza.fromJson(Map<String, dynamic> json) {
    return Pizza(
      id: json['id'] as int,
      title: json['title'] as String,
      garniture: json['garniture'] as String,
      image: json['image'] as String,
      price: (json['price'] as num).toDouble(),
    );
  }
}