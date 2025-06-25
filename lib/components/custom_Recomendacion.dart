import 'package:flutter/material.dart';

class CustomRecomendacion extends StatelessWidget {
  const CustomRecomendacion({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 243, 165, 64),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          const Icon(Icons.restaurant_menu,
              color: Color.fromRGBO(92, 46, 0, 1.0), size: 45),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  'Basado en tu meta actual',
                  style: TextStyle(
                    fontSize: 14,
                    fontFamily: 'Anton',
                    color: Color.fromRGBO(92, 46, 0, 1.0),
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'Te recomendamos Carne y Verduras hoy.\nSon ricas en proteínas y bajas en calorías',
                  style: TextStyle(fontSize: 12, fontFamily: 'Barlow'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
