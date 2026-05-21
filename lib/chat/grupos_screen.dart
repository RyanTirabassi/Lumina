// lib/chat/grupos_screen.dart - V3

import 'package:flutter/material.dart';
import '../screens/Home/home_header.dart';
import '../screens/Home/modal_ajuda.dart';
import '../screens/Ranking/Conquistas.dart';
import '../screens/Home/perfil_paciente_screen.dart';
import '../screens/Exercicios/meditacao.dart';
import 'chat_screen.dart';
import 'mensagens_screen.dart';

PageRouteBuilder _semAnimacao(Widget tela) => PageRouteBuilder(
  pageBuilder: (_, __, ___) => tela,
  transitionDuration: Duration.zero,
  reverseTransitionDuration: Duration.zero,
);

class GruposScreen extends StatefulWidget {
  const GruposScreen({super.key});
  @override
  State<GruposScreen> createState() => _GruposScreenState();
}

class _GruposScreenState extends State<GruposScreen> {
  int _navIndex = 3;
  final _busca = TextEditingController();
  String _filtro = '';

  static const _teal = Color(0xFF4ECDC4);
  static const _blue = Color(0xFF4E79D1);
  static const _tabs = ['Histórias', 'Grupos', 'Mensagens'];

  final _grupos = [
    {'nome': 'Grupo de apoio - Sorocaba',    'preview': '~Marlon: Minha consulta com o doutor ontem foi boa.', 'hora': '4:09'},
    {'nome': 'Grupo de apoio - Votorantim',  'preview': '~Jack: Comecei a frequentar academia, tem me ajudado...', 'hora': '20:04'},
    {'nome': 'Grupo de apoio - Itapeví',     'preview': '~Rick: Estou com uma ótima profissional me atendendo...', 'hora': '18:01'},
    {'nome': 'Grupo de apoio - Porto Feliz', 'preview': '~Renato: Boa tarde a todos!', 'hora': '16:22'},
  ];

  final _roteiros = <String, List<ChatMsg>>{
    'Grupo de apoio - Sorocaba': [
      ChatMsg(tipo: TipoMsg.recebida, texto: 'Oi pessoal, minha consulta ontem foi ótima!', autor: 'Marlon'),
      ChatMsg(tipo: TipoMsg.recebida, texto: 'O doutor disse que estou evoluindo bastante.', autor: 'Marlon'),
      ChatMsg(tipo: TipoMsg.enviada,  texto: 'Que ótima notícia, Marlon!'),
      ChatMsg(tipo: TipoMsg.recebida, texto: 'Alguém mais tem consulta essa semana?', autor: 'Ana'),
      ChatMsg(tipo: TipoMsg.recebida, texto: 'Eu tenho na quinta!', autor: 'Pedro'),
      ChatMsg(tipo: TipoMsg.enviada,  texto: 'Eu também tenho na sexta. Ansioso mas confiante!'),
      ChatMsg(tipo: TipoMsg.recebida, texto: 'Boa sorte! Esse grupo ajuda muito.', autor: 'Ana'),
    ],
    'Grupo de apoio - Votorantim': [
      ChatMsg(tipo: TipoMsg.recebida, texto: 'Comecei academia essa semana!', autor: 'Jack'),
      ChatMsg(tipo: TipoMsg.recebida, texto: 'Ajudou muito a controlar a ansiedade.', autor: 'Jack'),
      ChatMsg(tipo: TipoMsg.recebida, texto: 'Eu faço caminhada e ajuda muito também!', autor: 'Carla'),
      ChatMsg(tipo: TipoMsg.enviada,  texto: 'Vou tentar também, preciso sair mais de casa.'),
      ChatMsg(tipo: TipoMsg.recebida, texto: 'Vale muito! Começa devagar.', autor: 'Jack'),
      ChatMsg(tipo: TipoMsg.recebida, texto: 'Minha terapeuta sempre recomenda exercício.', autor: 'Lucas'),
      ChatMsg(tipo: TipoMsg.enviada,  texto: 'A minha também! Começo na semana que vem.'),
    ],
    'Grupo de apoio - Itapeví': [
      ChatMsg(tipo: TipoMsg.recebida, texto: 'Estou com uma ótima profissional me atendendo!', autor: 'Rick'),
      ChatMsg(tipo: TipoMsg.recebida, texto: 'Ela é muito atenciosa e me ajuda demais.', autor: 'Rick'),
      ChatMsg(tipo: TipoMsg.enviada,  texto: 'Que bom, Rick! Como você a encontrou?'),
      ChatMsg(tipo: TipoMsg.recebida, texto: 'Pelo convênio, mas valeu pesquisar bastante.', autor: 'Rick'),
      ChatMsg(tipo: TipoMsg.recebida, texto: 'Ter um bom profissional faz toda diferença!', autor: 'Sofia'),
      ChatMsg(tipo: TipoMsg.enviada,  texto: 'Estou procurando um também, obrigado pela dica!'),
    ],
    'Grupo de apoio - Porto Feliz': [
      ChatMsg(tipo: TipoMsg.recebida, texto: 'Boa tarde! Como estão todos hoje?', autor: 'Renato'),
      ChatMsg(tipo: TipoMsg.recebida, texto: 'Hoje foi mais tranquilo pra mim!', autor: 'Luana'),
      ChatMsg(tipo: TipoMsg.enviada,  texto: 'Dia desafiador mas consegui manter a calma.'),
      ChatMsg(tipo: TipoMsg.recebida, texto: 'Isso é crescimento! Parabéns.', autor: 'Renato'),
      ChatMsg(tipo: TipoMsg.recebida, texto: 'Praticou respiração? Ajuda muito!', autor: 'Carlos'),
      ChatMsg(tipo: TipoMsg.enviada,  texto: 'Sim! 4 segundos entrando, segurando e saindo.'),
      ChatMsg(tipo: TipoMsg.recebida, texto: 'Exatamente essa técnica! Ótimo!', autor: 'Carlos'),
    ],
  };

