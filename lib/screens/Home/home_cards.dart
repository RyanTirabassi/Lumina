// lib/screens/Home/home_cards.dart

import 'package:flutter/material.dart';
import 'home_widgets.dart';

// ─── Card: Atividade Recomendada ──────────────────────────────────────────────
class CardAtividade extends StatelessWidget {
  const CardAtividade({super.key});
  static const _imgIcon = 'https://storage.googleapis.com/tagjs-prod.appspot.com/v1/FaLwaFUZ2Z/h9396ok1_expires_30_days.png';

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.sizeOf(context).width;
    return CardShell(
      height: rClamp(w, 0.335, 128, 158), borderColor: cardBorder, borderWidth: 1.0,
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const SectionTag('Atividade Recomendada'),
        const Spacer(),
        Row(children: [
          Image.network(_imgIcon, width: rClamp(w, 0.16, 60, 76), fit: BoxFit.contain),
          const SizedBox(width: 12),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
              Text('Exercício de Foco', maxLines: 1, overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontWeight: FontWeight.w700, fontSize: rClamp(w, 0.039, 15, 18), height: 1.1)),
              const SizedBox(height: 5),
              Text('10 minutos para treinar seu foco', maxLines: 2, overflow: TextOverflow.ellipsis,
                  style: TextStyle(color: const Color(0xFF696969), fontSize: rClamp(w, 0.03, 11, 13), height: 1.12)),
            ]),
          ),
          const SizedBox(width: 9),
          SizedBox(
            width: rClamp(w, 0.23, 88, 110), height: rClamp(w, 0.108, 42, 50),
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: blue, foregroundColor: Colors.white,
                elevation: 4, shadowColor: Colors.black.withValues(alpha: 0.24),
                padding: EdgeInsets.zero,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(9)),
              ),
              child: Text('Iniciar', style: TextStyle(fontWeight: FontWeight.w800, fontSize: rClamp(w, 0.039, 15, 17))),
            ),
          ),
        ]),
      ]),
    );
  }
}

// ─── Card: Progresso ─────────────────────────────────────────────────────────
class CardProgresso extends StatelessWidget {
  const CardProgresso({super.key});

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.sizeOf(context).width;
    return CardShell(
      height: rClamp(w, 0.46, 174, 218), borderColor: cardBorder, borderWidth: 1.0,
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const SectionTag('Seu Progresso'),
        const SizedBox(height: 17),
        const Expanded(child: Row(children: [
          StatusItem('https://storage.googleapis.com/tagjs-prod.appspot.com/v1/FaLwaFUZ2Z/jhhyt3h8_expires_30_days.png', 'Sequência', '5 Dias'),
          StatusItem('https://storage.googleapis.com/tagjs-prod.appspot.com/v1/FaLwaFUZ2Z/qzvvlj0q_expires_30_days.png', 'Conquista', '3 de 10'),
          StatusItem('https://storage.googleapis.com/tagjs-prod.appspot.com/v1/FaLwaFUZ2Z/5jry0av0_expires_30_days.png', 'Pontos',    '250'),
        ])),
      ]),
    );
  }
}

// ─── Card: Relatos ────────────────────────────────────────────────────────────
class CardRelatos extends StatelessWidget {
  const CardRelatos({super.key});

  @override
  Widget build(BuildContext context) {
    return CardShell(
      borderColor: cardBorder, borderWidth: 1.0,
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const SectionTag('Relatos em destaque'),
        const SizedBox(height: 18),
        ItemRelato(
          tag: 'Ansiedade',
          texto: 'Descobri que praticar meditação por apenas 5 minutos todos os dias tem me ajudado muito com minha ansiedade. Comecei há pouco e já sinto diferença...',
        ),
        const SizedBox(height: 10),
        ItemRelato(
          tag: 'Depressão',
          compact: true,
          texto: 'Hoje consegui sair da cama sem precisar me forçar muito. Pequenas vitórias também importam...',
        ),
      ]),
    );
  }
}

// ─── Item de relato ───────────────────────────────────────────────────────────
class ItemRelato extends StatelessWidget {
  final String tag, texto;
  final bool compact;
  const ItemRelato({super.key, required this.tag, required this.texto, this.compact = false});

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.fromLTRB(13, 12, 13, 11),
    decoration: BoxDecoration(
      color: Colors.white.withValues(alpha: 0.74),
      borderRadius: BorderRadius.circular(24),
      border: Border.all(color: cardBorder, width: 1.0),
      boxShadow: [BoxShadow(color: const Color(0xFF8C93B8).withValues(alpha: 0.09), blurRadius: 14, offset: const Offset(0, 5))],
    ),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
      Row(children: [
        CircleAvatar(
          radius: compact ? 16 : 22, backgroundColor: blue,
          child: Text('A', style: TextStyle(color: Colors.white, fontSize: compact ? 16.0 : 25.0, fontWeight: FontWeight.w700)),
        ),
        const SizedBox(width: 12),
        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Anônimo', style: TextStyle(fontWeight: FontWeight.w800, fontSize: compact ? 12.0 : 16.0, height: 1.05)),
          const SizedBox(height: 6),
          Text('Há 2 horas', style: TextStyle(color: const Color(0xFF777777), fontSize: compact ? 10.0 : 12.0, height: 1)),
        ]),
        const Spacer(),
        MoodTag(tag),
      ]),
      if (!compact) ...[
        const SizedBox(height: 16),
        Text(texto, maxLines: 3, overflow: TextOverflow.ellipsis,
            style: const TextStyle(color: Colors.black, fontSize: 13, height: 1.45)),
        const SizedBox(height: 12),
        const Row(children: [
          Icon(Icons.favorite,    size: 20, color: Color(0xFF9A9A9A)),
          SizedBox(width: 8),
          Text('24', style: TextStyle(fontSize: 13, color: Color(0xFF9A9A9A))),
          SizedBox(width: 18),
          Icon(Icons.chat_bubble, size: 19, color: Color(0xFF9A9A9A)),
          SizedBox(width: 8),
          Text('8',  style: TextStyle(fontSize: 13, color: Color(0xFF9A9A9A))),
          Spacer(),
          Text('Ler mais', style: TextStyle(fontSize: 12, color: Color(0xFF9A9A9A), fontWeight: FontWeight.w500)),
        ]),
      ],
    ]),
  );
}