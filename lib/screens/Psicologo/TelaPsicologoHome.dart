// lib/screens/Psicologo/TelaPsicologoHome.dart — V2
// Tela Home do Psicólogo — estrutura idêntica ao TelaHome.dart do paciente
// Componentes: header teal, cena de boas-vindas, cards de stats, próximas consultas, bottom nav

import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'Diary/TelaAgendaPsicologo.dart';
import 'Pacientes/Meuspacientespsicologo.dart';
import 'Pacientes/perfil_psicologo_screen.dart';

// ─── CORES (mesmas do paciente) ───────────────────────────────────────────────
const _teal = Color(0xFF4ECDC4);
const _tealLight = Color(0xFFDFFFFB);
const _blue = Color(0xFF4E79D1);
const _screenBg = Color(0xFFF1F4F8);

// ─── HELPERS ─────────────────────────────────────────────────────────────────
double _rc(double w, double f, double mn, double mx) => (w * f).clamp(mn, mx);

class TelaPsicologoHome extends StatefulWidget {
  const TelaPsicologoHome({super.key});

  @override
  TelaPsicologoHomeState createState() => TelaPsicologoHomeState();
}

class TelaPsicologoHomeState extends State<TelaPsicologoHome> {
  int _navIndex = 0;
  String _nomePsicologo = 'Dr. Marcelo';
  String? _fotoPath;

