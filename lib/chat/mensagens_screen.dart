// lib/chat/mensagens_screen.dart - V3

import 'package:flutter/material.dart';
import '../screens/Home/home_header.dart';
import '../screens/Home/modal_ajuda.dart';
import '../screens/Ranking/Conquistas.dart';
import '../screens/Home/perfil_paciente_screen.dart';
import '../screens/Exercicios/meditacao.dart';
import 'chat_screen.dart';
import 'grupos_screen.dart';

PageRouteBuilder _semAnimacao(Widget tela) => PageRouteBuilder(
  pageBuilder: (_, __, ___) => tela,
  transitionDuration: Duration.zero,
  reverseTransitionDuration: Duration.zero,
);

class MensagensScreen extends StatefulWidget {
  const MensagensScreen({super.key});
  @override
  State<MensagensScreen> createState() => _MensagensScreenState();
}

class _MensagensScreenState extends State<MensagensScreen> {
  int _navIndex = 3;
  final _busca = TextEditingController();
  String _filtro = '';

  static const _teal = Color(0xFF4ECDC4);
  static const _blue = Color(0xFF4E79D1);
  static const _tabs = ['Histórias', 'Grupos', 'Mensagens'];

  final _contatos = <Map<String, dynamic>>[
    {'nome': 'Dr. Marcelo Diogo', 'preview': 'Consulta confirmada para sexta-feira 18:30.', 'tempo': 'Há 2 horas',  'role': 'Psicólogo', 'psi': true},
    {'nome': 'Dra. Alessandra',   'preview': 'Fico no aguardo da nossa próxima sessão.',    'tempo': 'Há 6 horas',  'role': 'Psicóloga', 'psi': true},
    {'nome': 'Roberto Carlos',    'preview': 'Obrigado por compartilhar isso comigo.',       'tempo': 'Há 9 horas',  'role': 'Usuário',   'psi': false},
    {'nome': 'Jo Soares',         'preview': 'Como você está se sentindo hoje?',             'tempo': 'Há 1 dia',    'role': 'Usuário',   'psi': false},
    {'nome': 'Thiaguinho',        'preview': 'Hoje foi difícil, mas consegui passar.',       'tempo': 'Há 2 dias',   'role': 'Usuário',   'psi': false},
  ];

  final _roteiros = <String, List<ChatMsg>>{
    'Dr. Marcelo Diogo': [
      ChatMsg(tipo: TipoMsg.recebida, texto: 'Até a próxima consulta!'),
      ChatMsg(tipo: TipoMsg.data,     texto: 'Hoje'),
      ChatMsg(tipo: TipoMsg.recebida, texto: 'Bom dia, Felipe!!'),
      ChatMsg(tipo: TipoMsg.recebida, texto: 'Estou disponível para verificar seu diário da semana.'),
      ChatMsg(tipo: TipoMsg.card),
      ChatMsg(tipo: TipoMsg.enviada,  texto: 'Boa tarde, tudo bem?'),
      ChatMsg(tipo: TipoMsg.recebida, texto: 'Tudo sim, vou dar uma olhada no diário.'),
      ChatMsg(tipo: TipoMsg.enviada,  texto: 'Perfeito!'),
    ],
    'Dra. Alessandra': [
      ChatMsg(tipo: TipoMsg.recebida, texto: 'Olá, Felipe! Como passou a semana?'),
      ChatMsg(tipo: TipoMsg.enviada,  texto: 'Desafiadora, mas apliquei as técnicas que aprendemos.'),
      ChatMsg(tipo: TipoMsg.recebida, texto: 'Que ótimo! Quais você usou?'),
      ChatMsg(tipo: TipoMsg.enviada,  texto: 'Respiração diafragmática e o diário de pensamentos.'),
      ChatMsg(tipo: TipoMsg.recebida, texto: 'Perfeito! Isso mostra muito progresso.'),
      ChatMsg(tipo: TipoMsg.recebida, texto: 'Fico no aguardo da nossa próxima sessão!'),
    ],
    'Roberto Carlos': [
      ChatMsg(tipo: TipoMsg.enviada,  texto: 'Oi Roberto, tive um dia difícil hoje.'),
      ChatMsg(tipo: TipoMsg.recebida, texto: 'Pode falar, estou aqui! O que aconteceu?'),
      ChatMsg(tipo: TipoMsg.enviada,  texto: 'Bateu ansiedade no trabalho, mas usei as técnicas.'),
      ChatMsg(tipo: TipoMsg.recebida, texto: 'Que bom que você conseguiu se acalmar!'),
      ChatMsg(tipo: TipoMsg.recebida, texto: 'Obrigado por compartilhar isso comigo.'),
    ],
    'Jo Soares': [
      ChatMsg(tipo: TipoMsg.recebida, texto: 'Oi Felipe! Como você está se sentindo hoje?'),
      ChatMsg(tipo: TipoMsg.enviada,  texto: 'Hoje foi mais tranquilo, graças a Deus!'),
      ChatMsg(tipo: TipoMsg.recebida, texto: 'Que bom! Dias tranquilos são uma benção.'),
      ChatMsg(tipo: TipoMsg.enviada,  texto: 'E você, como está?'),
      ChatMsg(tipo: TipoMsg.recebida, texto: 'Bem! Me sentindo melhor a cada dia.'),
    ],
    'Thiaguinho': [
      ChatMsg(tipo: TipoMsg.recebida, texto: 'Felipe, hoje foi difícil mas consegui passar.'),
      ChatMsg(tipo: TipoMsg.enviada,  texto: 'Que bom que você passou! O que aconteceu?'),
      ChatMsg(tipo: TipoMsg.recebida, texto: 'Crise de ansiedade no trabalho, mas lembrei das técnicas.'),
      ChatMsg(tipo: TipoMsg.enviada,  texto: 'Você foi muito forte! Estou orgulhoso.'),
      ChatMsg(tipo: TipoMsg.recebida, texto: 'Obrigado! Sua amizade ajuda muito.'),
    ],
  };

