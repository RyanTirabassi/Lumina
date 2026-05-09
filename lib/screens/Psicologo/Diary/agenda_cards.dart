// lib/screens/Psicologo/Diary/agenda_cards.dart — V1
// Widgets de conteúdo da agenda: resumo, card de consulta, vazio e botão adicionar

import 'package:flutter/material.dart';
import 'agenda_model.dart';

// ─── Card de resumo do dia ────────────────────────────────────────────────────
class AgendaResumo extends StatelessWidget {
  final List<Consulta> consultas;

  const AgendaResumo({super.key, required this.consultas});

  @override
  Widget build(BuildContext context) {
    final total       = consultas.length;
    final confirmados = consultas.where((c) => c.status == StatusConsulta.confirmado).length;
    final pendentes   = consultas.where((c) => c.status == StatusConsulta.pendente).length;

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.07), blurRadius: 10, offset: const Offset(0, 4))],
      ),
      child: Row(
        children: [
          _ResumoItem(valor: '$total',        label: 'Consultas',   cor: const Color(0xFF517DCE)),
          _divisor(),
          _ResumoItem(valor: '$confirmados',  label: 'Confirmadas', cor: const Color(0xFF2ECC71)),
          _divisor(),
          _ResumoItem(valor: '$pendentes',    label: 'Pendentes',   cor: const Color(0xFFF39C12)),
        ],
      ),
    );
  }

  Widget _divisor() => Container(
        width: 1, height: 36,
        color: const Color(0xFFE2E8F0),
        margin: const EdgeInsets.symmetric(horizontal: 8),
      );
}

class _ResumoItem extends StatelessWidget {
  final String valor, label;
  final Color  cor;
  const _ResumoItem({required this.valor, required this.label, required this.cor});

  @override
  Widget build(BuildContext context) => Expanded(
        child: Column(
          children: [
            Text(valor, style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: cor)),
            Text(label, style: const TextStyle(fontSize: 11, color: Color(0xFF6B7280))),
          ],
        ),
      );
}

// ─── Card de consulta individual ─────────────────────────────────────────────
class AgendaItemConsulta extends StatelessWidget {
  final Consulta consulta;

  const AgendaItemConsulta({super.key, required this.consulta});

  @override
  Widget build(BuildContext context) {
    final c = consulta;

    final corStatus = switch (c.status) {
      StatusConsulta.confirmado => const Color(0xFF517DCE),
      StatusConsulta.pendente   => const Color(0xFFF39C12),
      StatusConsulta.cancelado  => const Color(0xFFE74C3C),
    };

    final labelStatus = switch (c.status) {
      StatusConsulta.confirmado => 'Confirmado',
      StatusConsulta.pendente   => 'Pendente',
      StatusConsulta.cancelado  => 'Cancelado',
    };

    final bgStatus = switch (c.status) {
      StatusConsulta.confirmado => const Color(0xFFEBF4FF),
      StatusConsulta.pendente   => const Color(0xFFFFF8E1),
      StatusConsulta.cancelado  => const Color(0xFFFDECEC),
    };

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border(left: BorderSide(color: corStatus, width: 4)),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.07), blurRadius: 10, offset: const Offset(0, 4))],
      ),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Paciente + status
            Row(
              children: [
                Container(
                  width: 40, height: 40,
                  decoration: BoxDecoration(
                    color: corStatus.withOpacity(0.12),
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Text(
                      c.paciente.substring(0, 1),
                      style: TextStyle(color: corStatus, fontSize: 16, fontWeight: FontWeight.w800),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(c.paciente,
                          style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: Color(0xFF1A2540))),
                      Text('${c.canal} · ${c.duracao} min',
                          style: const TextStyle(fontSize: 11, color: Color(0xFF6B7280))),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(color: bgStatus, borderRadius: BorderRadius.circular(20)),
                  child: Text(labelStatus,
                      style: TextStyle(color: corStatus, fontSize: 10, fontWeight: FontWeight.w700)),
                ),
              ],
            ),

            const SizedBox(height: 12),
            const Divider(height: 1, color: Color(0xFFF0F4FA)),
            const SizedBox(height: 10),

            // Horário + botões
            Row(
              children: [
                const Icon(Icons.access_time_rounded, size: 14, color: Color(0xFF6B7280)),
                const SizedBox(width: 5),
                Text(c.horario,
                    style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w800, color: Color(0xFF1A2540))),
                const Spacer(),
                if (c.status != StatusConsulta.cancelado) ...[
                  _BotaoAcao(label: 'Lembrete', cor: const Color(0xFF6B7280), bg: const Color(0xFFF0F4FA), onTap: () {}),
                  const SizedBox(width: 8),
                  _BotaoAcao(
                    label: c.status == StatusConsulta.confirmado ? 'Iniciar' : 'Confirmar',
                    cor: Colors.white,
                    bg: const Color(0xFF517DCE),
                    onTap: () {},
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _BotaoAcao extends StatelessWidget {
  final String label;
  final Color  cor, bg;
  final VoidCallback onTap;
  const _BotaoAcao({required this.label, required this.cor, required this.bg, required this.onTap});

  @override
  Widget build(BuildContext context) => GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(8)),
          child: Text(label, style: TextStyle(color: cor, fontSize: 12, fontWeight: FontWeight.w700)),
        ),
      );
}

// ─── Estado vazio (dia livre) ─────────────────────────────────────────────────
class AgendaVazia extends StatelessWidget {
  final VoidCallback onAdicionar;
  const AgendaVazia({super.key, required this.onAdicionar});

  @override
  Widget build(BuildContext context) => Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 80, height: 80,
              decoration: BoxDecoration(
                color: const Color(0xFF517DCE).withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.calendar_today_rounded, size: 36, color: Color(0xFF517DCE)),
            ),
            const SizedBox(height: 16),
            const Text('Nenhuma consulta',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: Color(0xFF1A2540))),
            const SizedBox(height: 6),
            const Text('Dia livre ou sem agendamentos.',
                style: TextStyle(fontSize: 13, color: Color(0xFF6B7280))),
            const SizedBox(height: 24),
            AgendaBotaoAdicionar(onTap: onAdicionar),
          ],
        ),
      );
}

// ─── Botão adicionar horário ──────────────────────────────────────────────────
class AgendaBotaoAdicionar extends StatelessWidget {
  final VoidCallback onTap;
  const AgendaBotaoAdicionar({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) => GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: const Color(0xFFD1D8E8), width: 1.5),
          ),
          child: const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.add_circle_outline_rounded, color: Color(0xFF517DCE), size: 20),
              SizedBox(width: 8),
              Text('Adicionar horário disponível',
                  style: TextStyle(color: Color(0xFF517DCE), fontSize: 14, fontWeight: FontWeight.w600)),
            ],
          ),
        ),
      );
}