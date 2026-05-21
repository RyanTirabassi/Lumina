// lib/chat/Historias.dart — V1

import 'package:flutter/material.dart';
import '../screens/Home/home_header.dart';
import '../screens/Home/home_widgets.dart';
import '../screens/Home/modal_ajuda.dart';
import '../screens/Ranking/Conquistas.dart';
import '../screens/Home/perfil_paciente_screen.dart';
import '../screens/Exercicios/meditacao.dart';
import '../screens/Home/perfil_paciente_screen.dart';
import '../screens/Exercicios/meditacao.dart';
import 'AdicionarRelato.dart';
import 'grupos_screen.dart';
import 'mensagens_screen.dart';
import 'historia_curtida.dart';
import 'historia_comentarios.dart';

class Historias extends StatefulWidget {
  const Historias({super.key});
  @override
  HistoriasState createState() => HistoriasState();
}

class HistoriasState extends State<Historias> {
  int _navIndex = 3;
  int _tabIndex = 0;
  final TextEditingController _buscaController = TextEditingController();

  static const _teal = Color(0xFF4ECDC4);
  static const _blue = Color(0xFF4E79D1);

  static const _tabs = ['Histórias', 'Grupos', 'Mensagens'];

  static const _historias = [
    {'tag': 'Ansiedade',  'horas': '2',  'curtidas': '24', 'comentarios': '8',  'texto': 'Descobri que praticar meditação por apenas 5 minutos todos os dias tem me ajudado muito com minha ansiedade. Comecei há um mês e já sinto diferença...'},
    {'tag': 'Depressão',  'horas': '5',  'curtidas': '40', 'comentarios': '15', 'texto': 'Depois de muito tempo lutando contra a depressão, finalmente encontrei um hobby que me ajuda a me sentir melhor. Comecei a pintar e isso tem sido terapêutico...'},
    {'tag': 'TDAH',       'horas': '11', 'curtidas': '34', 'comentarios': '22', 'texto': 'Me perdia nas tarefas e esquecia compromissos o tempo todo. Um hábito simples que mudou tudo foi usar um planner diário. Anoto tudo, até coisas pequenas.'},
    {'tag': 'TDAH',       'horas': '11', 'curtidas': '18', 'comentarios': '6',  'texto': 'Aprendi que pequenas pausas durante o estudo me ajudam muito mais do que tentar focar por horas seguidas sem parar...'},
  ];

