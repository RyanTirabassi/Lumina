// lib/screens/Home/home_header.dart

import 'dart:io';
import 'package:flutter/material.dart';
import 'home_widgets.dart';
import 'perfil_paciente_screen.dart';

// ─── FAB central ─────────────────────────────────────────────────────────────
class BookFab extends StatelessWidget {
  const BookFab({super.key});

  @override
  Widget build(BuildContext context) {
    final size = rClamp(MediaQuery.sizeOf(context).width, 0.17, 64, 78);
    return Container(
      width: size, height: size,
      decoration: BoxDecoration(
        color: teal, shape: BoxShape.circle,
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.25), blurRadius: 13, offset: const Offset(0, 5))],
      ),
      child: const Icon(Icons.menu_book_outlined, color: Colors.black, size: 28),
    );
  }
}

// ─── Header (AppBar + Cena) ───────────────────────────────────────────────────
class HomeHeader extends StatelessWidget {
  final String nomeUsuario;
  final String sobrenomeUsuario;
  final String emailUsuario;
  final String? fotoPath;
  const HomeHeader({super.key, required this.nomeUsuario, this.sobrenomeUsuario = '', this.emailUsuario = '', this.fotoPath});

  static const _imgBg     = 'https://storage.googleapis.com/tagjs-prod.appspot.com/v1/FaLwaFUZ2Z/0u8y3ef1_expires_30_days.png';
  static const _imgChar   = 'https://storage.googleapis.com/tagjs-prod.appspot.com/v1/FaLwaFUZ2Z/vqj6afrn_expires_30_days.png';
  static const _imgAvatar = 'https://storage.googleapis.com/tagjs-prod.appspot.com/v1/FaLwaFUZ2Z/re77cam5_expires_30_days.png';

  @override
  Widget build(BuildContext context) {
    final w       = MediaQuery.sizeOf(context).width;
    final statusH = MediaQuery.paddingOf(context).top;
    final sceneH  = rClamp(w, 0.53, 198, 248);

    return Column(children: [
      // ── AppBar ──
      Container(
        height: statusH + 82,
        decoration: BoxDecoration(
          color: teal,
          boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.18), blurRadius: 5, offset: const Offset(0, 3))],
        ),
        child: Stack(children: [
          Positioned(
            left: 18, bottom: 13,
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Text('LUMINA', style: TextStyle(
                  color: Colors.white, fontSize: rClamp(w, 0.075, 30, 38),
                  fontWeight: FontWeight.w900, height: 1,
                  shadows: [
                    Shadow(color: Colors.black.withValues(alpha: 0.30), offset: const Offset(0, 3), blurRadius: 5),
                    Shadow(color: Colors.black.withValues(alpha: 0.15), offset: const Offset(0, 6), blurRadius: 8),
                  ],
                )),
                Positioned(
                  left: rClamp(w, 0.12, 44, 56), top: -16,
                  child: Image.asset('assets/logoTelaInicial.png', width: rClamp(w, 0.065, 24, 30)),
                ),
              ],
            ),
          ),
          Positioned(
            right: 20, bottom: 12,
            child: GestureDetector(
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const PerfilPacienteScreen())),
              child: Container(
                width: rClamp(w, 0.15, 58, 70), height: rClamp(w, 0.15, 58, 70),
                decoration: BoxDecoration(
                  color: const Color(0xFF6E32D8), shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 2),
                ),
                child: ClipOval(
                  child: fotoPath != null && File(fotoPath!).existsSync()
                    ? Image.file(File(fotoPath!), fit: BoxFit.cover)
                    : Image.network(_imgAvatar, fit: BoxFit.cover),
                ),
              ),
            ),
          ),
        ]),
      ),
      // ── Cena ──
      Container(
        color: screenBg,
        height: sceneH, width: double.infinity,
        child: Stack(clipBehavior: Clip.hardEdge, children: [
          Positioned.fill(child: Image.network(_imgBg, fit: BoxFit.fill)),
          Positioned(
            right: -6, bottom: 8,
            child: Image.network(_imgChar, height: rClamp(w, 0.56, 190, 240), fit: BoxFit.contain),
          ),
          Positioned(
            left: 26, top: sceneH * 0.18, width: w * 0.52,
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('Olá, $nomeUsuario!',
                  style: TextStyle(color: muted, fontSize: rClamp(w, 0.041, 15.5, 20), fontWeight: FontWeight.w800, height: 1.25)),
              const SizedBox(height: 6),
              Text('Seja muito bem vindo',
                  style: TextStyle(color: muted, fontSize: rClamp(w, 0.043, 15, 20), fontWeight: FontWeight.w800, height: 1.2)),
            ]),
          ),
        ]),
      ),
    ]);
  }
}

// ─── Bottom Nav ───────────────────────────────────────────────────────────────
class HomeBottomNav extends StatelessWidget {
  final int index;
  final ValueChanged<int> onTap;
  const HomeBottomNav({super.key, required this.index, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final bp = MediaQuery.paddingOf(context).bottom;
    return SizedBox(
      height: 78 + bp,
      child: Stack(clipBehavior: Clip.none, children: [
        Positioned.fill(child: Container(color: teal)),
        Positioned(
          left: 8, right: 8, top: 9, bottom: bp,
          child: Row(children: [
            NavItem(index == 0, Icons.home_outlined,         Icons.home,         () => onTap(0)),
            NavItem(index == 1, Icons.emoji_events_outlined, Icons.emoji_events, () => onTap(1)),
            const Expanded(child: SizedBox()),
            NavItem(index == 3, Icons.chat_bubble_outline,   Icons.chat_bubble,  () => onTap(3)),
            NavItem(index == 4, Icons.psychology_outlined,   Icons.psychology,   () => onTap(4)),
          ]),
        ),
        Positioned(
          top: 11, left: 0, right: 0,
          child: Center(
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () => onTap(2),
              child: Container(
                width: 58, height: 58,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  boxShadow: [BoxShadow(color: const Color(0xFFFF6F70).withValues(alpha: 0.42), blurRadius: 12, offset: const Offset(0, 4))],
                ),
                child: ClipOval(child: Image.asset('assets/Botao.png', fit: BoxFit.cover)),
              ),
            ),
          ),
        ),
      ]),
    );
  }
}