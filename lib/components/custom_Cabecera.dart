import 'package:flutter/material.dart';

class CustomCabecera extends StatelessWidget {
  final String userName;

  const CustomCabecera({super.key, required this.userName});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const CircleAvatar(
          radius: 24,
          backgroundImage: AssetImage('assets/logo.png'),
          backgroundColor: Colors.transparent,
        ),
        const SizedBox(width: 10),
        Text.rich(
          TextSpan(
            children: [
              const TextSpan(
                text: 'Bienvenido, ',
                style: TextStyle(fontSize: 16, fontFamily: 'Anton'),
              ),
              TextSpan(
                text: userName,
                style: const TextStyle(
                  fontSize: 16,
                  color: Color(0xFF476A39),
                  fontFamily: 'Anton',
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
