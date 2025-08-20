import 'package:flutter/material.dart';
import 'package:zanah/components/custom_Cabecera.dart';
import 'package:zanah/components/custom_Circulo_Luna.dart';
import 'package:zanah/components/custom_DiasDreems.dart';
import 'package:zanah/components/custom_HrsDreams.dart';
import 'package:zanah/components/custom_Navbar.dart';
// import 'package:flutter_svg/flutter_svg.dart'; // Importa la librería flutter_svg

class LunaScreen extends StatelessWidget {
  const LunaScreen({super.key});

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
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Cabecera
                const CustomCabecera(userName: 'Leonardo'),

                const SizedBox(height: 20),

                const Text(
                  'Mis horas de sueño',
                  style: TextStyle(
                    color: Color.fromARGB(255, 185, 86, 31),
                    fontSize: 18,
                    fontFamily: 'Anton',
                  ),
                ),

                const SizedBox(height: 20),

                const CustomCirculoLuna(),

                const SizedBox(height: 20),

                const CustomHrsdreams(horasDormidas: 7),

                const SizedBox(height: 40),


                const Text(
                  'Este es tu resumen Semanal',
                  style: TextStyle(
                    color: Color.fromARGB(255, 185, 86, 31),
                    fontSize: 14,
                    fontFamily: 'Anton',
                  ),
                ),

                const CustomDiasdreems(),

                const SizedBox(height: 20),


              ],
            ),
          ),
        ),
        bottomNavigationBar: const CustomBottomNavBar());
  }
}