  @override
  void dispose() { _busca.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    final bp      = MediaQuery.paddingOf(context).bottom;
    final statusH = MediaQuery.paddingOf(context).top;
    final lista   = _contatos
        .where((c) => (c['nome'] as String).toLowerCase().contains(_filtro.toLowerCase()))
        .toList();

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
              final sel = i == 2;
              return Expanded(
                child: GestureDetector(
                  onTap: () {
                    if (i == 0) Navigator.pop(context);
                    if (i == 1) Navigator.pushReplacement(context, _semAnimacao(const GruposScreen()));
                    // i == 2: já está em Mensagens, não faz nada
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

        // ── Lista de contatos ─────────────────────────────────────────────────
        Expanded(
          child: ListView.separated(
            padding: EdgeInsets.fromLTRB(16, 4, 16, 160 + bp),
            itemCount: lista.length + 1,
            separatorBuilder: (_, __) => const SizedBox(height: 12),
            itemBuilder: (ctx, i) {
              if (i == 0) return const Padding(
                padding: EdgeInsets.only(bottom: 4),
                child: Text('Recentes', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 15)));

              final c    = lista[i - 1];
              final nome = c['nome'] as String;
              final psi  = c['psi'] as bool;

              return GestureDetector(
                onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => ChatScreen(
                  titulo: nome,
                  iniciais: nome.substring(0, 2).toUpperCase(),
                  roteiro: _roteiros[nome] ?? [],
                  corAvatar: psi ? const Color(0xFFBAD0EB) : const Color(0xFFCECBF6),
                  corTexto:  psi ? const Color(0xFF4E7ACD) : const Color(0xFF3C3489),
                ))),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.06), blurRadius: 10, offset: const Offset(0, 4))],
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Row(children: [
                      CircleAvatar(
                        radius: 20,
                        backgroundColor: psi ? const Color(0xFFBAD0EB) : const Color(0xFFCECBF6),
                        child: Text(nome.substring(0, 2).toUpperCase(),
                          style: TextStyle(
                            color: psi ? const Color(0xFF4E7ACD) : const Color(0xFF3C3489),
                            fontSize: 13, fontWeight: FontWeight.bold))),
                      const SizedBox(width: 10),
                      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Text(nome, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
                        Text(c['tempo'] as String, style: const TextStyle(color: Color(0xFF888888), fontSize: 12)),
                      ])),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(color: const Color(0xFFBAD0EB), borderRadius: BorderRadius.circular(20)),
                        child: Text(c['role'] as String,
                            style: const TextStyle(color: Color(0xFF4E7ACD), fontSize: 11, fontWeight: FontWeight.w600))),
                    ]),
                    const SizedBox(height: 6),
                    Text(c['preview'] as String,
                        style: const TextStyle(color: Color(0xFF555555), fontSize: 13),
                        overflow: TextOverflow.ellipsis),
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