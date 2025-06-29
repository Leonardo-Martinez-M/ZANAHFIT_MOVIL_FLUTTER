import 'package:flutter/material.dart';
import 'package:zanah/components/custom_Cabecera.dart';
import 'package:zanah/components/custom_Calendario.dart';
import 'package:zanah/components/custom_Navbar.dart';
import 'package:zanah/components/custom_Recomendacion.dart';
import 'package:zanah/components/custom_food_card.dart';

class AlimentosScreen extends StatelessWidget {
  const AlimentosScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const double screenHorizontalPadding = 16.0;

    return Scaffold(
      backgroundColor: const Color(0xFFF6D7A9),
      body: SafeArea(
        // Volvemos a usar SingleChildScrollView para el scroll vertical de toda la pantalla
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(
              horizontal: screenHorizontalPadding, vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const CustomCabecera(userName: 'Leonardo'),
              const SizedBox(height: 15),

              const Text(
                'Sugerencias de alimentos',
                style: TextStyle(
                  color: Color.fromARGB(255, 185, 86, 31),
                  fontSize: 14,
                  fontFamily: 'Anton',
                ),
              ),
              const SizedBox(height: 5),
              const Text(
                'Aquí encontrarás una serie de alimentos que\npueden complementar tu meta de dieta',
                style: TextStyle(fontFamily: 'Barlow', fontSize: 14),
              ),

              const SizedBox(height: 10), // Ajustado el SizedBox a 10

              // --- ¡ESTA ES LA SECCIÓN CLAVE PARA EL SCROLL HORIZONTAL DE ALIMENTOS! ---
              SizedBox(
                height: 180, // Altura fija para el área del ListView
                // Calculamos el ancho exacto disponible para el contenido después del padding de la pantalla
                width: MediaQuery.of(context).size.width -
                    (2 * screenHorizontalPadding),
                child: ListView(
                  // ¡Volvemos a usar ListView para el scroll horizontal!
                  scrollDirection: Axis.horizontal,
                  shrinkWrap: true, // Esto es crucial para ListView anidados
                  physics:
                      const ClampingScrollPhysics(), // Comportamiento de scroll estándar
                  children: const [
                    // Usamos `const` si los hijos son constantes
                    CustomFoodCard(
                        name: 'Ensalada',
                        kcal: '120kcal',
                        imageUrl: 'assets/FOODS/food1.png'),
                    CustomFoodCard(
                        name: 'Huevos',
                        kcal: '130kcal',
                        imageUrl: 'assets/FOODS/food2.png'),
                    CustomFoodCard(
                        name: 'Carne',
                        kcal: '110kcal',
                        imageUrl: 'assets/FOODS/food3.png'),
                    CustomFoodCard(
                        name: 'Verduras',
                        kcal: '115kcal',
                        imageUrl: 'assets/FOODS/food4.png'),
                    CustomFoodCard(
                        name: 'Ensalada',
                        kcal: '120kcal',
                        imageUrl: 'assets/FOODS/food1.png'),
                    CustomFoodCard(
                        name: 'Huevos',
                        kcal: '130kcal',
                        imageUrl: 'assets/FOODS/food2.png'),
                    CustomFoodCard(
                        name: 'Carne',
                        kcal: '110kcal',
                        imageUrl: 'assets/FOODS/food3.png'),
                    CustomFoodCard(
                        name: 'Verduras',
                        kcal: '115kcal',
                        imageUrl: 'assets/FOODS/food4.png'),
                  ],
                ),
              ),
              // --- FIN DE LA SECCIÓN CLAVE ---

              const SizedBox(height: 30), // Ajustado el SizedBox a 30
              Padding(
                padding: const EdgeInsets.symmetric(
                    horizontal:
                        60.0), // Puedes ajustar este padding si lo necesitas
                child: const CustomRecomendacion(),
              ),
              const SizedBox(height: 25), // Ajustado el SizedBox a 25
              Padding(
                padding: const EdgeInsets.symmetric(
                    horizontal:
                        60.0), // Puedes ajustar este padding si lo necesitas
                child:
                    CustomCalendario(), // CustomCalendario ya tiene su propio Column centrado
              ),
              const SizedBox(height: 30), // Ajustado el SizedBox a 30

              // Botón principal
              Center(
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF476A39),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 40, vertical: 20),
                  ),
                  onPressed: () {
                    Navigator.pushNamed(context, '/dietas');
                  },
                  child: const Text(
                    'VER MI DIETA SEMANAL',
                    style: TextStyle(
                      fontSize: 14,
                      fontFamily: 'Anton',
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: const CustomBottomNavBar(),
    );
  }
}
