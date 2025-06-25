// lib/screens/mi_dieta_semanal_screen.dart
import 'package:flutter/material.dart';
import 'package:intl/intl.dart'; // Para formatear la fecha
import 'package:zanah/components/custom_Cabecera.dart'; // Si necesitas la cabecera
import 'package:zanah/components/custom_Cards_Dieta.dart';
import 'package:zanah/components/custom_Navbar.dart'; // Si necesitas la navbar
import 'package:zanah/components/custom_ingredientes.dart';

class DietaSemanalScreen extends StatelessWidget {
  const DietaSemanalScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<CustomIngredientes> dietMeals = [
      CustomIngredientes(
        date: DateFormat('EEEE d \'de\' MMMM', 'es')
            .format(DateTime(2025, 6, 20)), // Lunes 20 de Junio
        mealType: 'Desayuno',
        imageUrl: 'assets/FOODS/food1.png', // Asegúrate de tener esta imagen
        totalKcal: 120,
        items: [
          '1 tza. de ensalada verde (lechuga, jitomate, pepino) – 60 kcal',
          '1 huevo cocido – 78 kcal',
          '1 rebanada de pan integral – 24 kcal',
          '1 puñado de nueces – 48 kcal',
        ],
        cardColor: const Color.fromARGB(255, 71, 106, 57), // Verde oscuro
      ),
      CustomIngredientes(
        date: DateFormat('EEEE d \'de\' MMMM', 'es').format(DateTime(2025, 6,
            21)), // Lunes 21 de Junio (asumo que es el mismo día por la imagen)
        mealType: 'Comida',
        imageUrl: 'assets/FOODS/food2.png', // Asegúrate de tener esta imagen
        totalKcal: 250,
        items: [
          '1 tza. de ensalada verde (lechuga, jitomate, pepino) – 60 kcal',
          '1 huevo cocido – 78 kcal',
          '1 rebanada de pan integral – 24 kcal',
          '1 puñado de nueces – 48 kcal',
        ],
        cardColor: const Color.fromARGB(255, 185, 86, 31), // Naranja
      ),
      CustomIngredientes(
        date: DateFormat('EEEE d \'de\' MMMM', 'es')
            .format(DateTime(2025, 6, 21)), // Lunes 21 de Junio
        mealType: 'Cena',
        imageUrl: 'assets/FOODS/food3.png', // Asegúrate de tener esta imagen
        totalKcal: 50,
        items: [
          '1 tza. de ensalada verde (lechuga, jitomate, pepino) – 60 kcal',
          '1 huevo cocido – 78 kcal',
          '1 rebanada de pan integral – 24 kcal',
          '1 puñado de nueces – 48 kcal',
        ],
        cardColor:
            const Color.fromARGB(255, 243, 165, 64), // Tu color beige/amarillo
      ),
      // Puedes añadir más días y comidas aquí
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF6D7A9),
      body: SafeArea(
        child: SingleChildScrollView(
          // Permite el scroll si hay muchas tarjetas
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const CustomCabecera(
                  userName: 'User'), // Usa "User" como en la imagen
              const SizedBox(height: 20),

              const Text(
                'Mi Dieta Semanal',
                style: TextStyle(
                  color: Color.fromARGB(255, 185, 86, 31),
                  fontSize: 24,
                  fontFamily: 'Anton',
                ),
              ),
              const SizedBox(height: 10),

              // Genera las CustomDietCard para cada comida
              ...dietMeals
                  .map((meal) => Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal:
                                30.0), // <-- ¡Aquí está el padding extra!
                        child: CustomDietCard(meal: meal),
                      ))
                  .toList(),
            ],
          ),
        ),
      ),
      bottomNavigationBar:
          const CustomBottomNavBar(), // Si tu BottomNavBar es global
    );
  }
}
