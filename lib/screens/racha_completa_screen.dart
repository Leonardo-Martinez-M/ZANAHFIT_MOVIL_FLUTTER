import 'dart:async';
import 'package:flutter/material.dart';
//import 'package:flutter_local_notifications/flutter_local_notifications.dart';
//import 'package:zanah/main.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:zanah/components/custom_Cabecera.dart';
import 'package:zanah/components/custom_Circulo.dart';
import 'package:zanah/components/custom_Grafica.dart';
import 'package:zanah/components/custom_Navbar.dart';
import 'package:zanah/components/custom_Notificacion_Service.dart';

class RachaCompletaScreen extends StatefulWidget {
  const RachaCompletaScreen({super.key});

  @override
  State<RachaCompletaScreen> createState() => _RachaCompletaScreenState();
}

class _RachaCompletaScreenState extends State<RachaCompletaScreen> {
  //Se inicilizan los valores en 0
  int _tiempo = 0;
  int _distancia = 0;
  int _calorias = 0;
  String _userName = 'Leonardo';
  int _metaSemanalPasos = 0;
  String _estadisticasMensaje = 'Aun no contamos con tus estadísticas';

  Timer? _timer; // Para controlar el temporizador

//Funcion que carga los datos despues de 60 segundos
  @override
  void initState() {
    super.initState();
    _requestNotificationPermission();
    _timer = Timer(const Duration(seconds: 60), () {
      _cargarDatosActividad();
    });
  }

  @override
  void dispose() {
    _timer?.cancel(); // Cancelar el temporizador para evitar fugas de memoria
    super.dispose();
  }

  // Función para solicitar permiso de notificaciones (específico para Android 13+)
  Future<void> _requestNotificationPermission() async {
    if (await Permission.notification.request().isDenied) {
      debugPrint("Permiso de notificación denegado.");
    }
  }

  void _cargarDatosActividad() {
    setState(() {
      _tiempo = 5;
      _distancia = 500;
      _calorias = 50;
      _userName = 'Leonardo';
      _metaSemanalPasos = 10000;
    });

    if (_distancia > 0) {
      _estadisticasMensaje = '¡Tus últimas estadísticas ya están disponibles!';
    } else {
      _estadisticasMensaje = '¡Aun no contamos con tus estadísticas!';
    }

    // Lógica para enviar notificación si la distancia supera los 400 pasos.
    if (_distancia > 400) {
      CustomNotificacionService.showDistanceNotification();
    }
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
              Text(
                _estadisticasMensaje,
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
                        size: 35, // Tamaño del icono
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
                        size: 35, // Tamaño del icono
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
                        size: 35, // Tamaño del icono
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
                  color: const Color.fromRGBO(161, 136, 127, 1.0),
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
  final Color iconColor;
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
              const SizedBox(width: 5),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 10,
                        color: textColor),
                  ),
                  Text(value, style: TextStyle(fontSize: 8, color: textColor)),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
