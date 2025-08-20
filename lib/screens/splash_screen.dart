import 'package:flutter/material.dart';
import 'dart:async';
import 'package:flutter_svg/flutter_svg.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    Timer(const Duration(seconds: 5), () {
      const bool logeado = false;
      if (logeado) {
        Navigator.pushReplacementNamed(context, '/login');
      } else {
        Navigator.pushReplacementNamed(context, '/login');
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6D7A9),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(
            child: Column(
              children: [
                  SvgPicture.asset(
            'assets/zanahfitLogoX100.svg',
            height: 300,
          ),
                const SizedBox(height: 20),
                RichText(
                  text: const TextSpan(
                    style:  TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'Roboto', 
                    ),
                    children: [
                      TextSpan(
                        text: 'Zanah',
                        style: TextStyle(color: Color(0xFFF47C20), fontWeight: FontWeight.bold, fontSize: 64),
                      ),
                      TextSpan(
                        text: 'Fit',
                        style:
                            TextStyle(color: Color(0xFF35654D), fontWeight: FontWeight.bold, fontSize: 64), 
                      ),
                    ],
                  ),
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}
