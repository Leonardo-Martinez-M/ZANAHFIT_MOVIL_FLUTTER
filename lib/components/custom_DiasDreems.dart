import 'package:flutter/material.dart';

class CustomDiasdreems extends StatelessWidget {
  final int numberOfWeeks;
  final DateTime? currentDate; // Nueva variable para la fecha actual
  final DateTime? startDate;   // Fecha de inicio del programa (primera semana)
  
  const CustomDiasdreems({
    super.key,
    this.numberOfWeeks = 4,
    this.currentDate,        // Si no se proporciona, usa DateTime.now()
    this.startDate,          // Si no se proporciona, calcula automáticamente
  });

  @override
  Widget build(BuildContext context) {
    final days = ['D', 'L', 'M', 'M', 'J', 'V', 'S'];
    
    // Usar la fecha proporcionada o la actual
    final now = currentDate ?? DateTime.now();
    
    // Calcular la fecha de inicio si no se proporciona
    // Por defecto, asume que la primera semana comenzó hace numberOfWeeks-1 semanas
    final programStartDate = startDate ?? now.subtract(Duration(days: (numberOfWeeks - 2) * 7));
    
    // Función para obtener el color según el estado del día
    Color getDayColor(int weekIndex, int dayIndex) {
      // Calcular la fecha específica de este día
      final weekStartDate = programStartDate.add(Duration(days: weekIndex * 7));
      
      // Encontrar el domingo de esa semana (inicio de semana)
      final sundayOfWeek = weekStartDate.subtract(Duration(days: weekStartDate.weekday % 7));
      
      // Calcular la fecha del día específico (dayIndex 0=Domingo, 1=Lunes, etc.)
      final dayDate = sundayOfWeek.add(Duration(days: dayIndex));
      
      // Comparar con la fecha actual (solo fecha, sin hora)
      final currentDateOnly = DateTime(now.year, now.month, now.day);
      final dayDateOnly = DateTime(dayDate.year, dayDate.month, dayDate.day);
      
      if (dayDateOnly.isBefore(currentDateOnly)) {
        // Día pasado
        return Color.fromRGBO(155, 155, 154, 0.6); // Naranja opaco
      } else if (dayDateOnly.isAtSameMomentAs(currentDateOnly)) {
        // Día actual
        return Color.fromRGBO(81, 81, 81, 1); // Verde fuerte
      } else {
        // Día futuro
        return Color.fromRGBO(76, 95, 63, 0.6); // Verde opaco
      }
    }
    
    // Generar títulos de semanas con fechas
    List<Map<String, String>> generateWeeks() {
      List<Map<String, String>> weeks = [];
      for (int i = 0; i < numberOfWeeks; i++) {
        final weekStartDate = programStartDate.add(Duration(days: i * 7));
        final sundayOfWeek = weekStartDate.subtract(Duration(days: weekStartDate.weekday % 7));
        final saturdayOfWeek = sundayOfWeek.add(Duration(days: 6));
        
        String weekTitle = 'Semana ${i + 1}';
        String dateRange = '${sundayOfWeek.day}/${sundayOfWeek.month} - ${saturdayOfWeek.day}/${saturdayOfWeek.month}';
        
        weeks.add({
          'title': weekTitle,
          'dateRange': dateRange,
        });
      }
      return weeks;
    }

    final weeks = generateWeeks();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        const SizedBox(height: 20),
        
        // Genera el número de semanas especificado
        ...weeks.asMap().entries.map((entry) {
          int weekIndex = entry.key;
          Map<String, String> week = entry.value;
          
          return Column(
            children: [
              Align(
                alignment: Alignment.centerLeft,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      week['title']!,
                      style: TextStyle(
                        fontSize: 14,
                        fontFamily: 'Barlow',
                        color: Color.fromRGBO(228, 129, 36, 1),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: List.generate(days.length, (dayIndex) {
                  return Container(
                    width: 30,
                    height: 30,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: getDayColor(weekIndex, dayIndex),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      days[dayIndex],
                      style: TextStyle(
                        color: getDayColor(weekIndex, dayIndex) == Color.fromRGBO(155, 155, 154, 0.6) 
                            ? Colors.black  // Texto negro para días pasados (gris claro)
                            : Colors.white, // Texto blanco para otros días
                        fontFamily: 'Anton',
                        fontSize: 14, 
                        fontWeight: FontWeight.normal,
                      ),
                    ),
                  );
                }),
              ),
              const SizedBox(height: 20),
            ],
          );
        }).toList(),
      ],
    );
  }
}