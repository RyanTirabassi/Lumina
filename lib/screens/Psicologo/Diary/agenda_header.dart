// lib/screens/Psicologo/Diary/agenda_header.dart — V1
// Header escuro com título, mês e seletor de dias da semana

import 'package:flutter/material.dart';
import 'agenda_model.dart';

class AgendaHeader extends StatelessWidget {
  final int    diaSelecionado;
  final void Function(int) onDiaTap;
  final VoidCallback onVoltar;

  static const _diasNomes   = ['Seg', 'Ter', 'Qua', 'Qui', 'Sex'];
  static const _diasNumeros = ['12',  '13',  '14',  '15',  '16'];
  static const _mesAno      = 'Maio 2026';

  const AgendaHeader({
    super.key,
    required this.diaSelecionado,
    required this.onDiaTap,
    required this.onVoltar,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFF1A2540),
      child: SafeArea(
        bottom: false,
        child: Column(
          children: [
            // ── Topo: voltar + título + filtro ──────────────────────────────
            Padding(
              padding: const EdgeInsets.fromLTRB(18, 12, 18, 16),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: onVoltar,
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
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Agenda',
                            style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w800)),
                        Text(_mesAno,
                            style: TextStyle(color: Color(0xFF7EB8FF), fontSize: 12, fontWeight: FontWeight.w500)),
                      ],
                    ),
                  ),
                  Container(
                    width: 34, height: 34,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.1),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.tune_rounded, color: Colors.white, size: 18),
                  ),
                ],
              ),
            ),

            // ── Seletor de dias ──────────────────────────────────────────────
            Padding(
              padding: const EdgeInsets.fromLTRB(14, 0, 14, 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: List.generate(5, (i) {
                  final selecionado = i == diaSelecionado;
                  final temConsulta = (consultasPorDia[i] ?? []).isNotEmpty;
                  return GestureDetector(
                    onTap: () => onDiaTap(i),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      width: 54, height: 68,
                      decoration: BoxDecoration(
                        color: selecionado
                            ? const Color(0xFF517DCE)
                            : Colors.white.withOpacity(0.08),
                        borderRadius: BorderRadius.circular(14),
                        border: selecionado
                            ? null
                            : Border.all(color: Colors.white.withOpacity(0.1)),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(_diasNomes[i],
                              style: TextStyle(
                                color: selecionado ? Colors.white : Colors.white.withOpacity(0.5),
                                fontSize: 11, fontWeight: FontWeight.w600,
                              )),
                          const SizedBox(height: 4),
                          Text(_diasNumeros[i],
                              style: TextStyle(
                                color: selecionado ? Colors.white : Colors.white.withOpacity(0.9),
                                fontSize: 20, fontWeight: FontWeight.w800,
                              )),
                          const SizedBox(height: 4),
                          if (temConsulta)
                            Container(
                              width: 5, height: 5,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: selecionado ? Colors.white : const Color(0xFF4ECDC4),
                              ),
                            ),
                        ],
                      ),
                    ),
                  );
                }),
              ),
            ),
          ],
        ),
      ),
    );
  }
}