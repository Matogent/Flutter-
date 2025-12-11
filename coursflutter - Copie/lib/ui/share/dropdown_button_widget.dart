// Fichier : lib/ui/share/dropdown_button_widget.dart

import 'package:flutter/material.dart';
import '../../../models/option_item.dart'; // Ajustez le chemin si nécessaire

// Définition d'un widget générique pour la liste déroulante.
// T est le type d'objet qui sera manipulé (ici, OptionItem).
class DropdownButtonWidget<T> extends StatelessWidget {
  final List<OptionItem> items; // La liste des options
  final OptionItem value; // L'élément actuellement sélectionné
  final ValueChanged<OptionItem> onChanged; // Le callback lors d'un changement
  final bool isExpanded; // Pour prendre toute la largeur disponible

  const DropdownButtonWidget({
    required this.items,
    required this.value,
    required this.onChanged,
    this.isExpanded = false,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return DropdownButton<OptionItem>(
      isExpanded: isExpanded,
      value: value,
      items: items.map((OptionItem item) {
        return DropdownMenuItem<OptionItem>(
          value: item,
          child: Text(item.name),
        );
      }).toList(),
      onChanged: (OptionItem? newValue) {
        if (newValue != null) {
          onChanged(newValue);
        }
      },
    );
  }
}