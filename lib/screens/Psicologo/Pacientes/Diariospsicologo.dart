// lib/screens/Psicologo/Pacientes/DiariosPsicologo.dart — V1
// Tab "Diários" — entradas de diário compartilhadas pelos pacientes

import 'package:flutter/material.dart';
import '../Diary/TelaAgendaPsicologo.dart';
import 'MeusPacientesPsicologo.dart';
import 'ConversasPsicologo.dart';

PageRouteBuilder _semAnimacao(Widget tela) => PageRouteBuilder(
      pageBuilder: (_, __, ___) => tela,
      transitionDuration: Duration.zero,
      reverseTransitionDuration: Duration.zero,
    );

class DiariosPsicologo extends StatefulWidget {
  const DiariosPsicologo({super.key});
  @override
  State<DiariosPsicologo> createState() => _DiariosPsicologoState();
}

class _DiariosPsicologoState extends State<DiariosPsicologo> {
  final _busca = TextEditingController();
  String _filtro = '';

  static const _teal = Color(0xFF4ECDC4);
  static const _blue = Color(0xFF4E79D1);
  static const _tabs = ['Cadastrados', 'Diários', 'Conversas'];

  final _diarios = [
    {
      'paciente': 'Pedro Santos',
      'quando': 'Hoje às 10:45',
      'titulo': 'Dificuldade para dormir',
      'texto': 'Passei a noite toda revirando na cama. Meus pensamentos não paravam e fiquei preocupado com a apresentação de amanhã. Tentei os exercícios de respiração, mas não consegui me acalmar completamente. Acabei dormindo apenas por volta das 3 da manhã e acordei cansado. Estou preocupado que isso afete meu desempenho na apresentação.',
    },
    {
      'paciente': 'Carla Mendes',
      'quando': 'Ontem às 18:20',
      'titulo': 'Crise de ansiedade no trabalho',
      'texto': 'Tive uma crise de ansiedade durante a reunião de equipe. Precisei sair da sala e usar as técnicas de respiração. Senti vergonha, mas consegui me acalmar após alguns minutos. Meu chefe foi compreensivo e me deu um tempo para me recuperar. Estou preocupada que isso possa acontecer novamente em situações importantes.',
    },
    {
      'paciente': 'João Silva',
      'quando': '19/05 às 21:35',
      'titulo': 'Progresso com exercícios de respiração',
      'texto': 'Hoje consegui aplicar os exercícios de respiração quando comecei a sentir ansiedade antes da reunião com o cliente. Fiquei surpreso com o quanto ajudou. Consegui me manter calmo e a reunião foi muito bem. Estou me sentindo mais confiante para lidar com situações de pressão no trabalho.',
    },
    {
      'paciente': 'Felipe Emanuel',
      'quando': '18/05 às 09:10',
      'titulo': 'Semana de retomada',
      'texto': 'Consegui retomar a academia depois de três semanas. Senti meu corpo mais pesado, mas foi ótimo voltar. Depois do treino meu humor melhorou bastante. Pretendo manter pelo menos 3 vezes por semana, como discutimos na sessão.',
    },
  ];

  @override
  void dispose() { _busca.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    final bp      = MediaQuery.paddingOf(context).bottom;
    final statusH = MediaQuery.paddingOf(context).top;
    final lista   = _diarios
        .where((d) => (d['paciente']! + d['titulo']!).toLowerCase().contains(_filtro.toLowerCase()))
        .toList();

    return Scaffold(
      backgroundColor: const Color(0xFFF1F4F8),
      extendBody: true,
      bottomNavigationBar: _BottomNavPsi(index: 1, onTap: (i) {
        if (i == 0) Navigator.pushNamedAndRemoveUntil(context, '/homePsicologo', (r) => false);
        if (i == 2) { Navigator.push(context, MaterialPageRoute(builder: (_) => const TelaAgendaPsicologo())); return; }
      }),
      body: Column(children: [
        // ── Header ──────────────────────────────────────────────────────────
        Container(
          color: _teal,
          padding: EdgeInsets.only(top: statusH + 16, left: 20, right: 20, bottom: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Meus pacientes',
                  style: TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.w900,
                      shadows: [Shadow(color: Color(0x4D000000), offset: Offset(0, 3), blurRadius: 5)])),
              Container(
                width: 48, height: 48,
                decoration: BoxDecoration(color: const Color(0xFF6E32D8), shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 2)),
                child: ClipOval(child: Image.asset('assets/Avatar.png', fit: BoxFit.cover)),
              ),
            ],
          ),
        ),

