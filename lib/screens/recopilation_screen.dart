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
      backgroundColor: Color.fromARGB(255, 255, 255, 255),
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
                decoration: InputDecoration(
                  hintText: 'Estatura (m)',
                  hintStyle: const TextStyle(color: Colors.grey),
                  filled: true,
                  fillColor: const Color.fromARGB(255, 233, 233, 233),
                  contentPadding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide.none, // sin borde visible
                  ),
                  
                ),
                controller: _estaturaController,
                onChanged: (value) => _calcularIMC(),
              ),

              const SizedBox(height: 20.0),

              // Peso
              TextField(
                decoration: InputDecoration(
                  hintText: 'Peso (kg)',
                  hintStyle: const TextStyle(color: Colors.grey),
                  filled: true,
                  fillColor: const Color.fromARGB(255, 233, 233, 233),
                  contentPadding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide.none, // sin borde visible
                  ),
                ),
                controller: _pesoController,
                onChanged: (value) => _calcularIMC(),
              ),
              const SizedBox(height: 30.0),

              const SizedBox(height: 20.0),

              // IMC calculado (solo lectura)
           TextField(
            controller: _imcController,
            readOnly: true,
                decoration: InputDecoration(
                  hintText: 'Estatura (m)',
                  hintStyle: const TextStyle(color: Colors.grey),
                  filled: true,
                  fillColor: const Color.fromARGB(255, 233, 233, 233),
                  contentPadding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide.none, // sin borde visible
                  ),
                ),
              ),

              const Text(
                "Por favor verifica antes de mandar los datos",
                textAlign: TextAlign.center,
              ),
              const SizedBox(
                height: 40.0,
              ),
              // Botón continuar
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                   onPressed: () {
                            Navigator.pushNamed(context, '/racha');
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
