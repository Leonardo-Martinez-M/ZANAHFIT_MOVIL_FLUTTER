import 'package:flutter/material.dart';
import 'package:zanah/components/custom_Cabecera.dart';
import 'package:zanah/components/custom_Circulo.dart';
import 'package:zanah/components/custom_Grafica.dart';
import 'package:zanah/components/custom_Navbar.dart';

class RachaCompletaScreen extends StatefulWidget {
  const RachaCompletaScreen({super.key});

  @override
  State<RachaCompletaScreen> createState() => _RachaCompletaScreenState();
}

class _RachaCompletaScreenState extends State<RachaCompletaScreen> {
  int _tiempo = 0;
  int _distancia = 0;
  int _calorias = 0;
  String _userName = 'Leonardo';
  int _metaSemanalPasos = 0;

  @override
  void initState() {
    super.initState();
    _cargarDatosActividad();
  }

  void _cargarDatosActividad() {
    setState(() {
      _tiempo = 75;
      _distancia = 7;
      _calorias = 450;
      _userName = 'Leo';
      _metaSemanalPasos = 10000;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6D7A9),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomCabecera(userName: _userName),
              const SizedBox(height: 20),
              Center(
                child: CustomCirculo(
                  tiempo: _tiempo,
                  distancia: _distancia,
                  calorias: _calorias,
                ),
              ),
              const SizedBox(height: 20),
              Text.rich(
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
                      text: '$_userName',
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
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: StatCard(
                      icon: Icon(
                        Icons
                            .local_fire_department, // Icono de fuego de Material Design
                        color: Color.fromARGB(255, 255, 255,
                            255), // Usando el iconColor de StatCard
                        size: 40, // Tamaño del icono
                      ),
                      title: 'Calorías',
                      value: '$_calorias kcal',
                      bgColor: Color.fromARGB(255, 185, 86, 31),
                      iconColor: Color.fromARGB(255, 255, 255, 255),
                      textColor: Color.fromARGB(255, 255, 255, 255),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: StatCard(
                      icon: Icon(
                        Icons
                            .directions_walk, // Icono de pasos de Material Design
                        color: Color.fromARGB(
                            255, 34, 31, 26), // Usando el iconColor de StatCard
                        size: 40, // Tamaño del icono
                      ),
                      title: 'Distancia',
                      value: '$_distancia pasos',
                      bgColor: Color.fromARGB(255, 243, 165, 64),
                      iconColor: Color.fromARGB(255, 34, 31, 26),
                      textColor: Color.fromARGB(255, 34, 31, 26),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: StatCard(
                      icon: Icon(
                        Icons
                            .access_time_filled, // Icono de reloj de Material Design
                        color: Color.fromARGB(255, 255, 255,
                            255), // Usando el iconColor de StatCard
                        size: 40, // Tamaño del icono
                      ),
                      title: 'Tiempo',
                      value: '$_tiempo minutos',
                      bgColor: Color.fromARGB(255, 71, 106, 57),
                      iconColor: Color.fromARGB(255, 254, 254, 254),
                      textColor: Color.fromARGB(255, 255, 255, 255),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 25),
              const Text(
                'Estadísticas',
                style: TextStyle(
                  fontSize: 18,
                  fontFamily: 'Anton',
                ),
              ),
              const SizedBox(height: 15),
              Text.rich(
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
                      text: '$_metaSemanalPasos pasos',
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
                  tiempo: _tiempo,
                  distancia: _distancia,
                  calorias: _calorias,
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

// ----------------------------------
// WIDGET PERSONALIZADO: CARD ESTADÍSTICAS
// ----------------------------------
class StatCard extends StatelessWidget {
  final Widget icon; // Este tipo es correcto para aceptar cualquier Widget
  final String title;
  final String value;
  final Color bgColor;
  final Color
      iconColor; // Este color se pasa a los hijos del icono si es un Icon o SvgPicture
  final Color textColor;

  const StatCard({
    super.key,
    required this.icon,
    required this.title,
    required this.value,
    required this.bgColor,
    required this.iconColor, // Mantenemos iconColor porque lo puedes usar para Icon y SvgPicture
    required this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 60,
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.4),
            offset: const Offset(2, 2),
            blurRadius: 6,
            spreadRadius: -3,
          ),
          BoxShadow(
            color: Colors.white.withOpacity(0.7),
            offset: const Offset(-2, -2),
            blurRadius: 6,
            spreadRadius: -3,
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              icon, // Se renderiza directamente el Widget que se le pasa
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
