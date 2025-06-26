import 'package:flutter/material.dart';
import 'package:zanah/components/custom_Cabecera.dart';
import 'package:zanah/components/custom_Navbar.dart';
import 'package:flutter_svg/flutter_svg.dart'; // Importa la librería flutter_svg

class DefaultScreen extends StatelessWidget {
  const DefaultScreen({super.key});

  @override
  Widget build(BuildContext context) {
    print(
        'DefaultScreen: Construyendo la pantalla para prueba de visibilidad SVG...');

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
                const CustomCabecera(userName: 'LEO'),

                const SizedBox(height: 20),

                const Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: 'PROCESO DE CREACION',
                        style: TextStyle(
                          fontFamily: 'Barlow',
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
        bottomNavigationBar: const CustomBottomNavBar());
  }
}
