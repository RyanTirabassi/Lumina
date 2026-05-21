// lib/screens/Exercicios/meditacao.dart — V2
// Reescrito com base nos padrões visuais do Chat (Historias/Grupos/Mensagens)

import 'package:flutter/material.dart';
import '../Home/home_header.dart';
import '../Home/modal_ajuda.dart';
import '../Home/home_widgets.dart';
import '../Ranking/Conquistas.dart';
import '../../chat/Historias.dart';
import '../Home/perfil_paciente_screen.dart';

class ExerciciosPage extends StatefulWidget {
  const ExerciciosPage({super.key});
  @override
  State<ExerciciosPage> createState() => _ExerciciosPageState();
}

class _ExerciciosPageState extends State<ExerciciosPage>
    with SingleTickerProviderStateMixin {
  int _navIndex = 4;
  late TabController _tab;

  static const _teal = Color(0xFF4ECDC4);
  static const _blue = Color(0xFF4E79D1);
  static const _tabs = ['Respiração', 'Meditação', 'Foco', 'Diário'];

  // ── Dados ────────────────────────────────────────────────────────────────
  static const _respiracao = [
    _Ex(icon: Icons.air, titulo: 'Respiração 4-7-8', duracao: '5 minutos', nivel: 'Nível iniciante',
        descricao: 'Também conhecida como "Respiração Relaxante", ajuda a promover um sono de qualidade e reduzir a ansiedade.', reps: '3 vezes'),
    _Ex(icon: Icons.crop_square, titulo: 'Respiração Quadrada', duracao: '7 minutos', nivel: 'Nível intermediário',
        descricao: 'Também conhecida como Respiração de Quatro Cantos, é uma técnica simples e efetiva para aliviar o estresse.', reps: '1 vez'),
    _Ex(icon: Icons.cloud_outlined, titulo: 'Respiração Diafragmática', duracao: '10 minutos', nivel: 'Nível avançado',
        descricao: 'Técnica de respiração profunda que utiliza o diafragma, ajudando a reduzir o estresse e melhorar a concentração.', reps: '', bloqueado: true),
  ];

  static const _meditacao = [
    _Ex(icon: Icons.self_improvement, titulo: 'Meditação para Iniciantes', duracao: '5 minutos', nivel: 'Nível iniciante',
        descricao: 'Uma introdução suave à meditação, perfeita para quem está começando a praticar atenção plena.', reps: '2 vezes'),
    _Ex(icon: Icons.spa_outlined, titulo: 'Redução de Ansiedade', duracao: '10 minutos', nivel: 'Nível intermediário',
        descricao: 'Meditação focada em acalmar a mente e reduzir os sintomas de ansiedade através da atenção plena.', reps: '0 vezes'),
    _Ex(icon: Icons.nightlight_round, titulo: 'Meditação para Dormir', duracao: '15 minutos', nivel: 'Nível intermediário',
        descricao: 'Prática relaxante para ajudar a acalmar a mente antes de dormir e melhorar a qualidade do sono.', reps: '', bloqueado: true),
  ];

  static const _foco = [
    _Ex(icon: Icons.timer_outlined, titulo: 'Técnica Pomodoro', duracao: '25 minutos', nivel: 'Nível iniciante',
        descricao: 'Método de gerenciamento de tempo que divide o trabalho em intervalos de 25 minutos, seguidos por breves pausas.', reps: '1 vezes'),
    _Ex(icon: Icons.extension_outlined, titulo: 'Exercício de Atenção', duracao: '10 minutos', nivel: 'Nível intermediário',
        descricao: 'Atividade interativa para treinar a atenção seletiva e melhorar a capacidade de concentração.', reps: '0 vezes'),
    _Ex(icon: Icons.list_alt_outlined, titulo: 'Planejamento Estruturado', duracao: '15 minutos', nivel: 'Nível intermediário',
        descricao: 'Técnica para organizar tarefas e criar uma estrutura diária, especialmente útil para pessoas com TDAH.', reps: '', bloqueado: true),
  ];

  @override
  void initState() {
    super.initState();
    _tab = TabController(length: 4, vsync: this);
    _tab.addListener(() => setState(() {}));
  }

  @override
  void dispose() { _tab.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    final statusH = MediaQuery.paddingOf(context).top;
    final bp = MediaQuery.paddingOf(context).bottom;

    return Scaffold(
      backgroundColor: _teal,
      extendBody: true,
      bottomNavigationBar: Theme(
        data: Theme.of(context).copyWith(canvasColor: Colors.transparent),
        child: HomeBottomNav(index: _navIndex, onTap: (i) {
          if (i == 2) { showModalAjuda(context); return; }
          if (i == 0) { Navigator.pushNamedAndRemoveUntil(context, '/home', (r) => false); return; }
          if (i == 1) { Navigator.push(context, MaterialPageRoute(builder: (_) => const Conquistas())); return; }
          if (i == 3) { Navigator.push(context, MaterialPageRoute(builder: (_) => const Historias())); return; }
          setState(() => _navIndex = i);
        }),
      ),
      body: Column(children: [
        // ── Header teal ────────────────────────────────────────────────────
        SizedBox(
          height: statusH + 80,
          child: Stack(children: [
            // Bolhas decorativas
            Positioned(top: statusH,      right: 80,  child: _Bubble(56, const Color(0x33FFFFFF))),
            Positioned(top: statusH + 20, right: 20,  child: _Bubble(36, const Color(0x22FFFFFF))),
            Positioned(top: statusH + 10, right: 130, child: _Bubble(24, const Color(0x1AFFFFFF))),
            // Conteúdo
            Padding(
              padding: EdgeInsets.only(top: statusH + 20, left: 20, right: 20),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      width: 34, height: 34,
                      decoration: BoxDecoration(color: Colors.white24, shape: BoxShape.circle),
                      child: const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.white, size: 16),
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Text('Exercícios', style: TextStyle(
                    color: Colors.white, fontSize: 28, fontWeight: FontWeight.w900,
                    shadows: [Shadow(color: Color(0x4D000000), offset: Offset(0, 3), blurRadius: 5)],
                  )),
                  const Spacer(),
                  Container(
                    width: 48, height: 48,
                    decoration: BoxDecoration(
                      color: const Color(0xFF6E32D8), shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 2),
                    ),
                    child: GestureDetector(
                      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const PerfilPacienteScreen())),
                      child: ClipOval(child: Image.network(
                        'https://storage.googleapis.com/tagjs-prod.appspot.com/v1/FaLwaFUZ2Z/re77cam5_expires_30_days.png',
                        fit: BoxFit.cover,
                      )),
                    ),
                  ),
                ],
              ),
            ),
          ]),
        ),

        // ── Conteúdo branco arredondado ────────────────────────────────────
        Expanded(
          child: Container(
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
            ),
            child: Column(children: [
              const SizedBox(height: 12),

              // ── Tab chips ────────────────────────────────────────────────
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Row(
                  children: List.generate(_tabs.length, (i) {
                    final sel = _tab.index == i;
                    return Expanded(
                      child: GestureDetector(
                        onTap: () => _tab.animateTo(i),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          margin: const EdgeInsets.symmetric(horizontal: 3),
                          padding: const EdgeInsets.symmetric(vertical: 9),
                          decoration: BoxDecoration(
                            color: sel ? _blue : const Color(0xFFF3F5FA),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(_tabs[i],
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: sel ? Colors.white : Colors.black54,
                              fontWeight: sel ? FontWeight.w700 : FontWeight.w500,
                              fontSize: 12,
                            )),
                        ),
                      ),
                    );
                  }),
                ),
              ),

              const SizedBox(height: 4),

              // ── TabBarView ───────────────────────────────────────────────
              Expanded(
                child: TabBarView(
                  controller: _tab,
                  children: [
                    _TabContent(
                      titulo: 'Exercícios de Respiração',
                      subtitulo: 'Técnicas de respiração para acalmar a mente\ne reduzir a ansiedade',
                      exercicios: _respiracao,
                    ),
                    _TabContent(
                      titulo: 'Meditação Guiada',
                      subtitulo: 'Práticas de meditação para cultivar a atenção\nplena e reduzir o estresse.',
                      exercicios: _meditacao,
                    ),
                    _TabContent(
                      titulo: 'Exercícios de Foco',
                      subtitulo: 'Atividades para melhorar a concentração e\ngerenciar os sintomas de TDAH.',
                      exercicios: _foco,
                    ),
                    _TabDiario(bp: bp),
                  ],
                ),
              ),
            ]),
          ),
        ),
      ]),
    );
  }
}

