import 'package:flutter/material.dart';
import 'dart:math' as math; // Importa math para usar pi

class CustomCirculoLuna extends StatelessWidget {
  const CustomCirculoLuna({
    super.key
  });

  @override
  Widget build(BuildContext context) {
    // Define el color predeterminado para el borde.
    final defaultBorderColor = const Color.fromARGB(255, 73, 58, 68);
    // Define el color predeterminado para el fondo.
    final defaultBackgroundColor =const Color.fromARGB(255, 73, 58, 68);

    return SizedBox(
      width: 200,
      height: 200,
      child: CustomPaint(
        // Pasa el color del borde y el color del fondo al pintor
        painter: _CirclePainter(
          borderColor: defaultBorderColor,
          backgroundColor: defaultBackgroundColor, // Aquí le pasamos el color de fondo
        ),
        child: Center(
  child: Container(
    decoration: BoxDecoration(
      shape: BoxShape.circle,
      boxShadow: [
        BoxShadow(
          color: Colors.white.withOpacity(0.5),
          blurRadius: 20,
          spreadRadius: 5,
        ),
        BoxShadow(
          color: Colors.white.withOpacity(0.3),
          blurRadius: 40,
          spreadRadius: 10,
        ),
      ],
    ),
    child: Transform.translate(
      offset: Offset(0, 0),
      child: Text(
        '🌕',
        style: TextStyle(
          fontSize: 140,
          color: const Color.fromARGB(255, 255, 255, 255),
          height: 1.0,
        ),
      ),
    ),
  ),
),
      ),
    );
  }
}

class _CirclePainter extends CustomPainter {
  final Color borderColor;
  final double borderWidth;
  final Color backgroundColor; // Nueva propiedad para el color de fondo

  _CirclePainter({
    required this.borderColor,
    this.borderWidth = 8.0,
    required this.backgroundColor, // Hacemos el color de fondo requerido
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = math.min(size.width / 2, size.height / 2);

    // 1. Crea un pincel para dibujar el fondo (relleno).
    final fillPaint = Paint()
      ..color = backgroundColor // El color de fondo
      ..style = PaintingStyle.fill; // Dibuja un círculo relleno

    // 2. Dibuja el círculo de fondo.
    canvas.drawCircle(center, radius, fillPaint);

    // 3. Crea un pincel para dibujar el borde.
    final borderPaint = Paint()
      ..color = borderColor // El color del borde
      ..style = PaintingStyle.stroke // Solo dibuja el contorno
      ..strokeWidth = borderWidth; // El grosor del borde

    // 4. Dibuja el círculo del borde.
    // Restamos la mitad del ancho del borde para que el borde se dibuje hacia adentro,
    // y no se salga del tamaño del SizedBox.
    canvas.drawCircle(center, radius - borderWidth / 2, borderPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    // Solo vuelve a dibujar si el color del borde, el ancho del borde o el color de fondo cambian.
    return oldDelegate is _CirclePainter &&
        (oldDelegate.borderColor != borderColor ||
            oldDelegate.borderWidth != borderWidth ||
            oldDelegate.backgroundColor != backgroundColor); // Agregamos la comparación del color de fondo
  }
}