        // ── Tabs ─────────────────────────────────────────────────────────────
        Container(
          color: Colors.white,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          child: Row(children: List.generate(_tabs.length, (i) {
            final sel = i == 1;
            return Expanded(
              child: GestureDetector(
                onTap: () {
                  if (i == 0) Navigator.pushReplacement(context, _semAnimacao(const MeusPacientesPsicologo()));
                  if (i == 2) Navigator.pushReplacement(context, _semAnimacao(const ConversasPsicologo()));
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  decoration: BoxDecoration(
                    color: sel ? _blue : Colors.transparent,
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Text(_tabs[i], textAlign: TextAlign.center,
                      style: TextStyle(
                        color: sel ? Colors.white : const Color(0xFF888888),
                        fontWeight: sel ? FontWeight.w700 : FontWeight.w500,
                        fontSize: 14,
                      )),
                ),
              ),
            );
          })),
        ),

        // ── Busca ────────────────────────────────────────────────────────────
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
          child: Container(
            height: 44,
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(30),
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 8)]),
            child: TextField(
              controller: _busca,
              decoration: const InputDecoration(
                hintText: 'Buscar diários...',
                hintStyle: TextStyle(color: Color(0xFF999999), fontSize: 14),
                prefixIcon: Icon(Icons.search, color: Color(0xFF999999), size: 20),
                border: InputBorder.none,
                contentPadding: EdgeInsets.symmetric(vertical: 12),
              ),
              onChanged: (v) => setState(() => _filtro = v),
            ),
          ),
        ),

        // ── Lista ────────────────────────────────────────────────────────────
        Expanded(
          child: lista.isEmpty
              ? const Center(child: Text('Nenhum diário encontrado', style: TextStyle(color: Color(0xFF999999))))
              : ListView.separated(
                  padding: EdgeInsets.fromLTRB(16, 4, 16, 100 + bp),
                  itemCount: lista.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 12),
                  itemBuilder: (_, i) => _CardDiario(diario: lista[i]),
                ),
        ),
      ]),
    );
  }
}

class _CardDiario extends StatelessWidget {
  final Map<String, String> diario;
  const _CardDiario({required this.diario});

  static const _blue = Color(0xFF4E79D1);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 10, offset: const Offset(0, 4))],
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        // Cabeçalho
        Row(children: [
          Container(
            width: 40, height: 40,
            decoration: const BoxDecoration(color: Color(0xFFBAD0EB), shape: BoxShape.circle),
            child: Center(
              child: Text(diario['paciente']!.substring(0, 1),
                  style: const TextStyle(color: _blue, fontSize: 17, fontWeight: FontWeight.w700)),
            ),
          ),
          const SizedBox(width: 10),
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(diario['paciente']!, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 14)),
            Text('Compartilhado ${diario['quando']}', style: const TextStyle(color: Color(0xFF888888), fontSize: 11)),
          ]),
        ]),

        const SizedBox(height: 10),

        // Título
        Text(diario['titulo']!, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: Color(0xFF333333))),
        const SizedBox(height: 6),

        // Texto
        Text(diario['texto']!, style: const TextStyle(fontSize: 13, color: Colors.black87, height: 1.45)),
        const SizedBox(height: 12),

        // Botões
        Row(children: [
          _BotaoDiario(label: 'Comentar',     onTap: () {}),
          const SizedBox(width: 10),
          _BotaoDiario(label: 'Ver histórico', onTap: () {}),
        ]),
      ]),
    );
  }
}

class _BotaoDiario extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  const _BotaoDiario({required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) => GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 7),
          decoration: BoxDecoration(
            color: const Color(0xFFEBF0FA),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(label, style: const TextStyle(color: Color(0xFF4E79D1), fontSize: 12, fontWeight: FontWeight.w600)),
        ),
      );
}

class _BottomNavPsi extends StatelessWidget {
  final int index;
  final ValueChanged<int> onTap;
  const _BottomNavPsi({required this.index, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final bp = MediaQuery.paddingOf(context).bottom;
    return SizedBox(
      height: 72 + bp,
      child: Stack(children: [
        Positioned.fill(child: Container(color: const Color(0xFF4ECDC4))),
        Positioned(
          left: 0, right: 0, top: 0, bottom: bp,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _NavBtn(selected: index == 0, icon: Icons.home_outlined,  selectedIcon: Icons.home,  onTap: () => onTap(0)),
              _NavBtn(selected: index == 1, icon: Icons.people_outlined, selectedIcon: Icons.people, onTap: () => onTap(1)),
              _NavBtn(selected: index == 2, icon: Icons.calendar_month_outlined, selectedIcon: Icons.calendar_month, onTap: () => onTap(2)),
            ],
          ),
        ),
      ]),
    );
  }
}

class _NavBtn extends StatelessWidget {
  final bool selected;
  final IconData icon, selectedIcon;
  final VoidCallback onTap;
  const _NavBtn({required this.selected, required this.icon, required this.selectedIcon, required this.onTap});

  @override
  Widget build(BuildContext context) => GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
          decoration: BoxDecoration(
            color: selected ? const Color(0xFFCFF5F7) : Colors.transparent,
            borderRadius: BorderRadius.circular(18),
          ),
          child: Icon(selected ? selectedIcon : icon, color: Colors.black, size: selected ? 24 : 22),
        ),
      );
}