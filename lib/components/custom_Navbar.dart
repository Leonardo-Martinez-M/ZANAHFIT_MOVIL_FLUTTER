import 'package:flutter/material.dart';
import 'package:zanah/components/custom_RutasNavb.dart';

class CustomBottomNavBar extends StatelessWidget {
  const CustomBottomNavBar({super.key});

  @override
  Widget build(BuildContext context) {
    final route = ModalRoute.of(context)?.settings.name;
    final currentIndex = getNavbarRutas(route);

    return ClipRRect(
      borderRadius: const BorderRadius.only(
        topLeft: Radius.circular(20),
        topRight: Radius.circular(20),
      ),
      child: BottomNavigationBar(
        backgroundColor: const Color(0xFF476A39),
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.white60,
        unselectedFontSize: 25,
        currentIndex: currentIndex,
        type: BottomNavigationBarType.fixed,
        onTap: (index) {
          switch (index) {
            case 0:
              Navigator.pushReplacementNamed(context, '/alimentos');
              break;
            case 1:
              Navigator.pushReplacementNamed(context, '/luna');
              break;
            case 2:
              Navigator.pushReplacementNamed(context, '/racha');
              break;
            case 3:
              Navigator.pushReplacementNamed(context, '/default');
              break;
            //case 4:
            //    Navigator.pushReplacementNamed(context, '/default');
            //    break;
          }
        },
        items: List.generate(4, (index) {
          IconData icon;
          switch (index) {
            case 0:
              icon = Icons.local_dining;
              break;
            case 1:
              icon = Icons.bedtime;
              icon = Icons.nightlight;
              break;
            case 2:
              icon = Icons.local_fire_department;
              break;
            case 3:
              icon = Icons.calendar_today;
              break;
              icon = Icons.face;
              break;
            //case 4:
            //  icon = Icons.fitness_center;
            //  break;
            default:
              icon = Icons.help;
          }

          return BottomNavigationBarItem(
            icon: index == currentIndex
                ? CircleAvatar(
                    // Si es el ítem seleccionado, el fondo será verde, de lo contrario transparente
                    backgroundColor: const Color.fromARGB(255, 139, 208, 112),
                    radius: 20,

                    child: Icon(icon, size: 25, color: Colors.white),
                  )
                : Icon(icon),
            label: '',
          );
        }),
      ),
    );
  }
}
