// lib/screens/psicologo/perfil_psicologo_screen.dart
// Tela de Perfil do Psicólogo — fiel ao Figma (node 293:4646)

import 'package:flutter/material.dart';
import '../../PsiOuPac.dart';

class PerfilPsicologoScreen extends StatelessWidget {
  const PerfilPsicologoScreen({super.key});

  static const Color _teal = Color(0xFF4ECDC4);
  static const Color _cardBg = Color(0xFFFFFDFD);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          // ── Fundo com bolhas decorativas ──────────────────────────────────
          _DecorativeBubbles(),

          // ── Conteúdo principal ────────────────────────────────────────────
          Column(
            children: [
              _Header(context: context),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      const SizedBox(height: 26),
                      _ProfileSection(),
                      const SizedBox(height: 18),
                      _StatsRow(),
                      const SizedBox(height: 28),
                      _MenuOptions(),
                      const SizedBox(height: 28),
                      _LogoutButton(),
                      const SizedBox(height: 32),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ── Header teal ─────────────────────────────────────────────────────────────
class _Header extends StatelessWidget {
  final BuildContext context;
  const _Header({required this.context});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 90,
      width: double.infinity,
      decoration: const BoxDecoration(
        color: Color(0xFF4ECDC4),
        boxShadow: [BoxShadow(color: Color(0x40000000), blurRadius: 4, offset: Offset(0, 4))],
      ),
      child: SafeArea(
        bottom: false,
        child: Stack(
          alignment: Alignment.center,
          children: [
            // Botão voltar
            Positioned(
              left: 21,
              child: GestureDetector(
                onTap: () => Navigator.of(context).pop(),
                child: Container(
                  width: 34,
                  height: 34,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.25),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.arrow_back_ios_new_rounded,
                      color: Colors.white, size: 16),
                ),
              ),
            ),
            // Título
            const Text(
              'Perfil',
              style: TextStyle(
                fontFamily: 'Inter',
                fontWeight: FontWeight.w900,
                fontSize: 28,
                color: Color(0xFFF7F9FC),
                shadows: [Shadow(color: Color(0x40000000), blurRadius: 4, offset: Offset(0, 4))],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Bolhas decorativas de fundo ──────────────────────────────────────────────
class _DecorativeBubbles extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Positioned.fill(
      child: Stack(
        children: [
          // bolha grande superior direita
          Positioned(
            top: size.height * 0.08,
            right: -60,
            child: _bubble(180, const Color(0xFFB9C0F0).withOpacity(0.5)),
          ),
          // bolha menor central esquerda
          Positioned(
            top: size.height * 0.18,
            left: -30,
            child: _bubble(100, const Color(0xFFB9C0F0).withOpacity(0.4)),
          ),
          // bolha pequena superior
          Positioned(
            top: size.height * 0.12,
            right: 60,
            child: _bubble(48, const Color(0xFFB9C0F0).withOpacity(0.5)),
          ),
          // bolhas inferiores
          Positioned(
            bottom: size.height * 0.12,
            left: 12,
            child: _bubble(44, const Color(0xFFB9C0F0).withOpacity(0.5)),
          ),
          Positioned(
            bottom: size.height * 0.16,
            left: 50,
            child: _bubble(80, const Color(0xFFB9C0F0).withOpacity(0.45)),
          ),
          Positioned(
            bottom: size.height * 0.10,
            right: 16,
            child: _bubble(60, const Color(0xFFB9C0F0).withOpacity(0.5)),
          ),
          Positioned(
            bottom: size.height * 0.06,
            right: 70,
            child: _bubble(36, const Color(0xFFB9C0F0).withOpacity(0.45)),
          ),
        ],
      ),
    );
  }

  Widget _bubble(double size, Color color) => Container(
        width: size,
        height: size,
        decoration: BoxDecoration(color: color, shape: BoxShape.circle),
      );
}

// ── Seção foto + nome + membro ───────────────────────────────────────────────
class _ProfileSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Avatar
        Container(
          width: 90,
          height: 90,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: Colors.black, width: 1),
            image: const DecorationImage(
              // Usa a imagem do Figma (psicólogo)
              image: NetworkImage(
                'https://www.figma.com/api/mcp/asset/4e8a0650-a285-48d6-ab34-01bbeb866820',
              ),
              fit: BoxFit.cover,
              alignment: Alignment(0, 0.1),
            ),
          ),
        ),
        const SizedBox(height: 10),
        const Text(
          'Dr. Marcelo Diogo',
          style: TextStyle(
            fontFamily: 'Inter',
            fontWeight: FontWeight.w600,
            fontSize: 20,
            color: Colors.black,
          ),
        ),
        const SizedBox(height: 2),
        const Text(
          'Membro há 3 meses',
          style: TextStyle(
            fontFamily: 'Inter',
            fontWeight: FontWeight.w200,
            fontSize: 12,
            color: Colors.black,
          ),
        ),
      ],
    );
  }
}

