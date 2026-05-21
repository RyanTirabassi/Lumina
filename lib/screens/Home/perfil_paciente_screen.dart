// lib/screens/Home/perfil_paciente_screen.dart — V1

import 'dart:io';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../PsiOuPac.dart';

class PerfilPacienteScreen extends StatefulWidget {
  const PerfilPacienteScreen({super.key});
  @override
  State<PerfilPacienteScreen> createState() => _PerfilPacienteScreenState();
}

class _PerfilPacienteScreenState extends State<PerfilPacienteScreen> {
  static const _teal = Color(0xFF4ECDC4);
  static const _avatarUrl =
      'https://storage.googleapis.com/tagjs-prod.appspot.com/v1/FaLwaFUZ2Z/re77cam5_expires_30_days.png';

  String _nome = 'Felipe Emanuel';
  String? _fotoPath;

  @override
  void initState() {
    super.initState();
    _carregarUsuario();
  }

  Future<void> _carregarUsuario() async {
    final prefs = await SharedPreferences.getInstance();
    final json = prefs.getString('lumina_usuario');
    if (json != null) {
      final usu = jsonDecode(json) as Map<String, dynamic>;
      final nome = usu['nome'] ?? '';
      final sobrenome = usu['sobrenome'] ?? '';
      setState(() {
        _nome = '$nome $sobrenome'.trim().isNotEmpty ? '$nome $sobrenome'.trim() : 'Felipe Emanuel';
        _fotoPath = prefs.getString('lumina_foto');
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(children: [
        _DecorativeBubbles(),
        Column(children: [
          _buildHeader(context),
          Expanded(
            child: SingleChildScrollView(
              child: Column(children: [
                const SizedBox(height: 26),
                _buildProfile(),
                const SizedBox(height: 18),
                _buildStats(),
                const SizedBox(height: 28),
                _buildMenu(),
                const SizedBox(height: 28),
                _buildLogout(),
                const SizedBox(height: 32),
              ]),
            ),
          ),
        ]),
      ]),
    );
  }

  // ── Header ──────────────────────────────────────────────────────────────────
  Widget _buildHeader(BuildContext context) {
    return Container(
      height: 90,
      width: double.infinity,
      decoration: const BoxDecoration(
        color: _teal,
        boxShadow: [BoxShadow(color: Color(0x40000000), blurRadius: 4, offset: Offset(0, 4))],
      ),
      child: SafeArea(
        bottom: false,
        child: Stack(alignment: Alignment.center, children: [
          Positioned(
            left: 21,
            child: GestureDetector(
              onTap: () => Navigator.pop(context),
              child: Container(
                width: 34, height: 34,
                decoration: BoxDecoration(color: Colors.white.withOpacity(0.25), shape: BoxShape.circle),
                child: const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.white, size: 16),
              ),
            ),
          ),
          const Text('Perfil', style: TextStyle(
            fontFamily: 'Inter', fontWeight: FontWeight.w900, fontSize: 28,
            color: Color(0xFFF7F9FC),
            shadows: [Shadow(color: Color(0x40000000), blurRadius: 4, offset: Offset(0, 4))],
          )),
        ]),
      ),
    );
  }

  // ── Avatar + Nome ────────────────────────────────────────────────────────────
  Widget _buildProfile() {
    return Column(children: [
      Stack(children: [
        Container(
          width: 90, height: 90,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: Colors.black, width: 1),
          ),
          child: ClipOval(
            child: _fotoPath != null && File(_fotoPath!).existsSync()
                ? Image.file(File(_fotoPath!), fit: BoxFit.cover)
                : Image.network(_avatarUrl, fit: BoxFit.cover),
          ),
        ),
        Positioned(
          bottom: 0, right: 0,
          child: Container(
            width: 26, height: 26,
            decoration: const BoxDecoration(color: _teal, shape: BoxShape.circle),
            child: const Icon(Icons.edit, color: Colors.white, size: 14),
          ),
        ),
      ]),
      const SizedBox(height: 10),
      Row(mainAxisSize: MainAxisSize.min, children: [
        Text(_nome, style: const TextStyle(
          fontFamily: 'Inter', fontWeight: FontWeight.w600, fontSize: 20, color: Colors.black)),
        const SizedBox(width: 6),
        const Icon(Icons.edit, size: 16, color: Colors.black54),
      ]),
      const SizedBox(height: 2),
      const Text('Membro há 1 ano', style: TextStyle(
        fontFamily: 'Inter', fontWeight: FontWeight.w200, fontSize: 12, color: Colors.black)),
    ]);
  }

  // ── Stats (3 cards) ──────────────────────────────────────────────────────────
  Widget _buildStats() {
    return Row(mainAxisAlignment: MainAxisAlignment.center, children: [
      _StatCard(value: '5',  label: 'Dias de\nsequência'),
      const SizedBox(width: 10),
      _StatCard(value: '12', label: 'Exercícios'),
      const SizedBox(width: 10),
      _StatCard(value: '3',  label: 'Conquistas'),
    ]);
  }

  // ── Menu ─────────────────────────────────────────────────────────────────────
  Widget _buildMenu() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 21),
      child: Column(children: [
        _MenuItem(icon: Icons.bar_chart_rounded,   title: 'Estatística e Progresso', onTap: () {}),
        const SizedBox(height: 8),
        _MenuItem(icon: Icons.access_time_outlined, title: 'Historico de Atividades', onTap: () {}),
        const SizedBox(height: 8),
        _MenuItem(icon: Icons.settings_outlined,    title: 'Configurações',            onTap: () {}),
        const SizedBox(height: 8),
        _MenuItem(icon: Icons.info_outline,         title: 'Ajuda e Suporte',          onTap: () {}),
      ]),
    );
  }

  // ── Confirmar saída ──────────────────────────────────────────────────────────
  void _confirmarSaida(BuildContext context) {
    showDialog(
      context: context,
      barrierColor: Colors.black45,
      builder: (_) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        insetPadding: const EdgeInsets.symmetric(horizontal: 40),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 28, 24, 20),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            RichText(
              textAlign: TextAlign.center,
              text: const TextSpan(
                style: TextStyle(fontSize: 16, color: Colors.black, fontWeight: FontWeight.w500),
                children: [
                  TextSpan(text: 'Tem certeza que deseja fechar o '),
                  TextSpan(text: 'Lumina', style: TextStyle(color: Color(0xFF4E79D1), fontWeight: FontWeight.w700)),
                  TextSpan(text: '?'),
                ],
              ),
            ),
            const SizedBox(height: 20),
            // Botão Sair
            SizedBox(
              width: double.infinity,
              height: 46,
              child: ElevatedButton(
                onPressed: () => Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (_) => const PsiOuPac()), (_) => false),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFFF6B6B),
                  foregroundColor: Colors.white,
                  elevation: 0,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                ),
                child: const Text('Sair', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
              ),
            ),
            const SizedBox(height: 10),
            // Botão Voltar
            SizedBox(
              width: double.infinity,
              height: 46,
              child: OutlinedButton(
                onPressed: () => Navigator.pop(context),
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: Color(0xFFCCCCCC)),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                ),
                child: const Text('Voltar', style: TextStyle(fontSize: 16, color: Colors.black54, fontWeight: FontWeight.w500)),
              ),
            ),
          ]),
        ),
      ),
    );
  }

  // ── Sair ─────────────────────────────────────────────────────────────────────
  Widget _buildLogout() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 21),
      child: GestureDetector(
        onTap: () => _confirmarSaida(context),
        child: Container(
          height: 49,
          decoration: BoxDecoration(
            color: const Color(0xFFFFFDFD),
            borderRadius: BorderRadius.circular(25),
            border: Border.all(color: const Color(0x33000000)),
            boxShadow: const [BoxShadow(color: Color(0x40000000), blurRadius: 2, offset: Offset(0, 4))],
          ),
          child: const Row(mainAxisAlignment: MainAxisAlignment.center, children: [
            Icon(Icons.logout_rounded, size: 22, color: Colors.black87),
            SizedBox(width: 8),
            Text('Sair', style: TextStyle(
              fontFamily: 'Inter', fontWeight: FontWeight.w700, fontSize: 14, color: Colors.black)),
          ]),
        ),
      ),
    );
  }
}

