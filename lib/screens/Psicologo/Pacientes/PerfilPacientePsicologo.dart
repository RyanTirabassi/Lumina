// lib/screens/Psicologo/Pacientes/PerfilPacientePsicologo.dart — V1
// Tela de perfil completo do paciente — visão do psicólogo
// Design: header escuro com avatar + nome, seções de info, histórico de humor e notas clínicas

import 'package:flutter/material.dart';
import '../../../../chat/chat_screen.dart';

class PerfilPacientePsicologo extends StatefulWidget {
  final Map<String, String> paciente;

  const PerfilPacientePsicologo({super.key, required this.paciente});

  @override
  PerfilPacientePsicologoState createState() => PerfilPacientePsicologoState();
}

class PerfilPacientePsicologoState extends State<PerfilPacientePsicologo>
    with SingleTickerProviderStateMixin {
  late TabController _tabCtrl;
  final _notaController = TextEditingController();
  bool _editandoNota = false;

  static const _blue  = Color(0xFF4E79D1);
  static const _teal  = Color(0xFF4ECDC4);

  // Dados fictícios de humor (últimos 7 dias)
  final _humor = [
    {'dia': 'Seg', 'emoji': '😐', 'nivel': 3},
    {'dia': 'Ter', 'emoji': '😢', 'nivel': 1},
    {'dia': 'Qua', 'emoji': '😕', 'nivel': 2},
    {'dia': 'Qui', 'emoji': '😐', 'nivel': 3},
    {'dia': 'Sex', 'emoji': '🙂', 'nivel': 4},
    {'dia': 'Sáb', 'emoji': '😄', 'nivel': 5},
    {'dia': 'Dom', 'emoji': '🙂', 'nivel': 4},
  ];

  // Histórico de consultas fictício
  final _consultas = [
    {'data': '12/05/2025', 'duracao': '60 min', 'canal': 'Videochamada', 'status': 'Realizada'},
    {'data': '28/04/2025', 'duracao': '45 min', 'canal': 'Presencial',   'status': 'Realizada'},
    {'data': '14/04/2025', 'duracao': '60 min', 'canal': 'Videochamada', 'status': 'Realizada'},
    {'data': '31/03/2025', 'duracao': '60 min', 'canal': 'Presencial',   'status': 'Cancelada'},
  ];

  String _notaClinica = 'Paciente apresenta evolução positiva nas técnicas de respiração. Relata dificuldades com sono nas semanas de maior pressão no trabalho. Considerar ajuste de frequência nas sessões.';

  @override
  void initState() {
    super.initState();
    _tabCtrl = TabController(length: 3, vsync: this);
    _notaController.text = _notaClinica;
  }

  @override
  void dispose() {
    _tabCtrl.dispose();
    _notaController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.paciente;

    return Scaffold(
      backgroundColor: const Color(0xFFF0F4FA),
      body: Column(
        children: [
          // ── Header escuro ──────────────────────────────────────────────────
          _buildHeader(p),

          // ── Tabs ──────────────────────────────────────────────────────────
          Container(
            color: Colors.white,
            child: TabBar(
              controller: _tabCtrl,
              labelColor: _blue,
              unselectedLabelColor: const Color(0xFF888888),
              indicatorColor: _blue,
              indicatorWeight: 2.5,
              labelStyle: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700),
              tabs: const [
                Tab(text: 'Visão Geral'),
                Tab(text: 'Humor'),
                Tab(text: 'Consultas'),
              ],
            ),
          ),

          // ── Conteúdo ───────────────────────────────────────────────────────
          Expanded(
            child: TabBarView(
              controller: _tabCtrl,
              children: [
                _buildVisaoGeral(p),
                _buildHumor(),
                _buildConsultas(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ── Header ─────────────────────────────────────────────────────────────────
  Widget _buildHeader(Map<String, String> p) {
    final statusH = MediaQuery.paddingOf(context).top;
    return Container(
      color: const Color(0xFF1A2540),
      child: SafeArea(
        bottom: false,
        child: Stack(
          children: [
            // Círculos decorativos
            Positioned(top: -20, right: -30,
                child: _circulo(160, 0.05)),
            Positioned(bottom: 0, left: -20,
                child: _circulo(100, 0.04)),

            Padding(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
              child: Column(
                children: [
                  // Voltar + ações
                  Row(
                    children: [
                      GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: Container(
                          width: 34, height: 34,
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.1),
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.white.withOpacity(0.15)),
                          ),
                          child: const Icon(Icons.chevron_left, color: Colors.white, size: 22),
                        ),
                      ),
                      const SizedBox(width: 10),
                      const Expanded(
                        child: Text('Perfil do Paciente',
                            style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w700)),
                      ),
                      GestureDetector(
                        onTap: () => Navigator.push(context, MaterialPageRoute(
                          builder: (_) => ChatScreen(
                            titulo: p['nome']!,
                            iniciais: p['nome']!.substring(0, 2).toUpperCase(),
                            roteiro: const [],
                            corAvatar: const Color(0xFFBAD0EB),
                            corTexto: const Color(0xFF4E7ACD),
                          ),
                        )),
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                          decoration: BoxDecoration(
                            color: _teal,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: const Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Icons.chat_bubble_outline_rounded, color: Colors.white, size: 14),
                              SizedBox(width: 6),
                              Text('Mensagem', style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w700)),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  // Avatar + nome
                  Row(
                    children: [
                      Container(
                        width: 64, height: 64,
                        decoration: BoxDecoration(
                          color: _blue.withOpacity(0.2),
                          shape: BoxShape.circle,
                          border: Border.all(color: _teal, width: 2.5),
                        ),
                        child: Center(
                          child: Text(p['nome']!.substring(0, 1),
                              style: const TextStyle(color: Colors.white, fontSize: 26, fontWeight: FontWeight.w800)),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(p['nome']!,
                                style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w800)),
                            const SizedBox(height: 4),
                            Text('${p['idade']} · Em tratamento desde ${p['desde']}',
                                style: TextStyle(color: Colors.white.withOpacity(0.55), fontSize: 12)),
                            const SizedBox(height: 8),
                            // Tags de info
                            Row(
                              children: [
                                _tag('${p['diarios']} diários', Icons.menu_book_rounded),
                                const SizedBox(width: 8),
                                _tag(p['proxima']!, Icons.calendar_month_rounded),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _tag(String texto, IconData icon) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.1),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.white.withOpacity(0.15)),
        ),
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          Icon(icon, size: 11, color: _teal),
          const SizedBox(width: 4),
          Text(texto, style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.w500)),
        ]),
      );

  Widget _circulo(double size, double opacity) => Container(
        width: size, height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: Colors.white.withOpacity(opacity), width: 1.5),
        ),
      );

  // ── Tab 1: Visão Geral ─────────────────────────────────────────────────────
  Widget _buildVisaoGeral(Map<String, String> p) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(18, 18, 18, 40),
      children: [
        // Card de status
        _Secao(
          titulo: 'Status do Tratamento',
          child: Row(children: [
            _StatusItem(label: 'Sessões', valor: '12', cor: _blue),
            _StatusItem(label: 'Diários', valor: p['diarios']!, cor: _teal),
            _StatusItem(label: 'Faltas', valor: '1', cor: const Color(0xFFE74C3C)),
          ]),
        ),

        const SizedBox(height: 14),

        // Nota clínica
        _Secao(
          titulo: 'Nota Clínica',
          acao: GestureDetector(
            onTap: () => setState(() => _editandoNota = !_editandoNota),
            child: Text(_editandoNota ? 'Salvar' : 'Editar',
                style: const TextStyle(color: _blue, fontSize: 12, fontWeight: FontWeight.w700)),
          ),
          child: _editandoNota
              ? TextField(
                  controller: _notaController,
                  maxLines: 5,
                  style: const TextStyle(fontSize: 13, color: Colors.black87, height: 1.5),
                  onChanged: (v) => _notaClinica = v,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: const BorderSide(color: _blue),
                    ),
                    contentPadding: const EdgeInsets.all(12),
                  ),
                )
              : Text(_notaClinica,
                  style: const TextStyle(fontSize: 13, color: Colors.black87, height: 1.55)),
        ),

        const SizedBox(height: 14),

        // Próxima consulta
        _Secao(
          titulo: 'Próxima Consulta',
          child: Row(children: [
            Container(
              width: 42, height: 42,
              decoration: BoxDecoration(
                color: _teal.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(Icons.calendar_month_rounded, color: _teal, size: 22),
            ),
            const SizedBox(width: 12),
            Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(p['proxima']!,
                  style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w800, color: Color(0xFF1A2540))),
              const Text('Videochamada · 60 min',
                  style: TextStyle(fontSize: 12, color: Color(0xFF6B7280))),
            ]),
            const Spacer(),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: _blue,
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Text('Iniciar', style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w700)),
            ),
          ]),
        ),
      ],
    );
  }

  // ── Tab 2: Humor ───────────────────────────────────────────────────────────
  Widget _buildHumor() {
    return ListView(
      padding: const EdgeInsets.fromLTRB(18, 18, 18, 40),
      children: [
        _Secao(
          titulo: 'Humor — Últimos 7 dias',
          child: Column(children: [
            // Barra de humor
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: _humor.map((h) {
                final nivel = h['nivel'] as int;
                final cor = [
                  const Color(0xFFE74C3C),
                  const Color(0xFFE67E22),
                  const Color(0xFFF39C12),
                  const Color(0xFF2ECC71),
                  const Color(0xFF27AE60),
                ][nivel - 1];

                return Column(children: [
                  Text(h['emoji'] as String, style: const TextStyle(fontSize: 22)),
                  const SizedBox(height: 6),
                  Container(
                    width: 28,
                    height: nivel * 16.0,
                    decoration: BoxDecoration(
                      color: cor.withOpacity(0.8),
                      borderRadius: BorderRadius.circular(6),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(h['dia'] as String,
                      style: const TextStyle(fontSize: 10, color: Color(0xFF6B7280))),
                ]);
              }).toList(),
            ),

            const SizedBox(height: 16),
            const Divider(),
            const SizedBox(height: 12),

            // Legenda
            Wrap(
              spacing: 12, runSpacing: 8,
              children: [
                _LegendaItem(cor: const Color(0xFFE74C3C), label: 'Péssimo'),
                _LegendaItem(cor: const Color(0xFFE67E22), label: 'Ruim'),
                _LegendaItem(cor: const Color(0xFFF39C12), label: 'Ok'),
                _LegendaItem(cor: const Color(0xFF2ECC71), label: 'Bem'),
                _LegendaItem(cor: const Color(0xFF27AE60), label: 'Ótimo'),
              ],
            ),
          ]),
        ),

        const SizedBox(height: 14),

        _Secao(
          titulo: 'Tendência',
          child: Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: const Color(0xFF2ECC71).withOpacity(0.08),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color(0xFF2ECC71).withOpacity(0.3)),
            ),
            child: const Row(children: [
              Icon(Icons.trending_up_rounded, color: Color(0xFF27AE60), size: 28),
              SizedBox(width: 12),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text('Tendência positiva', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 13, color: Color(0xFF1A2540))),
                  SizedBox(height: 2),
                  Text('Humor melhorou nos últimos 4 dias consecutivos.',
                      style: TextStyle(fontSize: 12, color: Color(0xFF6B7280))),
                ]),
              ),
            ]),
          ),
        ),
      ],
    );
  }

  // ── Tab 3: Consultas ────────────────────────────────────────────────────────
  Widget _buildConsultas() {
    return ListView(
      padding: const EdgeInsets.fromLTRB(18, 18, 18, 40),
      children: [
        _Secao(
          titulo: 'Histórico de Consultas',
          child: Column(
            children: _consultas.map((c) {
              final realizada = c['status'] == 'Realizada';
              return Container(
                margin: const EdgeInsets.only(bottom: 10),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: realizada ? const Color(0xFFF0F9FF) : const Color(0xFFFDECEC),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: realizada
                        ? const Color(0xFFBAD0EB)
                        : const Color(0xFFE74C3C).withOpacity(0.3),
                  ),
                ),
                child: Row(children: [
                  Container(
                    width: 40, height: 40,
                    decoration: BoxDecoration(
                      color: realizada
                          ? _blue.withOpacity(0.1)
                          : const Color(0xFFE74C3C).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(
                      realizada ? Icons.check_circle_outline_rounded : Icons.cancel_outlined,
                      color: realizada ? _blue : const Color(0xFFE74C3C),
                      size: 20,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(c['data']!,
                          style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13, color: Color(0xFF1A2540))),
                      Text('${c['canal']} · ${c['duracao']}',
                          style: const TextStyle(fontSize: 11, color: Color(0xFF6B7280))),
                    ]),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: realizada
                          ? _blue.withOpacity(0.1)
                          : const Color(0xFFE74C3C).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(c['status']!,
                        style: TextStyle(
                          color: realizada ? _blue : const Color(0xFFE74C3C),
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                        )),
                  ),
                ]),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
}

// ── Widgets auxiliares ────────────────────────────────────────────────────────
class _Secao extends StatelessWidget {
  final String titulo;
  final Widget child;
  final Widget? acao;

  const _Secao({required this.titulo, required this.child, this.acao});

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 10, offset: const Offset(0, 4))],
        ),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            Container(
              width: 3, height: 16,
              decoration: BoxDecoration(
                color: const Color(0xFF4E79D1),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(width: 8),
            Text(titulo, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w800, color: Color(0xFF1A2540))),
            if (acao != null) ...[const Spacer(), acao!],
          ]),
          const SizedBox(height: 14),
          child,
        ]),
      );
}

class _StatusItem extends StatelessWidget {
  final String label, valor;
  final Color cor;
  const _StatusItem({required this.label, required this.valor, required this.cor});

  @override
  Widget build(BuildContext context) => Expanded(
        child: Column(children: [
          Text(valor, style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800, color: cor)),
          Text(label, style: const TextStyle(fontSize: 11, color: Color(0xFF6B7280))),
        ]),
      );
}

class _LegendaItem extends StatelessWidget {
  final Color cor;
  final String label;
  const _LegendaItem({required this.cor, required this.label});

  @override
  Widget build(BuildContext context) => Row(mainAxisSize: MainAxisSize.min, children: [
        Container(width: 10, height: 10, decoration: BoxDecoration(color: cor, shape: BoxShape.circle)),
        const SizedBox(width: 5),
        Text(label, style: const TextStyle(fontSize: 11, color: Color(0xFF6B7280))),
      ]);
}