// ── Cards de estatísticas ────────────────────────────────────────────────────
class _StatsRow extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _StatCard(value: '30', label: 'Pacientes'),
        const SizedBox(width: 16),
        _StatCard(value: '93', label: 'Consultas'),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  final String value;
  final String label;
  const _StatCard({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 120,
      height: 80,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(0x33000000)),
        boxShadow: const [BoxShadow(color: Color(0x40000000), blurRadius: 4, offset: Offset(0, 4))],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            value,
            style: const TextStyle(
              fontFamily: 'Inter',
              fontWeight: FontWeight.w600,
              fontSize: 20,
              color: Color(0xFF4ECDC4),
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: const TextStyle(
              fontFamily: 'Inter',
              fontWeight: FontWeight.w400,
              fontSize: 10,
              color: Colors.black,
            ),
          ),
        ],
      ),
    );
  }
}

// ── Opções do menu ───────────────────────────────────────────────────────────
class _MenuOptions extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 21),
      child: Column(
        children: [
          _MenuItem(
            icon: Icons.calendar_today_outlined,
            title: 'Disponibilidade para Consultas',
            onTap: () {},
          ),
          const SizedBox(height: 8),
          _MenuItem(
            icon: Icons.access_time_outlined,
            title: 'Historico de Atividades',
            onTap: () {},
          ),
          const SizedBox(height: 8),
          _MenuItem(
            icon: Icons.settings_outlined,
            title: 'Configurações',
            onTap: () {},
          ),
          const SizedBox(height: 8),
          _MenuItem(
            icon: Icons.info_outline,
            title: 'Ajuda e Suporte',
            onTap: () {},
          ),
        ],
      ),
    );
  }
}

class _MenuItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;

  const _MenuItem({
    required this.icon,
    required this.title,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 65,
        decoration: BoxDecoration(
          color: const Color(0xFFFFFDFD),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: Colors.transparent),
        ),
        child: Row(
          children: [
            const SizedBox(width: 23),
            Icon(icon, color: const Color(0xFF4ECDC4), size: 30),
            const SizedBox(width: 14),
            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  fontFamily: 'Inter',
                  fontWeight: FontWeight.w700,
                  fontSize: 13,
                  color: Colors.black,
                ),
              ),
            ),
            const Text(
              'ver detalhes',
              style: TextStyle(
                fontFamily: 'Inter',
                fontWeight: FontWeight.w400,
                fontSize: 10,
                color: Colors.black,
              ),
            ),
            const SizedBox(width: 6),
            const Icon(Icons.chevron_right, size: 20, color: Colors.black54),
            const SizedBox(width: 8),
          ],
        ),
      ),
    );
  }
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
          SizedBox(
            width: double.infinity, height: 46,
            child: ElevatedButton(
              onPressed: () => Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (_) => const PsiOuPac()), (_) => false),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFFF6B6B), foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
              ),
              child: const Text('Sair', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
            ),
          ),
          const SizedBox(height: 10),
          SizedBox(
            width: double.infinity, height: 46,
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

// ── Botão Sair ───────────────────────────────────────────────────────────────
class _LogoutButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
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
          child: const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.logout_rounded, size: 22, color: Colors.black87),
              SizedBox(width: 8),
              Text(
                'Sair',
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontWeight: FontWeight.w700,
                  fontSize: 14,
                  color: Colors.black,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}