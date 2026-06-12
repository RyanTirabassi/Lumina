// lib/screens/Psicologo/Pacientes/ConversasPsicologo.dart — V1
// Tab "Conversas" — mensagens do psicólogo com pacientes

import 'package:flutter/material.dart';
import '../Diary/TelaAgendaPsicologo.dart';
import 'MeusPacientesPsicologo.dart';
import 'DiariosPsicologo.dart';
import '../../../../chat/chat_screen.dart';

PageRouteBuilder _semAnimacao(Widget tela) => PageRouteBuilder(
      pageBuilder: (_, __, ___) => tela,
      transitionDuration: Duration.zero,
      reverseTransitionDuration: Duration.zero,
    );

class ConversasPsicologo extends StatefulWidget {
  const ConversasPsicologo({super.key});
  @override
  State<ConversasPsicologo> createState() => _ConversasPsicologoState();
}

class _ConversasPsicologoState extends State<ConversasPsicologo> {
  final _busca = TextEditingController();
  String _filtro = '';

  static const _teal = Color(0xFF4ECDC4);
  static const _blue = Color(0xFF4E79D1);
  static const _tabs = ['Cadastrados', 'Diários', 'Conversas'];

  final _conversas = <Map<String, dynamic>>[
    {'nome': 'Felipe Emanuel', 'preview': 'Perfeito!',                              'tempo': '13:45'},
    {'nome': 'Maria Oliveira',  'preview': 'Olá, gostaria de confirmar nossa con...', 'tempo': '11:20'},
    {'nome': 'Pedro Santos',    'preview': 'Obrigado pelas recomendações de lei...', 'tempo': 'Ontem'},
    {'nome': 'Carla Mendes',    'preview': 'Preciso remarcar nossa consulta da p...', 'tempo': 'Ontem'},
  ];

  final _roteiros = <String, List<ChatMsg>>{
    'Felipe Emanuel': [
      ChatMsg(tipo: TipoMsg.recebida, texto: 'Bom dia, doutor! Confirmando a sessão de hoje.'),
      ChatMsg(tipo: TipoMsg.enviada,  texto: 'Bom dia, Felipe! Confirmado para as 14:30.'),
      ChatMsg(tipo: TipoMsg.recebida, texto: 'Perfeito!'),
    ],
    'Maria Oliveira': [
      ChatMsg(tipo: TipoMsg.recebida, texto: 'Olá, gostaria de confirmar nossa consulta de hoje.'),
      ChatMsg(tipo: TipoMsg.enviada,  texto: 'Olá, Maria! Confirmada para as 16:00.'),
      ChatMsg(tipo: TipoMsg.recebida, texto: 'Ótimo, até mais tarde!'),
    ],
    'Pedro Santos': [
      ChatMsg(tipo: TipoMsg.enviada,  texto: 'Pedro, segue o material sobre técnicas de relaxamento.'),
      ChatMsg(tipo: TipoMsg.recebida, texto: 'Obrigado pelas recomendações de leitura, doutor!'),
      ChatMsg(tipo: TipoMsg.enviada,  texto: 'Qualquer dúvida pode me contatar.'),
    ],
    'Carla Mendes': [
      ChatMsg(tipo: TipoMsg.recebida, texto: 'Preciso remarcar nossa consulta da próxima semana.'),
      ChatMsg(tipo: TipoMsg.enviada,  texto: 'Sem problemas, Carla. Qual horário prefere?'),
      ChatMsg(tipo: TipoMsg.recebida, texto: 'Pode ser na quinta de tarde?'),
    ],
  };

  @override
  void dispose() { _busca.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    final bp      = MediaQuery.paddingOf(context).bottom;
    final statusH = MediaQuery.paddingOf(context).top;
    final lista   = _conversas
        .where((c) => (c['nome'] as String).toLowerCase().contains(_filtro.toLowerCase()))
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
            final sel = i == 2;
            return Expanded(
              child: GestureDetector(
                onTap: () {
                  if (i == 0) Navigator.pushReplacement(context, _semAnimacao(const MeusPacientesPsicologo()));
                  if (i == 1) Navigator.pushReplacement(context, _semAnimacao(const DiariosPsicologo()));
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
                hintText: 'Buscar conversas...',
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
          child: ListView.separated(
            padding: EdgeInsets.fromLTRB(16, 4, 16, 100 + bp),
            itemCount: lista.length + 1,
            separatorBuilder: (_, __) => const SizedBox(height: 12),
            itemBuilder: (ctx, i) {
              if (i == 0) return const Padding(
                padding: EdgeInsets.only(bottom: 4),
                child: Text('Recentes', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 15)));

              final c    = lista[i - 1];
              final nome = c['nome'] as String;

              return GestureDetector(
                onTap: () => Navigator.push(context, MaterialPageRoute(
                  builder: (_) => ChatScreen(
                    titulo: nome,
                    iniciais: nome.substring(0, 2).toUpperCase(),
                    roteiro: _roteiros[nome] ?? [],
                    corAvatar: const Color(0xFFBAD0EB),
                    corTexto: const Color(0xFF4E7ACD),
                  ),
                )),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 10, offset: const Offset(0, 4))],
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                  child: Row(children: [
                    Container(
                      width: 44, height: 44,
                      decoration: const BoxDecoration(color: Color(0xFFBAD0EB), shape: BoxShape.circle),
                      child: Center(
                        child: Text(nome.substring(0, 1),
                            style: const TextStyle(color: Color(0xFF4E79D1), fontSize: 17, fontWeight: FontWeight.w700)),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(nome, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
                      const SizedBox(height: 3),
                      Text(c['preview'] as String,
                          style: const TextStyle(color: Color(0xFF555555), fontSize: 13),
                          overflow: TextOverflow.ellipsis),
                    ])),
                    Text(c['tempo'] as String, style: const TextStyle(color: Color(0xFF888888), fontSize: 11)),
                  ]),
                ),
              );
            },
          ),
        ),
      ]),
    );
  }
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