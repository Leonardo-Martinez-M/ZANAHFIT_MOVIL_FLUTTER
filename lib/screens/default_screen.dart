import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:zanah/components/custom_Cabecera.dart';
import 'package:zanah/components/custom_Navbar.dart';
import 'login_screen.dart';

class DefaultScreen extends StatelessWidget {
  DefaultScreen({super.key});

  void _logout(BuildContext context) {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const LoginScreen()),
    );
  }

  final List<String> _metasCompletadas = [
    "Has caminado 3 km hoy",
    "Has estado 3 días en racha",
    "Has tomado 2 litros de agua",
    "Completaste 5 entrenamientos",
    "Dormiste 8 horas anoche",
    "Has comido saludable 4 días seguidos",
    "Alcanzaste tu meta semanal de pasos",
    "Has hecho ejercicio 7 días este mes",
  ];

  @override
  Widget build(BuildContext context) {
    print('DefaultScreen: Construyendo la pantalla para prueba de visibilidad SVG...');

    return Scaffold(
      backgroundColor: const Color(0xFFF6D7A9),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const CustomCabecera(userName: 'LEO'),
              const SizedBox(height: 20),
              const Text(
                'Configurar perfil',
                style: TextStyle(
                  fontFamily: 'Barlow',
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 40),
              SizedBox(
                width: double.infinity,
                height: 220,
                child: ListView.builder(
                  itemCount: _metasCompletadas.length,
                  itemBuilder: (context, index) {
                    return ListTile(
                      leading: const Icon(Icons.check_circle, color: Color(0xFF33691E)),
                      title: Text(
                        _metasCompletadas[index],
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 20), // <-- Coma faltante solucionada aquí
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => _logout(context),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF33691E),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                  child: const Text(
                    "Cerrar sesión",
                    style: TextStyle(color: Colors.white),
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