  @override
  void dispose() {
    _buscaController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bp = MediaQuery.paddingOf(context).bottom;
    final statusH = MediaQuery.paddingOf(context).top;

    return Scaffold(
      backgroundColor: const Color(0xFFF1F4F8),
      extendBody: true,
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const AdicionarRelato())),
        backgroundColor: _teal,
        shape: const CircleBorder(),
        child: const Icon(Icons.add, color: Colors.black, size: 28),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      bottomNavigationBar: Theme(
        data: Theme.of(context).copyWith(canvasColor: Colors.transparent),
        child: HomeBottomNav(
          index: _navIndex,
          onTap: (i) {
            if (i == 2) { showModalAjuda(context); return; }
            if (i == 0) { Navigator.pushNamedAndRemoveUntil(context, '/home', (route) => false); return; }
            if (i == 1) {
              Navigator.push(context, MaterialPageRoute(builder: (_) => const Conquistas()));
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
      body: Column(
        children: [
          // ── Header teal ───────────────────────────────────────────────────
          Container(
            color: _teal,
            padding: EdgeInsets.only(top: statusH + 16, left: 20, right: 20, bottom: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Chat',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 32,
                      fontWeight: FontWeight.w900,
                      shadows: [
                        Shadow(color: Color(0x4D000000), offset: Offset(0, 3), blurRadius: 5),
                        Shadow(color: Color(0x26000000), offset: Offset(0, 6), blurRadius: 8),
                      ],
                    )),
                // Avatar
                GestureDetector(
                  onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const PerfilPacienteScreen())),
                  child: Container(
                    width: 48, height: 48,
                    decoration: BoxDecoration(
                      color: const Color(0xFF6E32D8),
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 2),
                    ),
                    child: ClipOval(
                      child: Image.network(
                        'https://storage.googleapis.com/tagjs-prod.appspot.com/v1/FaLwaFUZ2Z/re77cam5_expires_30_days.png',
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // ── Tabs ──────────────────────────────────────────────────────────
          Container(
            color: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: Row(
              children: List.generate(_tabs.length, (i) {
                final sel = i == _tabIndex;
                return Expanded(
                  child: GestureDetector(
                    onTap: () {
                      if (i == 1) Navigator.push(context, _semAnimacao(const GruposScreen()));
                      if (i == 2) Navigator.push(context, _semAnimacao(const MensagensScreen()));
                      // i == 0: já está em Histórias, não faz nada
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      decoration: BoxDecoration(
                        color: sel ? _blue : Colors.transparent,
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: Text(_tabs[i],
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: sel ? Colors.white : const Color(0xFF888888),
                            fontWeight: sel ? FontWeight.w700 : FontWeight.w500,
                            fontSize: 14,
                          )),
                    ),
                  ),
                );
              }),
            ),
          ),

          // ── Busca ─────────────────────────────────────────────────────────
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: Container(
              height: 44,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(30),
                boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.06), blurRadius: 8)],
              ),
              child: TextField(
                controller: _buscaController,
                decoration: const InputDecoration(
                  hintText: 'Buscar histórias...',
                  hintStyle: TextStyle(color: Color(0xFF999999), fontSize: 14),
                  prefixIcon: Icon(Icons.search, color: Color(0xFF999999), size: 20),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(vertical: 12),
                ),
              ),
            ),
          ),

          // ── Lista de histórias ────────────────────────────────────────────
          Expanded(
            child: ListView.separated(
              padding: EdgeInsets.fromLTRB(16, 4, 16, 160 + bp),
              itemCount: _historias.length,
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemBuilder: (_, i) => _CardHistoria(item: _historias[i]),
            ),
          ),
        ],
      ),
    );
  }
}

PageRouteBuilder _semAnimacao(Widget tela) => PageRouteBuilder(
  pageBuilder: (_, __, ___) => tela,
  transitionDuration: Duration.zero,
  reverseTransitionDuration: Duration.zero,
);

// ── Card de história ──────────────────────────────────────────────────────────
class _CardHistoria extends StatelessWidget {
  final Map<String, String> item;
  const _CardHistoria({required this.item});

  static const _blue = Color(0xFF4E79D1);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.06), blurRadius: 10, offset: const Offset(0, 4))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Linha do topo: avatar + nome + tag
          Row(
            children: [
              CircleAvatar(
                radius: 22, backgroundColor: _blue,
                child: const Text('A', style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w700)),
              ),
              const SizedBox(width: 10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Anônimo', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 15)),
                  Text('Há ${item['horas']} horas', style: const TextStyle(color: Color(0xFF777777), fontSize: 12)),
                ],
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                decoration: BoxDecoration(
                  color: const Color(0xFFC8D9F2),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(item['tag']!,
                    style: const TextStyle(color: _blue, fontSize: 11, fontWeight: FontWeight.w600)),
              ),
            ],
          ),
          const SizedBox(height: 12),
          // Texto
          Text(item['texto']!,
              maxLines: 3, overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 13, color: Colors.black, height: 1.45)),
          const SizedBox(height: 12),
          // Rodapé: curtidas + comentários + ler mais
          Row(
            children: [
              BotaoCurtida(count: int.parse(item['curtidas']!)),
              const SizedBox(width: 6),
              GestureDetector(
                onTap: () => showComentarios(context, item['tag']!),
                child: Row(
                  children: [
                    const Icon(Icons.chat_bubble, size: 17, color: Color(0xFF9A9A9A)),
                    const SizedBox(width: 5),
                    Text(item['comentarios']!, style: const TextStyle(fontSize: 13, color: Color(0xFF9A9A9A))),
                  ],
                ),
              ),
              const Spacer(),
              const Text('Ler mais', style: TextStyle(fontSize: 12, color: Color(0xFF9A9A9A), fontWeight: FontWeight.w500)),
            ],
          ),
        ],
      ),
    );
  }
}