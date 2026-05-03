// lib/screens/Ranking/conquistas_widgets.dart

import 'package:flutter/material.dart';

// ─── Cores ────────────────────────────────────────────────────────────────────
const cTeal      = Color(0xFF4ECDC4);
const cTealLight = Color(0xFFE0FFFC);
const cBlue      = Color(0xFF507CCE);
const cGrey      = Color(0xFFA3A3A3);

// ─── Card de conquista reutilizável ───────────────────────────────────────────
class CardConquista extends StatelessWidget {
  final String img, label, descricao;
  final bool desbloqueado;
  const CardConquista({super.key, required this.img, required this.label, this.descricao = '', this.desbloqueado = true});

  @override
  Widget build(BuildContext context) => Opacity(
    opacity: desbloqueado ? 1.0 : 0.45,
    child: Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: const Color(0x33000000)),
        boxShadow: const [BoxShadow(color: Color(0x40000000), blurRadius: 4, offset: Offset(0, 4))],
      ),
      padding: const EdgeInsets.symmetric(horizontal: 9),
      child: Row(
        children: [
          Image.asset(img, width: 46, height: 46, fit: BoxFit.contain),
          const SizedBox(width: 6),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(label,
                    style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold),
                    maxLines: 1, overflow: TextOverflow.ellipsis),
                if (descricao.isNotEmpty) ...[
                  const SizedBox(height: 3),
                  Text(descricao,
                      style: const TextStyle(fontSize: 11, color: cGrey, height: 1.3),
                      maxLines: 2, overflow: TextOverflow.ellipsis),
                ],
              ],
            ),
          ),
        ],
      ),
    ),
  );
}