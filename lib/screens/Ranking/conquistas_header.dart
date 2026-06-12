// lib/screens/Ranking/conquistas_header.dart

import 'package:flutter/material.dart';
import 'conquistas_widgets.dart';

class ConquistasHeader extends StatelessWidget {
  const ConquistasHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final statusH = MediaQuery.paddingOf(context).top;
    return Container(
      width: double.infinity,
      color: cTeal,
      padding: EdgeInsets.only(top: statusH + 16, left: 17, bottom: 16),
      child: const Text('Conquistas',
          style: TextStyle(
            color: Colors.white,
            fontSize: 32,
            fontWeight: FontWeight.w900,
            shadows: [
              Shadow(color: Color(0x4D000000), offset: Offset(0, 3), blurRadius: 5),
              Shadow(color: Color(0x26000000), offset: Offset(0, 6), blurRadius: 8),
            ],
          )),
    );
  }
}