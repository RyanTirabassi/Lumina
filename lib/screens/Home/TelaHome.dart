// lib/screens/Home/TelaHome.dart - V8

import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'home_widgets.dart';
import 'home_header.dart';
import 'home_cards.dart';
import 'modal_ajuda.dart';
import '../Ranking/Conquistas.dart';
import '../../chat/Historias.dart';
import '../Diary/Diario.dart';
import '../Exercicios/meditacao.dart';

class TelaInicial extends StatefulWidget {
  const TelaInicial({super.key});
  @override
  TelaInicialState createState() => TelaInicialState();
}

class TelaInicialState extends State<TelaInicial> {
  int _navIndex = 0;
  String _nomeUsuario = 'Felipe';
  String _sobrenomeUsuario = '';
  String _emailUsuario = '';
  String? _fotoPath;

  @override
  void initState() {
    super.initState();
    _carregarNome();
    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
      systemNavigationBarColor: teal,
      systemNavigationBarIconBrightness: Brightness.dark,
    ));
  }

  Future<void> _carregarNome() async {
    final prefs = await SharedPreferences.getInstance();
    final json = prefs.getString('lumina_usuario');
    if (json != null) {
      final usu = jsonDecode(json) as Map<String, dynamic>;
      setState(() {
        _nomeUsuario      = usu['nome']      ?? 'Felipe';
        _sobrenomeUsuario = usu['sobrenome'] ?? '';
        _emailUsuario     = usu['email']     ?? '';
        _fotoPath         = prefs.getString('lumina_foto');
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final bp = MediaQuery.paddingOf(context).bottom;
    return Scaffold(
      backgroundColor: screenBg,
      extendBody: true,
      bottomNavigationBar: Theme(
        data: Theme.of(context).copyWith(canvasColor: Colors.transparent),
        child: HomeBottomNav(index: _navIndex, onTap: (i) {
          if (i == 2) { showModalAjuda(context); return; }
          if (i == 1) {
            Navigator.push(context, MaterialPageRoute(builder: (_) => const Conquistas()));
            return;
          }
          if (i == 3) {
            Navigator.push(context, MaterialPageRoute(builder: (_) => const Historias()));
            return;
          }
          if (i == 4) {
            Navigator.push(context, MaterialPageRoute(builder: (_) => const ExerciciosPage()));
            return;
          }
          setState(() => _navIndex = i);
        }),
      ),
      body: Stack(children: [
        SingleChildScrollView(
          padding: EdgeInsets.only(bottom: 168 + bp),
          child: Column(children: [
            HomeHeader(
              nomeUsuario: _nomeUsuario,
              sobrenomeUsuario: _sobrenomeUsuario,
              emailUsuario: _emailUsuario,
              fotoPath: _fotoPath,
            ),
            Transform.translate(
              offset: const Offset(0, -24),
              child: Column(children: [
                const CardAtividade(),
                const SizedBox(height: 13),
                const CardProgresso(),
                const SizedBox(height: 13),
                const CardRelatos(),
              ]),
            ),
          ]),
        ),
        Positioned(
          left: 0, right: 0, bottom: 88 + bp,
          child: Center(
            child: GestureDetector(
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const Diario()),
              ),
              child: const BookFab(),
            ),
          ),
        ),
      ]),
    );
  }
}