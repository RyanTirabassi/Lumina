// lib/screens/Ranking/Conquistas.dart — V6

import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:gif/gif.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../Home/home_header.dart';
import '../Home/modal_ajuda.dart';
import '../../chat/Historias.dart';
import '../Exercicios/meditacao.dart';
import 'conquistas_header.dart';
import 'conquistas_cards.dart';

class Conquistas extends StatefulWidget {
  const Conquistas({super.key});
  @override
  ConquistasState createState() => ConquistasState();
}

class ConquistasState extends State<Conquistas> with TickerProviderStateMixin {
  int _navIndex = 1;
  late GifController _gifController;

  String _nome = '';
  String _sobrenome = '';
  String? _fotoPath;

  @override
  void initState() {
    super.initState();
    _gifController = GifController(vsync: this);
    _carregarUsuario();
  }

  Future<void> _carregarUsuario() async {
    final prefs = await SharedPreferences.getInstance();
    final json = prefs.getString('lumina_usuario');
    if (json != null) {
      final usu = jsonDecode(json) as Map<String, dynamic>;
      setState(() {
        _nome     = usu['nome']      ?? '';
        _sobrenome = usu['sobrenome'] ?? '';
        _fotoPath = prefs.getString('lumina_foto');
      });
    }
  }

  @override
  void dispose() {
    _gifController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bp = MediaQuery.paddingOf(context).bottom;
    return Scaffold(
      backgroundColor: const Color(0xFFF8F8FF),
      extendBody: true,
      bottomNavigationBar: Theme(
        data: Theme.of(context).copyWith(canvasColor: Colors.transparent),
        child: HomeBottomNav(
          index: _navIndex,
          onTap: (i) {
            if (i == 2) { showModalAjuda(context); return; }
            if (i == 0) { Navigator.pushNamedAndRemoveUntil(context, '/home', (route) => false); return; }
            if (i == 3) {
              Navigator.push(context, MaterialPageRoute(builder: (_) => const Historias()));
              return;
            }
            if (i == 4) {
              Navigator.push(context, MaterialPageRoute(builder: (_) => const ExerciciosPage()));
              return;
            }
            setState(() => _navIndex = i);
          },
        ),
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            physics: const ClampingScrollPhysics(),
            padding: EdgeInsets.only(bottom: 78 + bp),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const ConquistasHeader(),
                CardPerfil(nome: _nome, sobrenome: _sobrenome, fotoPath: _fotoPath),
                const CardSuasConquistas(),
                SizedBox(
                  height: 240,
                  child: Transform.translate(
                    offset: const Offset(0, -45),
                    child: Gif(
                      image: const AssetImage('assets/gif/GIF.gif'),
                      controller: _gifController,
                      width: double.infinity,
                      height: 240,
                      fit: BoxFit.contain,
                      onFetchCompleted: () => _gifController.repeat(),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}