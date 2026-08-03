import 'package:flutter/material.dart';

class NosotrosScreen extends StatelessWidget {
  const NosotrosScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          '¿Quiénes Somos?',
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: const Color(0xFF4E342E),
        iconTheme: const IconThemeData(
          color: Colors.white, // Flecha de retroceso en blanco brillante
        ),
      ),
      body: Container(
        color: const Color(0xFFFDFBF7), // Fondo suave
        padding: const EdgeInsets.all(24.0),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const CircleAvatar(
                radius: 40,
                backgroundColor: Color(0xFF8D6E63),
                child: Icon(Icons.store, size: 40, color: Colors.white),
              ),
              const SizedBox(height: 20),
              const Text(
                'Antojados 🍴',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF4E342E),
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'En Antojados convertimos tus ganas de comer en experiencias inolvidables. Ofrecemos productos frescos, deliciosos y preparados con amor, ideales para acompañar tus momentos del día.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  color: Color(0xFF5D4037), // Tono marrón oscuro para máxima legibilidad
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'Desde nuestros pancerottis hasta jugos naturales, cada bocado está pensado para brindarte energía, sabor y felicidad.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14,
                  color: Color(0xFF6D4C41), // Color corregido para que se vea claro y nítido
                  height: 1.4,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}