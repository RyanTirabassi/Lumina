// lib/screens/Psicologo/Diary/agenda_modal.dart — V1
// Bottom sheet animado para adicionar horário disponível
// Campos: dia, horário início, duração, canal

import 'package:flutter/material.dart';

void mostrarModalAdicionarHorario(BuildContext context) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (_) => const _ModalAdicionarHorario(),
  );
}

class _ModalAdicionarHorario extends StatefulWidget {
  const _ModalAdicionarHorario();

  @override
  _ModalAdicionarHorarioState createState() => _ModalAdicionarHorarioState();
}

class _ModalAdicionarHorarioState extends State<_ModalAdicionarHorario>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double>   _fadeAnim;

  // Campos
  int    _diaSelecionado  = 0;
  int    _horaSelecionada = 9;
  int    _minSelecionado  = 0;
  int    _duracaoIdx      = 1; // 30/45/60/90 min
  int    _canalIdx        = 0; // Videochamada / Presencial
  bool   _salvo           = false;

  static const _dias     = ['Seg', 'Ter', 'Qua', 'Qui', 'Sex'];
  static const _duracoes = ['30 min', '45 min', '60 min', '90 min'];
  static const _canais   = ['Videochamada', 'Presencial'];

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 400));
    _fadeAnim = CurvedAnimation(parent: _ctrl, curve: Curves.easeOut);
    _ctrl.forward();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  String get _horarioFormatado =>
      '${_horaSelecionada.toString().padLeft(2, '0')}:${_minSelecionado.toString().padLeft(2, '0')}';

  void _salvar() async {
    setState(() => _salvo = true);
    await Future.delayed(const Duration(milliseconds: 1400));
    if (mounted) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _fadeAnim,
      child: Container(
        decoration: const BoxDecoration(
          color: Color(0xFF1A2540),
          borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
        ),
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom + 24,
        ),
        child: _salvo ? _buildSucesso() : _buildFormulario(),
      ),
    );
  }

  // ── Formulário ────────────────────────────────────────────────────────────────
  Widget _buildFormulario() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Handle
        const SizedBox(height: 12),
        Center(
          child: Container(
            width: 40, height: 4,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(2),
            ),
          ),
        ),
        const SizedBox(height: 20),

        // Título
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Row(
            children: [
              Container(
                width: 38, height: 38,
                decoration: BoxDecoration(
                  color: const Color(0xFF517DCE).withOpacity(0.2),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(Icons.add_rounded, color: Color(0xFF7EB8FF), size: 22),
              ),
              const SizedBox(width: 12),
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Novo Horário',
                      style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w800)),
                  Text('Configure sua disponibilidade',
                      style: TextStyle(color: Color(0xFF7EB8FF), fontSize: 12)),
                ],
              ),
            ],
          ),
        ),

        const SizedBox(height: 24),

        // ── Seção: Dia ────────────────────────────────────────────────────────
        _buildSecaoLabel('Dia da semana'),
        const SizedBox(height: 10),
        SizedBox(
          height: 44,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 24),
            itemCount: _dias.length,
            separatorBuilder: (_, __) => const SizedBox(width: 8),
            itemBuilder: (_, i) {
              final sel = i == _diaSelecionado;
              return GestureDetector(
                onTap: () => setState(() => _diaSelecionado = i),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 180),
                  padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
                  decoration: BoxDecoration(
                    color: sel ? const Color(0xFF517DCE) : Colors.white.withOpacity(0.08),
                    borderRadius: BorderRadius.circular(12),
                    border: sel ? null : Border.all(color: Colors.white.withOpacity(0.12)),
                  ),
                  child: Text(_dias[i],
                      style: TextStyle(
                        color: sel ? Colors.white : Colors.white.withOpacity(0.6),
                        fontSize: 13, fontWeight: FontWeight.w700,
                      )),
                ),
              );
            },
          ),
        ),

        const SizedBox(height: 22),

        // ── Seção: Horário ────────────────────────────────────────────────────
        _buildSecaoLabel('Horário de início'),
        const SizedBox(height: 10),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.06),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.white.withOpacity(0.1)),
            ),
            child: Row(
              children: [
                // Hora
                Expanded(
                  child: Column(
                    children: [
                      const Padding(
                        padding: EdgeInsets.only(top: 10),
                        child: Text('Hora', style: TextStyle(color: Color(0xFF7EB8FF), fontSize: 10, fontWeight: FontWeight.w600)),
                      ),
                      SizedBox(
                        height: 100,
                        child: ListWheelScrollView.useDelegate(
                          itemExtent: 36,
                          perspective: 0.003,
                          physics: const FixedExtentScrollPhysics(),
                          onSelectedItemChanged: (i) => setState(() => _horaSelecionada = i + 7),
                          childDelegate: ListWheelChildBuilderDelegate(
                            childCount: 13, // 07h às 19h
                            builder: (_, i) {
                              final hora = i + 7;
                              final sel  = hora == _horaSelecionada;
                              return Center(
                                child: Text(
                                  hora.toString().padLeft(2, '0'),
                                  style: TextStyle(
                                    color: sel ? Colors.white : Colors.white.withOpacity(0.35),
                                    fontSize: sel ? 22 : 16,
                                    fontWeight: sel ? FontWeight.w800 : FontWeight.w400,
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Text(':', style: TextStyle(color: Colors.white.withOpacity(0.5), fontSize: 24, fontWeight: FontWeight.w300)),
                // Minuto
                Expanded(
                  child: Column(
                    children: [
                      const Padding(
                        padding: EdgeInsets.only(top: 10),
                        child: Text('Min', style: TextStyle(color: Color(0xFF7EB8FF), fontSize: 10, fontWeight: FontWeight.w600)),
                      ),
                      SizedBox(
                        height: 100,
                        child: ListWheelScrollView(
                          itemExtent: 36,
                          perspective: 0.003,
                          physics: const FixedExtentScrollPhysics(),
                          onSelectedItemChanged: (i) => setState(() => _minSelecionado = [0, 15, 30, 45][i]),
                          children: [0, 15, 30, 45].map((m) {
                            final sel = m == _minSelecionado;
                            return Center(
                              child: Text(
                                m.toString().padLeft(2, '0'),
                                style: TextStyle(
                                  color: sel ? Colors.white : Colors.white.withOpacity(0.35),
                                  fontSize: sel ? 22 : 16,
                                  fontWeight: sel ? FontWeight.w800 : FontWeight.w400,
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),

        const SizedBox(height: 22),

        // ── Seção: Duração ────────────────────────────────────────────────────
        _buildSecaoLabel('Duração da consulta'),
        const SizedBox(height: 10),
        SizedBox(
          height: 44,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 24),
            itemCount: _duracoes.length,
            separatorBuilder: (_, __) => const SizedBox(width: 8),
            itemBuilder: (_, i) {
              final sel = i == _duracaoIdx;
              return GestureDetector(
                onTap: () => setState(() => _duracaoIdx = i),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 180),
                  padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
                  decoration: BoxDecoration(
                    color: sel ? const Color(0xFF4ECDC4) : Colors.white.withOpacity(0.08),
                    borderRadius: BorderRadius.circular(12),
                    border: sel ? null : Border.all(color: Colors.white.withOpacity(0.12)),
                  ),
                  child: Text(_duracoes[i],
                      style: TextStyle(
                        color: sel ? Colors.white : Colors.white.withOpacity(0.6),
                        fontSize: 13, fontWeight: FontWeight.w700,
                      )),
                ),
              );
            },
          ),
        ),

        const SizedBox(height: 22),

        // ── Seção: Canal ──────────────────────────────────────────────────────
        _buildSecaoLabel('Canal de atendimento'),
        const SizedBox(height: 10),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Row(
            children: List.generate(_canais.length, (i) {
              final sel = i == _canalIdx;
              return Expanded(
                child: GestureDetector(
                  onTap: () => setState(() => _canalIdx = i),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 180),
                    margin: EdgeInsets.only(right: i == 0 ? 8 : 0),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    decoration: BoxDecoration(
                      color: sel ? const Color(0xFF517DCE) : Colors.white.withOpacity(0.06),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: sel ? Colors.transparent : Colors.white.withOpacity(0.1),
                      ),
                    ),
                    child: Column(
                      children: [
                        Icon(
                          i == 0 ? Icons.videocam_rounded : Icons.location_on_rounded,
                          color: sel ? Colors.white : Colors.white.withOpacity(0.4),
                          size: 22,
                        ),
                        const SizedBox(height: 4),
                        Text(_canais[i],
                            style: TextStyle(
                              color: sel ? Colors.white : Colors.white.withOpacity(0.4),
                              fontSize: 12, fontWeight: FontWeight.w600,
                            )),
                      ],
                    ),
                  ),
                ),
              );
            }),
          ),
        ),

        const SizedBox(height: 28),

        // ── Botão Salvar ──────────────────────────────────────────────────────
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: GestureDetector(
            onTap: _salvar,
            child: Container(
              height: 56,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF517DCE), Color(0xFF4ECDC4)],
                ),
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF517DCE).withOpacity(0.4),
                    blurRadius: 16, offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.check_rounded, color: Colors.white, size: 20),
                  const SizedBox(width: 8),
                  Text(
                    'Salvar — $_horarioFormatado · ${_duracoes[_duracaoIdx]}',
                    style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w700),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSecaoLabel(String texto) => Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Text(
          texto,
          style: TextStyle(color: Colors.white.withOpacity(0.5), fontSize: 11, fontWeight: FontWeight.w600, letterSpacing: 0.8),
        ),
      );

  // ── Tela de sucesso ────────────────────────────────────────────────────────
  Widget _buildSucesso() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 48, horizontal: 24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TweenAnimationBuilder<double>(
            tween: Tween(begin: 0, end: 1),
            duration: const Duration(milliseconds: 600),
            curve: Curves.elasticOut,
            builder: (_, v, child) => Transform.scale(scale: v, child: child),
            child: Container(
              width: 72, height: 72,
              decoration: const BoxDecoration(
                color: Color(0xFF4ECDC4),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.check_rounded, color: Colors.white, size: 38),
            ),
          ),
          const SizedBox(height: 20),
          const Text('Horário adicionado!',
              style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w800)),
          const SizedBox(height: 8),
          Text(
            '${_dias[_diaSelecionado]} · $_horarioFormatado · ${_duracoes[_duracaoIdx]} · ${_canais[_canalIdx]}',
            style: const TextStyle(color: Color(0xFF7EB8FF), fontSize: 13),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}