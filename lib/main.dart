import 'package:flutter/material.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:zanah/screens/alimentos_Screen.dart';
import 'package:zanah/screens/default_screen.dart';
import 'package:zanah/screens/dieta_semanal_Screen.dart';
import 'package:zanah/screens/login_screen.dart';
import 'package:zanah/screens/racha_completa_screen.dart';
import 'package:zanah/screens/recopilation_screen.dart';
import 'package:zanah/screens/register_screen.dart';
import 'package:zanah/screens/splash_screen.dart';
//import 'screens/splash_screen.dart';
import 'screens/home_screen.dart'; // crea esta después

void main() async {
  //Fechas en formato de mexico
  WidgetsFlutterBinding.ensureInitialized();
  // Asegura que los widgets estén inicializados
  // Esta línea es la que resuelve el error:
  await initializeDateFormatting('es', null);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Mi App',
      initialRoute: '/splash_screen',
      routes: {
        '/': (context) => const RecopilationScreen(),
        // '/login': (context) => const LoginScreen(),
        // '/register': (context) => const RegisterScreen(),
        '/splash_creen': (context) => const SplashScreen(),
        // '/home': (context) => const HomeScreen(),
        '/recopilation': (context) => const RecopilationScreen(),
<<<<<<< HEAD
        // '/racha': (context) => const NewScreen()
=======
        //'/racha': (context) => const NewScreen(),
        '/racha': (context) => const RachaCompletaScreen(),
        '/default': (context) => const DefaultScreen(),
        '/alimentos': (context) => const AlimentosScreen(),
        '/dietas': (context) => const DietaSemanalScreen(),
>>>>>>> 557041ad38667e43deb9680a7531c341890098f8
      },
    );
  }
}
