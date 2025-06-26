import 'package:flutter/material.dart';
import 'package:zanah/components/custom_ingredientes.dart';

class CustomDietCard extends StatelessWidget {
  final CustomIngredientes meal;

  const CustomDietCard({super.key, required this.meal});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin:
          const EdgeInsets.symmetric(vertical: 15), // Espacio entre tarjetas
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: meal.cardColor, // Color de fondo dinámico
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Columna para la imagen y las calorías totales
              Column(
                children: [
                  Container(
                    width: 100, // Ancho fijo para la imagen
                    height: 100, // Alto fijo para la imagen
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      // Removimos el 'border' de aquí para quitar el borde de la imagen.
                      // También puedes remover 'boxShadow' si lo hubiera aquí.
                      image: DecorationImage(
                        image: AssetImage(meal.imageUrl),
                        fit: BoxFit
                            .cover, // Para que la imagen cubra el círculo sin distorsión
                        // Puedes usar BoxFit.contain si quieres que la imagen se adapte dentro del círculo sin recortarse
                      ),
                    ),
                    // Si quieres que la imagen tenga un color de fondo dentro del círculo,
                    // puedes añadir un 'color' aquí, pero parece que quieres que la imagen lo llene completamente.
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '${meal.totalKcal} kcal',
                    style: const TextStyle(
                      color: Color.fromARGB(255, 30, 30,
                          30), // Color de texto oscuro para calorías
                      fontSize: 16,
                      fontFamily: 'Barlow',
                    ),
                  ),
                ],
              ),
              const SizedBox(width: 16), // Espacio entre imagen y texto
              // Columna para la fecha, tipo de comida y lista de ítems
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text.rich(
                      TextSpan(
                        children: [
                          TextSpan(
                            text: '${meal.date}: ',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 14,
                              fontFamily: 'Barlow',
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          TextSpan(
                            text: meal.mealType,
                            style: const TextStyle(
                              color: Color.fromARGB(255, 30, 30,
                                  30), // Color oscuro para el tipo de comida
                              fontSize: 16,
                              fontFamily: 'Anton',
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 8),
                    // Lista de ítems de la comida
                    ...meal.items
                        .map((item) => Padding(
                              padding: const EdgeInsets.only(bottom: 4),
                              child: Text(
                                '• $item',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 11,
                                  fontFamily: 'Barlow',
                                ),
                              ),
                            ))
                        .toList(),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
