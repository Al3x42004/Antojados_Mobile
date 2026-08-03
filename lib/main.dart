import 'package:flutter/material.dart';
import 'screens/bienvenida_screen.dart';

void main() {
  runApp(const AntojadosApp());
}

class AntojadosApp extends StatelessWidget {
  const AntojadosApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Antojados',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.brown,
        scaffoldBackgroundColor: const Color(0xFFFAF6F0),
        fontFamily: 'Poppins',
      ),
      home: const BienvenidaScreen(),
    );
  }
}