// ── Stat Card ─────────────────────────────────────────────────────────────────
class _StatCard extends StatelessWidget {
  final String value, label;
  const _StatCard({required this.value, required this.label});

  @override
  Widget build(BuildContext context) => Container(
    width: 100, height: 80,
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(10),
      border: Border.all(color: const Color(0x33000000)),
      boxShadow: const [BoxShadow(color: Color(0x40000000), blurRadius: 4, offset: Offset(0, 4))],
    ),
    child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
      Text(value, style: const TextStyle(
        fontFamily: 'Inter', fontWeight: FontWeight.w600, fontSize: 20, color: Color(0xFF4ECDC4))),
      const SizedBox(height: 2),
      Text(label, textAlign: TextAlign.center, style: const TextStyle(
        fontFamily: 'Inter', fontWeight: FontWeight.w400, fontSize: 9, color: Colors.black)),
    ]),
  );
}

// ── Menu Item ─────────────────────────────────────────────────────────────────
class _MenuItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;
  const _MenuItem({required this.icon, required this.title, required this.onTap});

  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: onTap,
    child: Container(
      height: 65,
      decoration: BoxDecoration(
        color: const Color(0xFFFFFDFD),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.black12),
      ),
      child: Row(children: [
        const SizedBox(width: 23),
        Icon(icon, color: const Color(0xFF4ECDC4), size: 30),
        const SizedBox(width: 14),
        Expanded(child: Text(title, style: const TextStyle(
          fontFamily: 'Inter', fontWeight: FontWeight.w700, fontSize: 13, color: Colors.black))),
        const Text('ver detalhes', style: TextStyle(
          fontFamily: 'Inter', fontWeight: FontWeight.w400, fontSize: 10, color: Colors.black)),
        const SizedBox(width: 6),
        const Icon(Icons.chevron_right, size: 20, color: Colors.black54),
        const SizedBox(width: 8),
      ]),
    ),
  );
}