// ── Bolha decorativa ──────────────────────────────────────────────────────────
class _Bubble extends StatelessWidget {
  final double size;
  final Color color;
  const _Bubble(this.size, this.color);
  @override
  Widget build(BuildContext context) =>
      Container(width: size, height: size,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle));
}

// ── Aba genérica (Respiração / Meditação / Foco) ──────────────────────────────
class _TabContent extends StatelessWidget {
  final String titulo, subtitulo;
  final List<_Ex> exercicios;
  const _TabContent({required this.titulo, required this.subtitulo, required this.exercicios});

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      const SizedBox(height: 16),
      Text(titulo, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
      const SizedBox(height: 4),
      Text(subtitulo,
        textAlign: TextAlign.center,
        style: const TextStyle(fontSize: 12, color: Colors.black54, height: 1.4)),
      const SizedBox(height: 12),
      Expanded(
        child: ListView.separated(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 100),
          itemCount: exercicios.length,
          separatorBuilder: (_, __) => const SizedBox(height: 12),
          itemBuilder: (_, i) => _CardExercicio(ex: exercicios[i]),
        ),
      ),
    ]);
  }
}

// ── Card de exercício ─────────────────────────────────────────────────────────
class _CardExercicio extends StatelessWidget {
  final _Ex ex;
  const _CardExercicio({required this.ex});

