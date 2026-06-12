// main.dart — V4

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'screens/PsiOuPac.dart';
import 'screens/Home/TelaHome.dart';
import 'screens/TelaDeComoEstaSeSentindo.dart';
import 'screens/Psicologo/TelaPsicologoHome.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  _esconderNavBar();
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.light,
    systemNavigationBarColor: Colors.transparent,
    systemNavigationBarIconBrightness: Brightness.light,
  ));
  runApp(const MainApp());
}

void _esconderNavBar() {
  SystemChrome.setEnabledSystemUIMode(
    SystemUiMode.manual,
    overlays: [SystemUiOverlay.top],
  );
}

class MainApp extends StatefulWidget {
  const MainApp({super.key});
  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  // Sempre que o sistema mostra a nav bar, esconde novamente após 2s
  @override
  void didChangeMetrics() {
    Future.delayed(const Duration(seconds: 2), _esconderNavBar);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const PsiOuPac(),
      builder: (context, child) {
        return MediaQuery(
          data: MediaQuery.of(context).copyWith(
            textScaler: TextScaler.noScaling,
          ),
          child: child!,
        );
      },
      routes: {
        '/home':              (context) => const TelaInicial(),
        '/comoEstaSeSentindo': (context) => const TelaDeComoEstaSeSentindo(),
        '/homePsicologo':     (context) => const TelaPsicologoHome(),
      },
    );
  }
}