  @override
  void initState() {
    super.initState();
    _carregarDados();
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
        systemNavigationBarColor: _teal,
        systemNavigationBarIconBrightness: Brightness.dark,
      ),
    );
  }

  Future<void> _carregarDados() async {
    final prefs = await SharedPreferences.getInstance();
    final json = prefs.getString('lumina_usuario');
    if (json != null) {
      final u = jsonDecode(json) as Map<String, dynamic>;
      setState(() {
        final nome = u['nome'] as String? ?? '';
        final sobrenome = u['sobrenome'] as String? ?? '';
        _nomePsicologo = 'Dr. ${nome.isNotEmpty ? nome : 'Psicólogo'}';
        _fotoPath = prefs.getString('lumina_foto');
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final bp = MediaQuery.paddingOf(context).bottom;

    return Scaffold(
      backgroundColor: _screenBg,
      extendBody: true,
      bottomNavigationBar: _BottomNav(
        index: _navIndex,
        onTap: (i) {
          if (i == 1) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const MeusPacientesPsicologo()),
            );
            return;
          }
          if (i == 2) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const TelaAgendaPsicologo()),
            );
            return;
          }
          setState(() => _navIndex = i);
        },
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            padding: EdgeInsets.only(bottom: 100 + bp),
            child: Column(
              children: [
                _Header(nome: _nomePsicologo, fotoPath: _fotoPath),
                Transform.translate(
                  offset: const Offset(0, -36),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 18),
                    child: Column(
                      children: [
                        // ── Grid de Stats ────────────────────────────────────
                        _StatsGrid(),
                        const SizedBox(height: 8),
                        // ── Próximas Consultas ───────────────────────────────
                        _CardProximasConsultas(),
                      ],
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

// ─────────────────────────────────────────────────────────────────────────────
// HEADER
// ─────────────────────────────────────────────────────────────────────────────
class _Header extends StatelessWidget {
  final String nome;
  final String? fotoPath;

  const _Header({required this.nome, this.fotoPath});

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.sizeOf(context).width;
    final statusH = MediaQuery.paddingOf(context).top;
    final sceneH = _rc(w, 0.53, 198, 248);

    return Column(
      children: [
        // ── AppBar ────────────────────────────────────────────────────────────
        Container(
          height: statusH + 82,
          decoration: BoxDecoration(
            color: _teal,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.18),
                blurRadius: 5,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Stack(
            children: [
              // Logo LUMINA
              Positioned(
                left: 18,
                bottom: 13,
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Text(
                      'LUMINA',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: _rc(w, 0.075, 30, 38),
                        fontWeight: FontWeight.w900,
                        height: 1,
                        shadows: [
                          Shadow(
                            color: Colors.black.withOpacity(0.30),
                            offset: const Offset(0, 3),
                            blurRadius: 5,
                          ),
                        ],
                      ),
                    ),
                    Positioned(
                      left: _rc(w, 0.12, 44, 56),
                      top: -16,
                      child: Image.asset(
                        'assets/logoTelaInicial.png',
                        width: _rc(w, 0.065, 24, 30),
                      ),
                    ),
                  ],
                ),
              ),
              // Avatar — toque navega para PerfilPsicologoScreen
              Positioned(
                right: 20,
                bottom: 12,
                child: GestureDetector(
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const PerfilPsicologoScreen(),
                    ),
                  ),
                  child: Container(
                    width: _rc(w, 0.15, 58, 70),
                    height: _rc(w, 0.15, 58, 70),
                    decoration: BoxDecoration(
                      color: const Color(0xFF6E32D8),
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 2),
                    ),
                    child: ClipOval(
                      child: fotoPath != null && File(fotoPath!).existsSync()
                          ? Image.file(File(fotoPath!), fit: BoxFit.cover)
                          : Image.asset('assets/Avatar.png', fit: BoxFit.cover),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),

        // ── Cena de boas-vindas ───────────────────────────────────────────────
        Container(
          color: const Color(0xFFEEF4FB),
          height: sceneH,
          width: double.infinity,
          child: Stack(
            clipBehavior: Clip.hardEdge,
            children: [
              // Bolhas decorativas de fundo
              Positioned(
                left: w * 0.45,
                top: sceneH * 0.1,
                child: _Bolha(size: w * 0.28, opacity: 0.18),
              ),
              Positioned(
                left: w * 0.25,
                top: sceneH * 0.55,
                child: _Bolha(size: w * 0.16, opacity: 0.12),
              ),
              Positioned(
                left: w * 0.6,
                top: sceneH * 0.5,
                child: _Bolha(size: w * 0.12, opacity: 0.1),
              ),

              // Ilustração (robô/desk) à direita
              Positioned(
                right: -6,
                bottom: 0,
                child: Image.asset(
                  'assets/Mesa.png',
                  height: _rc(w, 0.52, 175, 230),
                  fit: BoxFit.contain,
                ),
              ),

              // Texto de boas-vindas
              Positioned(
                left: 24,
                top: sceneH * 0.22,
                width: w * 0.52,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Olá, $nome!',
                      style: TextStyle(
                        color: _blue,
                        fontSize: _rc(w, 0.041, 15.5, 20),
                        fontWeight: FontWeight.w800,
                        height: 1.25,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Seja muito bem vindo',
                      style: TextStyle(
                        color: _blue,
                        fontSize: _rc(w, 0.043, 15, 20),
                        fontWeight: FontWeight.w800,
                        height: 1.2,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _Bolha extends StatelessWidget {
  final double size, opacity;
  const _Bolha({required this.size, required this.opacity});

  @override
  Widget build(BuildContext context) => Container(
    width: size,
    height: size,
    decoration: BoxDecoration(
      shape: BoxShape.circle,
      color: _blue.withOpacity(opacity),
    ),
  );
}

// ─────────────────────────────────────────────────────────────────────────────
// GRID DE STATS (2×2)
// ─────────────────────────────────────────────────────────────────────────────
class _StatsGrid extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.sizeOf(context).width;
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(_rc(w, 0.078, 28, 36)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.10),
            blurRadius: 14,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: GridView.count(
        crossAxisCount: 2,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        padding: EdgeInsets.zero,
        mainAxisSpacing: 10,
        crossAxisSpacing: 10,
        childAspectRatio: 1.8,
        children: const [
          _StatCard(
            icon: Icons.calendar_month_rounded,
            label: 'Consultas Hoje',
            valor: '4',
            cor: Color(0xFF4E79D1),
          ),
          _StatCard(
            icon: Icons.people_rounded,
            label: 'Pacientes Ativos',
            valor: '28',
            cor: Color(0xFF4E79D1),
          ),
          _StatCard(
            icon: Icons.menu_book_rounded,
            label: 'Diários\ncompartilhados',
            valor: '12',
            cor: Color(0xFF4E79D1),
          ),
          _StatCard(
            icon: Icons.chat_bubble_rounded,
            label: 'Mensagens',
            valor: '8',
            cor: Color(0xFF4E79D1),
          ),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final IconData icon;
  final String label, valor;
  final Color cor;

  const _StatCard({
    required this.icon,
    required this.label,
    required this.valor,
    required this.cor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: const Color(0xFFF0F4FB),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: cor.withOpacity(0.12),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: cor, size: 22),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    fontSize: 11,
                    color: Color(0xFF6B7280),
                    height: 1.2,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  valor,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF1A2540),
                    height: 1,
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

// ─────────────────────────────────────────────────────────────────────────────
// CARD PRÓXIMAS CONSULTAS
// ─────────────────────────────────────────────────────────────────────────────
class _CardProximasConsultas extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.sizeOf(context).width;
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(_rc(w, 0.078, 28, 36)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.10),
            blurRadius: 14,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Tag
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: _tealLight,
              borderRadius: BorderRadius.circular(18),
            ),
            child: const Text(
              'Próximas Consultas',
              style: TextStyle(
                color: _teal,
                fontSize: 12,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
          const SizedBox(height: 14),

          // Consulta 1
          _ItemConsulta(
            nome: 'Felipe Emanuel',
            tipo: 'Sessão de acompanhamento',
            horario: '14:30',
            duracao: '60 min',
            icone: Icons.videocam_rounded,
            canal: 'Videochamada',
            botaoLabel: 'Iniciar',
            botaoCor: _blue,
          ),

          const SizedBox(height: 12),
          const Divider(height: 1, color: Color(0xFFEFF2F7)),
          const SizedBox(height: 12),

          // Consulta 2
          _ItemConsulta(
            nome: 'Maria Oliveira',
            tipo: 'Primeira consulta',
            horario: '16:00',
            duracao: '45 min',
            icone: Icons.phone_rounded,
            canal: 'Videochamada',
            botaoLabel: 'Lembrete',
            botaoCor: const Color(0xFF3D5FA0),
          ),
        ],
      ),
    );
  }
}

class _ItemConsulta extends StatelessWidget {
  final String nome, tipo, horario, duracao, canal, botaoLabel;
  final IconData icone;
  final Color botaoCor;

  const _ItemConsulta({
    required this.nome,
    required this.tipo,
    required this.horario,
    required this.duracao,
    required this.icone,
    required this.canal,
    required this.botaoLabel,
    required this.botaoCor,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Info paciente
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                nome,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF1A2540),
                ),
              ),
              const SizedBox(height: 3),
              Text(
                tipo,
                style: const TextStyle(fontSize: 12, color: Color(0xFF6B7280)),
              ),
              const SizedBox(height: 6),
              Row(
                children: [
                  Icon(icone, size: 14, color: const Color(0xFF6B7280)),
                  const SizedBox(width: 5),
                  Text(
                    canal,
                    style: const TextStyle(
                      fontSize: 12,
                      color: Color(0xFF6B7280),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),

        // Horário + botão
        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              horario,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w800,
                color: Color(0xFF1A2540),
              ),
            ),
            Text(
              duracao,
              style: const TextStyle(fontSize: 11, color: Color(0xFF9CA3AF)),
            ),
            const SizedBox(height: 8),
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: botaoCor,
                foregroundColor: Colors.white,
                elevation: 0,
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 10,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                textStyle: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                ),
              ),
              child: Text(botaoLabel),
            ),
          ],
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// BOTTOM NAV
// ─────────────────────────────────────────────────────────────────────────────
class _BottomNav extends StatelessWidget {
  final int index;
  final ValueChanged<int> onTap;

  const _BottomNav({required this.index, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final bp = MediaQuery.paddingOf(context).bottom;
    return SizedBox(
      height: 72 + bp,
      child: Stack(
        children: [
          Positioned.fill(child: Container(color: _teal)),
          Positioned(
            left: 0,
            right: 0,
            top: 0,
            bottom: bp,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _NavBtn(
                  selected: index == 0,
                  icon: Icons.home_outlined,
                  selectedIcon: Icons.home,
                  onTap: () => onTap(0),
                ),
                _NavBtn(
                  selected: index == 1,
                  icon: Icons.people_outline,
                  selectedIcon: Icons.people,
                  onTap: () => onTap(1),
                ),
                _NavBtn(
                  selected: index == 2,
                  icon: Icons.calendar_month_outlined,
                  selectedIcon: Icons.calendar_month,
                  onTap: () => onTap(2),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _NavBtn extends StatelessWidget {
  final bool selected;
  final IconData icon, selectedIcon;
  final VoidCallback onTap;

  const _NavBtn({
    required this.selected,
    required this.icon,
    required this.selectedIcon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        curve: Curves.easeOut,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        decoration: BoxDecoration(
          color: selected ? const Color(0xFFCFF5F7) : Colors.transparent,
          borderRadius: BorderRadius.circular(18),
        ),
        child: Icon(
          selected ? selectedIcon : icon,
          color: Colors.black,
          size: selected ? 24 : 22,
        ),
      ),
    );
  }
}