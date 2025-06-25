import 'package:flutter/material.dart';

class CustomCalendario extends StatelessWidget {
  const CustomCalendario({super.key});

  @override
  Widget build(BuildContext context) {
    final days = ['D', 'L', 'M', 'M', 'J', 'V', 'S'];
    final numbers = [19, 20, 21, 22, 23, 24, 25];

    // Simula que hoy es el día 21
    final todayNumber = 21;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        const Text.rich(
          TextSpan(
            children: [
              TextSpan(
                text: 'Plan semanal (semana 1)  ',
                style: TextStyle(
                  fontSize: 14,
                  fontFamily: 'Barlow',
                  color: Color.fromARGB(255, 185, 86, 31),
                  fontWeight: FontWeight.bold,
                ),
              ),
              TextSpan(
                text: 'Junio',
                style: TextStyle(
                  fontSize: 14,
                  color: Color(0xFF476A39),
                  fontFamily: 'Barlow',
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: List.generate(days.length, (index) {
            final dayNumber = numbers[index];

            // Determina estado del día
            Color bgColor;
            Color textColor;

            if (dayNumber == todayNumber) {
              // Hoy
              bgColor = const Color.fromRGBO(71, 106, 57, 1); // verde
              textColor = Colors.white;
            } else if (dayNumber < todayNumber) {
              // Ya pasó
              bgColor = const Color.fromRGBO(185, 86, 31, .50); // naranja claro
              textColor = const Color.fromARGB(255, 255, 255, 255);
            } else {
              // Futuro
              bgColor =
                  const Color.fromRGBO(71, 106, 57, .50); // naranja fuerte
              textColor = Colors.black;
            }

            return Column(
              children: [
                Container(
                  width: 30,
                  height: 30,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: bgColor,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    days[index],
                    style: TextStyle(
                      color: textColor,
                      fontFamily: 'Anton',
                      fontSize: 14,
                    ),
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  '${numbers[index]}',
                  style: const TextStyle(
                    fontSize: 12,
                    fontFamily: 'Anton',
                    color: Colors.black,
                  ),
                ),
              ],
            );
          }),
        ),
      ],
    );
  }
}
