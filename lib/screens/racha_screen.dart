import 'package:flutter/material.dart';
import 'package:health/health.dart';

class NewScreen extends StatefulWidget {
  final String userEmail;
  const NewScreen({super.key, required this.userEmail});

  @override
  State<NewScreen> createState() => _NewScreenState();
}

class _NewScreenState extends State<NewScreen> {
  final Health _health = Health();
  int _pasos = 0;

  @override
  void initState() {
    super.initState();
    _initHealth();
  }

  Future<void> _initHealth() async {
    await _health.configure();
    _obtenerPasos();
  }

  Future<void> _obtenerPasos() async {
    final types = <HealthDataType>[HealthDataType.STEPS];
    final now = DateTime.now();
    final start = now.subtract(const Duration(days: 1));

    final granted = await _health.requestAuthorization(types,
      permissions: types.map((_) => HealthDataAccess.READ).toList(),
    );

    if (!granted) {
      debugPrint('Permiso denegado');
      return;
    }

    try {
      final data = await _health.getHealthDataFromTypes(
        types: types, startTime: start, endTime: now);
      final total = data.fold<int>(
        0, (sum, d) => sum + (d.value is num ? (d.value as num).toInt() : 0));

      setState(() => _pasos = total);
    } catch (e) {
      debugPrint('Error al obtener pasos: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    final user = widget.userEmail;
    return Scaffold(
      backgroundColor: const Color(0xFFF6D7A9),
      body: SafeArea(
        child: Column(
          children: [
            Row(
              children: [
                const CircleAvatar(radius: 24, backgroundImage: AssetImage('assets/logo.png')),
                const SizedBox(width: 10),
                Text.rich(
                  TextSpan(
                    children: [
                      const TextSpan(text: 'Bienvenido, ', style: TextStyle(fontFamily: 'Anton', fontSize: 16)),
                      TextSpan(text: user, style: const TextStyle(fontFamily: 'Anton', fontSize: 16, color: Color(0xFF476A39))),
                    ],
                  ),
                )
              ],
            ),
            const SizedBox(height: 20),
            Center(
              child: Container(
                width: 180,
                height: 180,
                decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: Colors.brown.shade300, width: 8)),
                child: Center(child: Text('$_pasos\npasos', textAlign: TextAlign.center, style: const TextStyle(fontFamily: 'Anton', fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFF476A39)))),
              ),
            ),
            const SizedBox(height: 20),
            Text.rich(
              TextSpan(
                children: [
                  const TextSpan(text: 'Buen Comienzo, ', style: TextStyle(fontFamily: 'Anton', fontSize: 16)),
                  TextSpan(text: user, style: const TextStyle(fontFamily: 'Anton', fontSize: 16, color: Color(0xFF476A39))),
                ],
              ),
            ),
            const SizedBox(height: 4),
            Text(
              _pasos > 0 ? '¡Ya registramos tu actividad de hoy!' : 'Aún no contamos con tus estadísticas',
              style: const TextStyle(fontSize: 14, fontFamily: 'Barlow'),
            ),
          ],
        ),
      ),
    );
  }
}

// ----------------------------------
// WIDGET: StatCard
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
                      color: textColor,
                    ),
                  ),
                  Text(
                    value,
                    style: TextStyle(
                      fontSize: 11,
                      color: textColor,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