// ── Bolhas decorativas ────────────────────────────────────────────────────────
class _DecorativeBubbles extends StatelessWidget {
  Widget _b(double size, Color color) => Container(
      width: size, height: size,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle));

  @override
  Widget build(BuildContext context) {
    final h = MediaQuery.sizeOf(context).height;
    return Positioned.fill(child: Stack(children: [
      Positioned(top: h * 0.08,  right: -60, child: _b(180, const Color(0xFFB9C0F0).withOpacity(0.5))),
      Positioned(top: h * 0.18,  left: -30,  child: _b(100, const Color(0xFFB9C0F0).withOpacity(0.4))),
      Positioned(top: h * 0.12,  right: 60,  child: _b(48,  const Color(0xFFB9C0F0).withOpacity(0.5))),
      Positioned(bottom: h*0.12, left: 12,   child: _b(44,  const Color(0xFFB9C0F0).withOpacity(0.5))),
      Positioned(bottom: h*0.16, left: 50,   child: _b(80,  const Color(0xFFB9C0F0).withOpacity(0.45))),
      Positioned(bottom: h*0.10, right: 16,  child: _b(60,  const Color(0xFFB9C0F0).withOpacity(0.5))),
      Positioned(bottom: h*0.06, right: 70,  child: _b(36,  const Color(0xFFB9C0F0).withOpacity(0.45))),
    ]));
  }
}