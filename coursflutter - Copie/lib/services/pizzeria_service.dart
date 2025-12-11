import 'package:http/http.dart' as http;
import 'dart:convert';
import '../models/pizza.dart';

class PizzeriaService {
  static const String baseUrl = 'http://10.0.2.2/api/pizzas';

  static Future<List<Pizza>> getPizzas() async {
    try {
      final response = await http.get(Uri.parse(baseUrl));

      if (response.statusCode == 200) {
        final jsonData = jsonDecode(response.body) as List;
        return jsonData.map((pizza) => Pizza.fromJson(pizza)).toList();
      } else {
        throw Exception('Erreur lors du chargement des pizzas');
      }
    } catch (e) {
      throw Exception('Erreur: $e');
    }
  }
}