  static const _blue = Color(0xFF4E79D1);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: ex.bloqueado ? Border.all(color: const Color(0xFF6E32D8).withValues(alpha: 0.4), width: 1.5) : null,
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.08), blurRadius: 12, offset: const Offset(0, 4))],
      ),
      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        // Ícone
        Container(
          width: 48, height: 48,
          decoration: BoxDecoration(
            color: const Color(0xFFE9F7F6), shape: BoxShape.circle,
            border: Border.all(color: const Color(0xFFCCEEEC)),
          ),
          child: Icon(ex.icon, color: const Color(0xFF4ECDC4), size: 24),
        ),
        const SizedBox(width: 12),
        // Texto
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(ex.titulo, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700)),
          const SizedBox(height: 2),
          Text('${ex.duracao} • ${ex.nivel}',
            style: const TextStyle(color: Colors.black45, fontSize: 11)),
          const SizedBox(height: 6),
          Text(ex.descricao,
            style: const TextStyle(fontSize: 12, color: Colors.black87, height: 1.4)),
          const SizedBox(height: 10),
          Row(children: [
            // Botão Iniciar
            SizedBox(
              height: 34,
              child: ElevatedButton(
                onPressed: ex.bloqueado ? null : () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: _blue, foregroundColor: Colors.white,
                  elevation: 0, padding: const EdgeInsets.symmetric(horizontal: 20),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                ),
                child: const Text('Iniciar', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 13)),
              ),
            ),
            const Spacer(),
            // Repetições ou Bloqueado
            if (ex.bloqueado) ...[
              const Icon(Icons.lock_outline, size: 14, color: Colors.black45),
              const SizedBox(width: 4),
              const Text('Bloqueado', style: TextStyle(fontSize: 11, color: Colors.black45)),
            ] else ...[
              const Icon(Icons.play_circle_outline, size: 15, color: Colors.black45),
              const SizedBox(width: 4),
              Text(ex.reps, style: const TextStyle(fontSize: 11, color: Colors.black45)),
            ],
          ]),
        ])),
      ]),
    );
  }
}

