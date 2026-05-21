// lib/screens/Ranking/conquistas_cards.dart

import 'dart:io';
import 'package:flutter/material.dart';
import 'conquistas_widgets.dart';
import '../Home/perfil_paciente_screen.dart';

// ─── Card: Perfil + Nível ─────────────────────────────────────────────────────
class CardPerfil extends StatelessWidget {
  final String nome, sobrenome;
  final String? fotoPath;
  const CardPerfil({super.key, this.nome = '', this.sobrenome = '', this.fotoPath});

  static const _avatarUrl = 'https://storage.googleapis.com/tagjs-prod.appspot.com/v1/FaLwaFUZ2Z/dl4ykyfq_expires_30_days.png';

  @override
  Widget build(BuildContext context) {
    final nomeCompleto = '$nome $sobrenome'.trim();
    final exibir = nomeCompleto.isNotEmpty ? nomeCompleto : 'Usuário';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Avatar + nome fora do card
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
          child: Row(
            children: [
              GestureDetector(
                onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const PerfilPacienteScreen())),
                child: Container(
                  width: 80, height: 80,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: const Color(0xFF6E32D8),
                    border: Border.all(color: Colors.white, width: 2),
                  ),
                  child: ClipOval(
                    child: fotoPath != null && File(fotoPath!).existsSync()
                      ? Image.file(File(fotoPath!), fit: BoxFit.cover)
                      : Image.network(_avatarUrl, fit: BoxFit.cover),
                  ),
                ),
              ),
              const SizedBox(width: 14),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(exibir,
                      style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 3),
                  const Text('Membro há 1 ano',
                      style: TextStyle(color: cGrey, fontSize: 12)),
                ],
              ),
            ],
          ),
        ),

        // Card branco: só nível + barra
        Container(
          margin: const EdgeInsets.fromLTRB(15, 0, 15, 15),
          padding: const EdgeInsets.fromLTRB(20, 14, 20, 14),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(28),
            border: Border.all(color: const Color(0x33000000)),
            boxShadow: const [BoxShadow(color: Color(0x40000000), blurRadius: 4, offset: Offset(0, 4))],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Text('Nível 3', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
                  Text('Explorador Iniciante', style: TextStyle(color: cGrey, fontSize: 12)),
                ],
              ),
              const SizedBox(height: 8),
              ClipRRect(
                borderRadius: BorderRadius.circular(100),
                child: const LinearProgressIndicator(
                  value: 250 / 400,
                  minHeight: 10,
                  backgroundColor: Color(0xFFD9D9D9),
                  valueColor: AlwaysStoppedAnimation<Color>(cBlue),
                ),
              ),
              const SizedBox(height: 6),
              const Align(
                alignment: Alignment.centerRight,
                child: Text('250/400 pontos para o próximo nível',
                    style: TextStyle(color: cGrey, fontSize: 8)),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// ─── Card: Suas Conquistas ────────────────────────────────────────────────────
class CardSuasConquistas extends StatelessWidget {
  const CardSuasConquistas({super.key});

  static const _lista = [
    ['assets/icons/Today.png',  'Primeiro Passo',      'Complete seu primeiro exercício',       true,  false],
    ['assets/icons/Brain.png',  'Consistência',        'Use o app por 3 dias seguidos',         true,  false],
    ['assets/icons/Chat.png',   'Comunidade',          'Participe do fórum pela primeira vez',  true,  false],
    ['assets/icons/Brain.png',  'Mente Focada',        '',                                      false, false],
    ['assets/icons/Air.png',    'Respiração Profunda', '',                                      false, false],
    ['assets/icons/Heart.png',  'Gratidão',            '',                                      false, false],
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(15, 0, 15, 0),
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(40),
        border: Border.all(color: const Color(0x33000000)),
        boxShadow: const [BoxShadow(color: Color(0x40000000), blurRadius: 4, offset: Offset(0, 4))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: const EdgeInsets.only(left: 22, bottom: 10),
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(color: cTealLight, borderRadius: BorderRadius.circular(63)),
            child: const Text('Suas Conquistas',
                style: TextStyle(color: Color(0xFF58ACA6), fontSize: 10, fontWeight: FontWeight.bold)),
          ),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            padding: const EdgeInsets.symmetric(horizontal: 9),
            mainAxisSpacing: 9,
            crossAxisSpacing: 10,
            childAspectRatio: 2.2,
            children: _lista.map((c) => CardConquista(
              img: c[0] as String,
              label: c[1] as String,
              descricao: c[2] as String,
              desbloqueado: c[3] as bool,
            )).toList(),
          ),
          const SizedBox(height: 9),
        ],
      ),
    );
  }
}