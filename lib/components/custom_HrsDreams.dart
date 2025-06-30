import 'package:flutter/material.dart';

class CustomHrsdreams extends StatelessWidget {
  final int horasDormidas;
  
  const CustomHrsdreams({
    super.key,
    required this.horasDormidas,
  });

  @override
  Widget build(BuildContext context) {
    return Center( // Centra el contenedor en la página
      child: Container(
        constraints: BoxConstraints(
          minWidth: 200,
          maxWidth: MediaQuery.of(context).size.width * 0.85, 
        ),
        padding: const EdgeInsets.fromLTRB(8, 10, 8, 20), // left, top, right, bottom
        margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
        decoration: BoxDecoration(
          color: const Color.fromARGB(255, 65, 65, 65),
          borderRadius: BorderRadius.circular(25),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.5),
              blurRadius: 8,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: IntrinsicWidth( // Hace que el contenedor se ajuste al contenido
          child: Column(
            mainAxisSize: MainAxisSize.min, // Solo ocupa el espacio necesario verticalmente
            children: [
              
              const SizedBox(height: 12),
              
              // Horas dormidas alineadas a la izquierda
              Align(
                alignment: Alignment.center,
                child: Row(
                  mainAxisSize: MainAxisSize.min, // Solo ocupa el espacio necesario
                  children: [
                    Icon(
                      Icons.bedtime,
                      color: Colors.white,
                      size: 16,
                    ),
                    const SizedBox(width: 12),
                    Text(
                      '$horasDormidas horas',
                      style: TextStyle(
                        fontSize: 16,
                        fontFamily: 'Barlow',
                        color: Colors.white,
                        fontWeight: FontWeight.normal,
                      ),
                    ),
                  ],
                ),
              ),
              
              // Mensaje basado en las horas alineado a la izquierda
              const SizedBox(height: 8),
              Align(
                alignment: Alignment.center,
                child: Text(
                  _getMensajeSueno(horasDormidas),
                  style: TextStyle(
                    fontSize: 12,
                    fontFamily: 'Barlow',
                    color: Colors.white,
                    fontStyle: FontStyle.normal,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
  
  // Función para obtener mensaje según las horas de sueño
  String _getMensajeSueno(int horas) {
    if (horas < 4) {
      return 'Necesitas más descanso 😴';
    } else if (horas >= 4 && horas < 6) {
      return 'Poco descanso, intenta dormir más 💤';
    } else if (horas >= 6 && horas <= 8) {
      return '¡Excelente descanso! 😊';
    } else {
      return 'Demasiado sueño, ¿todo bien? 😅';
    }
  }
}