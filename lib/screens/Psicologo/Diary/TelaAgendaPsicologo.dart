// lib/screens/Psicologo/Diary/TelaAgendaPsicologo.dart — V2
// Arquivo principal — orquestra os componentes da agenda

import 'package:flutter/material.dart';
import 'agenda_model.dart';
import 'agenda_header.dart';
import 'agenda_cards.dart';
import 'agenda_modal.dart';

class TelaAgendaPsicologo extends StatefulWidget {
  const TelaAgendaPsicologo({super.key});

  @override
  TelaAgendaPsicologoState createState() => TelaAgendaPsicologoState();
}

class TelaAgendaPsicologoState extends State<TelaAgendaPsicologo> {
  int _diaSelecionado = 0;

  List<Consulta> get _consultasHoje =>
      consultasPorDia[_diaSelecionado] ?? [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F4FA),
      body: Column(
        children: [
          AgendaHeader(
            diaSelecionado: _diaSelecionado,
            onDiaTap: (i) => setState(() => _diaSelecionado = i),
            onVoltar: () => Navigator.pop(context),
          ),
          Expanded(
            child: _consultasHoje.isEmpty
                ? AgendaVazia(onAdicionar: () => mostrarModalAdicionarHorario(context))
                : ListView(
                    padding: const EdgeInsets.fromLTRB(18, 16, 18, 100),
                    children: [
                      AgendaResumo(consultas: _consultasHoje),
                      const SizedBox(height: 14),
                      ..._consultasHoje.map(
                        (c) => AgendaItemConsulta(consulta: c),
                      ),
                      const SizedBox(height: 14),
                      AgendaBotaoAdicionar(onTap: () => mostrarModalAdicionarHorario(context)),
                    ],
                  ),
          ),
        ],
      ),
    );
  }
}