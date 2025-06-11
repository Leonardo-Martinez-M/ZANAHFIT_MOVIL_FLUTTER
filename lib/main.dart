import 'package:flutter/material.dart';
import 'package:zanah/screens/login_screen.dart';
import 'package:zanah/screens/register_screen.dart';
import 'screens/splash_screen.dart';
import 'screens/home_screen.dart'; // crea esta después

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Mi App',
      initialRoute: '/',
      routes: {
        '/': (context) => const SplashScreen(),
        '/home': (context) => const LoginScreen(),
        '/register': (context) => const RegisterScreen()
      },
    );
  }
}
