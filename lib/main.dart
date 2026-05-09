// main.dart — V4

import 'package:flutter/material.dart';
import 'screens/PsiOuPac.dart';
import 'screens/Home/TelaHome.dart';
import 'screens/TelaDeComoEstaSeSentindo.dart';
import 'screens/Psicologo/TelaPsicologoHome.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const PsiOuPac(),
      routes: {
        '/home':              (context) => const TelaInicial(),
        '/comoEstaSeSentindo': (context) => const TelaDeComoEstaSeSentindo(),
        '/homePsicologo':     (context) => const TelaPsicologoHome(),
      },
    );
  }
}