// ── Aba Diário ────────────────────────────────────────────────────────────────
class _TabDiario extends StatefulWidget {
  final double bp;
  const _TabDiario({required this.bp});
  @override
  State<_TabDiario> createState() => _TabDiarioState();
}

class _TabDiarioState extends State<_TabDiario> {
  final _ctrl = TextEditingController();
  final List<Map<String, String>> _entradas = [
    {'data': '15 de Abril', 'texto': 'Sou grato pela minha família e amigos que sempre me apoiam...'},
    {'data': '14 de Abril', 'texto': 'Hoje sou grato por ter conseguido completar aquele projeto difícil...'},
    {'data': '13 de Abril', 'texto': 'Sou grato pelo tempo ensolarado que me permitiu fazer uma caminhada...'},
  ];

  String _dataHoje() {
    final now = DateTime.now();
    const meses = ['Janeiro','Fevereiro','Março','Abril','Maio','Junho','Julho','Agosto','Setembro','Outubro','Novembro','Dezembro'];
    return 'Hoje, ${now.day} de ${meses[now.month - 1]} de ${now.year}';
  }

  void _adicionar() {
    final t = _ctrl.text.trim();
    if (t.isEmpty) return;
    final now = DateTime.now();
    const meses = ['Janeiro','Fevereiro','Março','Abril','Maio','Junho','Julho','Agosto','Setembro','Outubro','Novembro','Dezembro'];
    setState(() {
      _entradas.insert(0, {'data': '${now.day} de ${meses[now.month - 1]}', 'texto': t});
      _ctrl.clear();
    });
  }

  @override
  void dispose() { _ctrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.fromLTRB(16, 16, 16, 100 + widget.bp),
      children: [
        const Text('Diário de Gratidão',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
        const SizedBox(height: 4),
        const Text('Registre pensamentos positivos e cultive a gratidão\ndiariamente.',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 12, color: Colors.black54, height: 1.4)),
        const SizedBox(height: 16),

        // Data
        Text(_dataHoje(),
          style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: Color(0xFF4ECDC4))),
        const SizedBox(height: 10),

        // Campo de texto
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: const Color(0xFFF7F9FC),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.black12),
          ),
          child: TextField(
            controller: _ctrl,
            maxLines: 4,
            style: const TextStyle(fontSize: 14, color: Colors.black87),
            decoration: const InputDecoration(
              hintText: 'Escreva algo pelo que você é grato...',
              hintStyle: TextStyle(color: Colors.black38, fontSize: 14),
              border: InputBorder.none,
              isDense: true,
              contentPadding: EdgeInsets.zero,
            ),
          ),
        ),
        const SizedBox(height: 12),

        // Botão Adicionar
        SizedBox(
          height: 44,
          child: ElevatedButton(
            onPressed: _adicionar,
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF4E79D1), foregroundColor: Colors.white,
              elevation: 0,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            ),
            child: const Text('Adicionar Entrada',
              style: TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
          ),
        ),
        const SizedBox(height: 20),

        // Histórico
        const Text('Histórico', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800)),
        const SizedBox(height: 10),
        ..._entradas.map((e) => Container(
          margin: const EdgeInsets.only(bottom: 10),
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.06), blurRadius: 8, offset: const Offset(0, 3))],
          ),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(e['data']!, style: const TextStyle(fontSize: 11, color: Colors.black45, fontWeight: FontWeight.w600)),
            const SizedBox(height: 4),
            Text(e['texto']!, style: const TextStyle(fontSize: 13, color: Colors.black87, height: 1.4)),
          ]),
        )),
      ],
    );
  }
}

// ── Model imutável ────────────────────────────────────────────────────────────
class _Ex {
  final IconData icon;
  final String titulo, duracao, nivel, descricao, reps;
  final bool bloqueado;
  const _Ex({
    required this.icon, required this.titulo, required this.duracao,
    required this.nivel, required this.descricao, required this.reps,
    this.bloqueado = false,
  });
}