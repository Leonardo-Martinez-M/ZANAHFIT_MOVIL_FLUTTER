import 'package:flutter/material.dart';
import 'package:zanah/components/custom_Cabecera.dart';
import 'package:zanah/components/custom_Circulo.dart';
import 'package:zanah/components/custom_Grafica.dart';
import 'package:zanah/components/custom_Navbar.dart';

class RachaCompletaScreen extends StatelessWidget {
  const RachaCompletaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: const Color(0xFFF6D7A9),

        // CUERPO PRINCIPAL
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Cabecera
                const CustomCabecera(userName: 'Leo'),
                // Espacio
                const SizedBox(height: 20),

                // Círculo central con borde
                Center(
                  child: CustomCirculo(
                    tiempo: 3000,
                    distancia: 2,
                    calorias: 150,
                  ),
                ),
                const SizedBox(height: 20),

                // Texto: Buen trabajo
                const Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: 'Buen Comienzo, ',
                        style: TextStyle(
                          fontSize: 16,
                          fontFamily: 'Anton',
                        ),
                      ),
                      TextSpan(
                        text: 'Usuario',
                        style: TextStyle(
                          fontSize: 16,
                          fontFamily: 'Anton',
                          color: Color.fromARGB(255, 71, 106, 57),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 4),
                const Text(
                  'Aun no contamos con tus estadísticas',
                  style: TextStyle(fontSize: 14, fontFamily: 'Barlow'),
                ),

                const SizedBox(height: 20),

                // Tarjetas estadísticas
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const [
                    Expanded(
                      child: StatCard(
                        icon: Icons.local_fire_department,
                        title: 'Calorías',
                        value: '0 kcal',
                        bgColor: Color.fromARGB(255, 185, 86, 31),
                        iconColor: Color.fromARGB(255, 34, 31, 26),
                        textColor: Color.fromARGB(255, 34, 31, 26),
                      ),
                    ),
                    SizedBox(width: 8),
                    Expanded(
                      child: StatCard(
                        icon: Icons.access_time_filled,
                        title: 'Tiempo',
                        value: '0 minutos',
                        bgColor: Color.fromARGB(255, 71, 106, 57),
                        iconColor: Color(0xFFF6D7A9),
                        textColor: Color(0xFFF6D7A9),
                      ),
                    ),
                    SizedBox(width: 8),
                    Expanded(
                      child: StatCard(
                        icon: Icons.directions_walk,
                        title: 'Distancia',
                        value: '0 pasos',
                        bgColor: Color.fromARGB(255, 243, 165, 64),
                        iconColor: Color.fromARGB(255, 34, 31, 26),
                        textColor: Color.fromARGB(255, 34, 31, 26),
                      ),
                    ),
                  ],
                ),

                const SizedBox(
                  height: 25,
                ),
                const Text(
                  'Estadísticas',
                  style: TextStyle(
                    fontSize: 18,
                    fontFamily: 'Anton',
                  ),
                ),

                const SizedBox(height: 15),

                const Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: 'Tu meta semanal es de:  ',
                        style: TextStyle(
                          fontFamily: 'Barlow',
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                      TextSpan(
                        text: '0 pasos',
                        style: TextStyle(
                          fontFamily: 'Barlow',
                          color: Color(0xFF476A39),
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                // Cuadro gráfico
                Container(
                  width: double.infinity,
                  height: 200,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(255, 243, 165, 64),
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: const [
                      BoxShadow(
                        color: Colors.black26,
                        blurRadius: 8,
                        offset: Offset(2, 2),
                      )
                    ],
                  ),
                  child: CustomGrafica(
                    tiempo: 3000,
                    distancia: 2,
                    calorias: 150,
                  ),
                ),
              ],
            ),
          ),
        ),

        // NAVBAR
        bottomNavigationBar: const CustomBottomNavBar());
  }
}

// ----------------------------------
// WIDGET PERSONALIZADO: CARD ESTADÍSTICAS
// ----------------------------------
class StatCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;
  final Color bgColor;
  final Color iconColor;
  final Color textColor;

  const StatCard({
    super.key,
    required this.icon,
    required this.title,
    required this.value,
    required this.bgColor,
    required this.iconColor,
    required this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 60,
      decoration: BoxDecoration(
        color: bgColor, // El color base de tu contenedor
        borderRadius: BorderRadius.circular(20),
        // Aquí aplicamos las sombras para dar la ilusión de "hundimiento"
        boxShadow: [
          // Sombra oscura (la que quieres que dé la sensación de ser el "brillo" con sombra)
          BoxShadow(
            color: Colors.black.withOpacity(0.4), // Sombra más pronunciada
            offset: const Offset(2, 2), // Desplazamiento hacia abajo y derecha
            blurRadius: 6,
            spreadRadius:
                -3, // Un spread negativo para que la sombra se vea "interna"
          ),
          // Sombra de luz (para realzar el borde superior/izquierdo)
          BoxShadow(
            color: Colors.white.withOpacity(0.7), // Color de luz
            offset:
                const Offset(-2, -2), // Desplazamiento hacia arriba e izquierda
            blurRadius: 6,
            spreadRadius:
                -3, // Un spread negativo para que la luz también se vea "interna"
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        // No necesitamos un Container interno separado para la sombra si la aplicamos directamente.
        // El padding y el contenido van directamente aquí.
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Icon(icon, size: 35, color: iconColor),
              const SizedBox(width: 15),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                        color: textColor),
                  ),
                  Text(value, style: TextStyle(fontSize: 11, color: textColor)),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