  @override
  void dispose() { _busca.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    final bp      = MediaQuery.paddingOf(context).bottom;
    final statusH = MediaQuery.paddingOf(context).top;
    final lista   = _grupos.where((g) => g['nome']!.toLowerCase().contains(_filtro.toLowerCase())).toList();

    return Scaffold(
      backgroundColor: const Color(0xFFF1F4F8),
      extendBody: true,

      // ── Bottom nav — idêntico ao Historias.dart ──────────────────────────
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

      body: Column(children: [
        // ── Header — idêntico ao Historias.dart ─────────────────────────────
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

        // ── Tabs ─────────────────────────────────────────────────────────────
        Container(
          color: Colors.white,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          child: Row(
            children: List.generate(_tabs.length, (i) {
              final sel = i == 1;
              return Expanded(
                child: GestureDetector(
                  onTap: () {
                    if (i == 0) Navigator.pop(context);
                    // i == 1: já está em Grupos, não faz nada
                    if (i == 2) Navigator.pushReplacement(context, _semAnimacao(const MensagensScreen()));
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

        // ── Busca ────────────────────────────────────────────────────────────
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
              controller: _busca,
              decoration: const InputDecoration(
                hintText: 'Buscar grupos...',
                hintStyle: TextStyle(color: Color(0xFF999999), fontSize: 14),
                prefixIcon: Icon(Icons.search, color: Color(0xFF999999), size: 20),
                border: InputBorder.none,
                contentPadding: EdgeInsets.symmetric(vertical: 12),
              ),
              onChanged: (v) => setState(() => _filtro = v),
            ),
          ),
        ),

        // ── Lista de grupos ───────────────────────────────────────────────────
        Expanded(
          child: lista.isEmpty
            ? const Center(child: Text('Nenhum grupo encontrado', style: TextStyle(color: Color(0xFF999999))))
            : ListView.separated(
                padding: EdgeInsets.fromLTRB(16, 4, 16, 160 + bp),
                itemCount: lista.length,
                separatorBuilder: (_, __) => const SizedBox(height: 12),
                itemBuilder: (ctx, i) {
                  final g = lista[i];
                  return GestureDetector(
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => ChatScreen(
                      titulo: g['nome']!, iniciais: g['nome']![0],
                      roteiro: _roteiros[g['nome']] ?? [],
                      corAvatar: const Color(0xFFE0EBFF), corTexto: const Color(0xFF4E7ACD),
                    ))),
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.06), blurRadius: 10, offset: const Offset(0, 4))],
                      ),
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                      child: Row(children: [
                        Container(
                          width: 40, height: 40,
                          decoration: BoxDecoration(color: const Color(0xFFE0EBFF), borderRadius: BorderRadius.circular(10)),
                          child: const Icon(Icons.group, color: Color(0xFF4E7ACD), size: 22)),
                        const SizedBox(width: 12),
                        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          Text(g['nome']!, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
                          const SizedBox(height: 3),
                          Text(g['preview']!, style: const TextStyle(color: Color(0xFF888888), fontSize: 12), overflow: TextOverflow.ellipsis),
                        ])),
                        Text(g['hora']!, style: const TextStyle(color: Color(0xFF888888), fontSize: 11)),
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