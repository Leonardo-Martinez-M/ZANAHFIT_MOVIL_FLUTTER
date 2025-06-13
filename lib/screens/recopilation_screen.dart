import 'package:flutter/material.dart';

class RecopilationScreen extends StatefulWidget {
  const RecopilationScreen({super.key});

  @override
  State<RecopilationScreen> createState() => _RecopilationScreenState();
}

class _RecopilationScreenState extends State<RecopilationScreen> {
  final TextEditingController _estaturaController = TextEditingController();
  final TextEditingController _pesoController = TextEditingController();
  final TextEditingController _imcController = TextEditingController();

  void _calcularIMC() {
    final estatura = double.tryParse(_estaturaController.text);
    final peso = double.tryParse(_pesoController.text);

    if (estatura != null && peso != null && estatura > 0) {
      final imc = peso / (estatura * estatura);
      _imcController.text = imc.toStringAsFixed(2);
    } else {
      _imcController.text = '';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6D7A9),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 60),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Text(
                "Queremos saber más de ti",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 42.0,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              const SizedBox(height: 20.0),
              const Text(
                "Para brindarte la mejor experiencia necesitamos que nos proporciones los siguientes datos",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16.0),
              ),
              const SizedBox(height: 30.0),

              // Estatura
              TextField(
                controller: _estaturaController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: "Estatura (m)",
                  border: OutlineInputBorder(),
                ),
                onChanged: (_) => _calcularIMC(),
              ),
              const SizedBox(height: 20.0),

              // Peso
              TextField(
                controller: _pesoController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: "Peso (kg)",
                  border: OutlineInputBorder(),
                ),
                onChanged: (_) => _calcularIMC(),
              ),
              const SizedBox(height: 30.0),

              const Text(
                "Por favor verifica antes de mandar los datos",
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20.0),

              // IMC calculado (solo lectura)
              TextField(
                controller: _imcController,
                readOnly: true,
                decoration: const InputDecoration(
                  labelText: "Tu IMC (Índice de masa corporal)",
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 30.0),

              // Botón continuar
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    // Aquí podrías hacer validaciones o navegar a otra pantalla
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFE48124),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(50),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                  child: const Text(
                    'SIGUIENTE',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
