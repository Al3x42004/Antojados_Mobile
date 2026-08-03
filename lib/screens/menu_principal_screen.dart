import 'package:flutter/material.dart';
import 'productos_screen.dart';
import 'nosotros_screen.dart';

class MenuPrincipalScreen extends StatelessWidget {
  const MenuPrincipalScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Antojados - Menú Principal',
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: const Color(0xFF4E342E),
        iconTheme: const IconThemeData(
          color: Colors.white,
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 12.0),
            child: Text(
              '¿Qué deseas hacer hoy?',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color(0xFF4E342E),
              ),
            ),
          ),
          Card(
            elevation: 3,
            margin: const EdgeInsets.symmetric(vertical: 8),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            child: ListTile(
              leading: const CircleAvatar(
                backgroundColor: Color(0xFF8D6E63),
                child: Icon(Icons.fastfood, color: Colors.white),
              ),
              title: const Text('Ver Productos y Pedidos',
                  style: TextStyle(fontWeight: FontWeight.bold)),
              subtitle: const Text('Explora pancerottis, gelatinas y jugos naturales.'),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => const ProductosScreen()),
                );
              },
            ),
          ),
          Card(
            elevation: 3,
            margin: const EdgeInsets.symmetric(vertical: 8),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            child: ListTile(
              leading: const CircleAvatar(
                backgroundColor: Color(0xFF8D6E63),
                child: Icon(Icons.info, color: Colors.white),
              ),
              title: const Text('¿Quiénes Somos?',
                  style: TextStyle(fontWeight: FontWeight.bold)),
              subtitle: const Text('Conoce nuestra historia y propuesta de valor.'),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => const NosotrosScreen()),
                );
              },
            ),
          ),
        ],
      ),
      bottomNavigationBar: Container(
        color: const Color(0xFF3E2723),
        padding: const EdgeInsets.all(12),
        child: const Text(
          '© 2026 Antojados - Todos los derechos reservados',
          textAlign: TextAlign.center,
          style: TextStyle(color: Colors.white70, fontSize: 12),
        ),
      ),
    );
  }
}