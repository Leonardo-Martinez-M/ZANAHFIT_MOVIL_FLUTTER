import 'package:flutter/material.dart';
import 'dart:math' as math; // Importa math para usar pi

class CustomCirculo extends StatelessWidget {
  final int tiempo;
  final int distancia;
  final int calorias;

  const CustomCirculo({
    super.key,
    required this.tiempo,
    required this.distancia,
    required this.calorias,
  });

  @override
  Widget build(BuildContext context) {
    // Define los colores por cada variable
    final List<Color> activeColors = [];
    if (tiempo > 0)
      activeColors.add(const Color.fromARGB(255, 71, 106, 57)); // Tu verde
    if (distancia > 0)
      activeColors.add(const Color.fromARGB(255, 243, 165, 64)); // Tu amarillo
    if (calorias > 0)
      activeColors.add(const Color.fromARGB(255, 185, 86, 31)); // Tu naranja

    // Color predeterminado si no hay variables activas
    final defaultBorderColor = Colors.brown.shade300;

    final iconColor = activeColors.isEmpty ? Colors.brown.shade300 : Colors.red;

    return SizedBox(
      // Usamos SizedBox en lugar de Container para dimensiones fijas
      width: 180,
      height: 180,
      child: CustomPaint(
        painter: _CirculoBorderPainter(
          activeColors: activeColors,
          defaultColor: defaultBorderColor,
          strokeWidth: 8, // Ancho del borde
        ),
        child: Center(
          // Eliminamos 'const' aquí porque el color del icono es dinámico
          child: Icon(
            Icons.local_fire_department,
            size: 100,
            color: iconColor, // Usa el color del icono determinado
          ),
        ),
      ),
    );
  }
}

/// CustomPainter para dibujar el borde del círculo en segmentos
class _CirculoBorderPainter extends CustomPainter {
  final List<Color> activeColors;
  final Color defaultColor;
  final double strokeWidth;

  _CirculoBorderPainter({
    required this.activeColors,
    required this.defaultColor,
    required this.strokeWidth,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.width / 2) -
        (strokeWidth / 2); // Ajusta el radio para que el borde esté dentro
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap =
          StrokeCap.round; // Hace que los extremos de los arcos sean redondos

    if (activeColors.isEmpty) {
      // Si no hay variables activas, dibuja un círculo completo con el color por defecto
      paint.color = defaultColor;
      canvas.drawCircle(center, radius, paint);
    } else {
      // Calcula el ángulo para cada segmento (un tercio del círculo completo)
      final sweepAngle = (2 * math.pi) / 3;
      double startAngle = -math.pi / 2; // Empieza desde arriba (-90 grados)

      // Dibuja un segmento por cada color activo
      for (int i = 0; i < activeColors.length; i++) {
        paint.color = activeColors[i];
        canvas.drawArc(
          Rect.fromCircle(center: center, radius: radius),
          startAngle +
              (sweepAngle * i), // Ajusta el ángulo inicial para cada segmento
          sweepAngle,
          false, // No conecta al centro
          paint,
        );
      }
    }
  }

  @override
  bool shouldRepaint(covariant _CirculoBorderPainter oldDelegate) {
    // Repinta si los colores activos han cambiado
    return activeColors != oldDelegate.activeColors ||
        defaultColor != oldDelegate.defaultColor ||
        strokeWidth != oldDelegate.strokeWidth;
  }
}
