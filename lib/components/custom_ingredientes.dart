import 'package:flutter/material.dart';

class CustomIngredientes {
  final String date;
  final String mealType; // Ej: "Desayuno", "Comida", "Cena"
  final String imageUrl;
  final int totalKcal;
  final List<String> items; // Lista de ingredientes/alimentos

  final Color cardColor; // Color de fondo de la tarjeta

  CustomIngredientes({
    required this.date,
    required this.mealType,
    required this.imageUrl,
    required this.totalKcal,
    required this.items,
    required this.cardColor,
  });
}
