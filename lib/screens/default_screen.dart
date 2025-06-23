import 'package:flutter/material.dart';
import 'package:zanah/components/custom_Cabecera.dart';
import 'package:zanah/components/custom_Navbar.dart';

class DefaultScreen extends StatelessWidget {
  const DefaultScreen({super.key});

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
                const CustomCabecera(userName: 'LEO'),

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
                // Espacio
              ],
            ),
          ),
        ),
        // NAVBAR
        bottomNavigationBar: const CustomBottomNavBar());
  }
}
