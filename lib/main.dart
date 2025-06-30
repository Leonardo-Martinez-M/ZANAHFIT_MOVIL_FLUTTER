import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:zanah/screens/Luna_Screen.dart';
import 'package:zanah/screens/alimentos_Screen.dart';
import 'package:zanah/screens/default_screen.dart';
import 'package:zanah/screens/dieta_semanal_Screen.dart';
import 'package:zanah/screens/racha_completa_screen.dart';
import 'package:zanah/screens/recopilation_screen.dart';
import 'package:zanah/screens/splash_screen.dart';

// 1. Crear una instancia global del plugin de notificaciones
final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
    FlutterLocalNotificationsPlugin();

// 2. FUNCIÓN ESTATICA / DE NIVEL SUPERIOR PARA MANEJAR NOTIFICACIONES EN SEGUNDO PLANO
// ¡Esto es CRUCIAL para el error que estás viendo!
// Debe ser una función de nivel superior (fuera de cualquier clase) o estática.
@pragma(
    'vm:entry-point') // Anotación necesaria para que Flutter pueda encontrarla en segundo plano
void notificationBackgroundHandler(NotificationResponse notificationResponse) {
  // Aquí puedes manejar la lógica cuando el usuario interactúa con una notificación
  // mientras la aplicación está en segundo plano o terminada.
  debugPrint(
      'Notificación de fondo tocada con payload: ${notificationResponse.payload}');
  // Evita operaciones complejas que dependan del contexto del widget aquí,
  // ya que la aplicación podría no estar completamente inicializada.
}

// 3. Función para inicializar las notificaciones
Future<void> _initializeNotifications() async {
  // Configuración para Android
  const AndroidInitializationSettings initializationSettingsAndroid =
      AndroidInitializationSettings('@mipmap/ic_launcher');

  // Configuración combinada para todas las plataformas
  const InitializationSettings initializationSettings = InitializationSettings(
    android: initializationSettingsAndroid,
  );

  // Inicializar el plugin con la configuración
  await flutterLocalNotificationsPlugin.initialize(
    initializationSettings,
    onDidReceiveNotificationResponse: (NotificationResponse response) async {
      // Este callback se activa cuando el usuario toca una notificación
      // mientras la aplicación está en primer plano.
      debugPrint(
          'Notificación en primer plano tocada con payload: ${response.payload}');
    },
    // ASIGNAR LA FUNCIÓN ESTÁTICA/DE NIVEL SUPERIOR AQUÍ
    onDidReceiveBackgroundNotificationResponse: notificationBackgroundHandler,
  );
}

void main() async {
  // Asegura que los widgets estén inicializados antes de cualquier llamada a métodos nativos
  WidgetsFlutterBinding.ensureInitialized();

  // Inicializar las notificaciones antes de correr la app
  await _initializeNotifications();

  // Fechas en formato de Mexico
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
        // '/racha': (context) => const NewScreen()
        //'/racha': (context) => const NewScreen(),
        '/racha': (context) => const RachaCompletaScreen(),
        '/default': (context) => const DefaultScreen(),
        '/alimentos': (context) => const AlimentosScreen(),
        '/dietas': (context) => const DietaSemanalScreen(),
        '/luna': (context) => const LunaScreen(),
      },
    );
  }
}
