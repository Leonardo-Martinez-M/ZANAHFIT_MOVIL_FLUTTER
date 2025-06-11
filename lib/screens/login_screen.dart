import 'package:flutter/material.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
      ),
      body: Column(
        // mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(
            child: Column(
              children: [
Image.asset('assets/logo.png',),
                RichText(
                  text: TextSpan(
                    style: const TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'Roboto', 
                    ),
                    children: const [
                      TextSpan(
                        text: 'Zanah',
                        style: TextStyle(color: Color(0xFFF47C20), fontWeight: FontWeight.bold, fontSize: 32),
                      ),
                      TextSpan(
                        text: 'Fit',
                        style:
                            TextStyle(color: Color(0xFF35654D), fontWeight: FontWeight.bold, fontSize: 32), 
                      ),
                    ],
                  ),
                ),
          Text("¡Hola! Inicia sesión o regístrate para comenzar"),

              ],
            )
          
          )
        ],
      )
    );
  }
}
