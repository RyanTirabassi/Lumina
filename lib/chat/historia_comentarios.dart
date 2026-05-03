// lib/chat/historia_comentarios.dart — V1
// Modal de comentários com slide-up + fade

import 'package:flutter/material.dart';

void showComentarios(BuildContext context, String tag) {
  showGeneralDialog(
    context: context,
    barrierDismissible: true,
    barrierLabel: 'Fechar',
    barrierColor: Colors.black.withValues(alpha: 0.45),
    transitionDuration: const Duration(milliseconds: 420),
    pageBuilder: (_, __, ___) => _ModalComentarios(tag: tag),
    transitionBuilder: (_, anim, __, child) {
      final curved = CurvedAnimation(parent: anim, curve: Curves.easeOutCubic);
      return SlideTransition(
        position: Tween<Offset>(begin: const Offset(0, 1), end: Offset.zero).animate(curved),
        child: FadeTransition(opacity: curved, child: child),
      );
    },
  );
}

class _ModalComentarios extends StatelessWidget {
  final String tag;
  const _ModalComentarios({required this.tag});

  static const _comentarios = [
    {'nome': 'Anônimo', 'tempo': '1h', 'texto': 'Muito obrigado por compartilhar isso. Me identifiquei muito!'},
    {'nome': 'Anônimo', 'tempo': '2h', 'texto': 'Você não está sozinho. Continue forte! 💙'},
    {'nome': 'Anônimo', 'tempo': '3h', 'texto': 'Isso me ajudou bastante a entender minha situação também.'},
    {'nome': 'Anônimo', 'tempo': '5h', 'texto': 'Muito coragem em compartilhar. Obrigado!'},
  ];

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.bottomCenter,
      child: GestureDetector(
        onTap: () {},
        child: Material(
          color: Colors.transparent,
          child: Container(
          height: MediaQuery.sizeOf(context).height * 0.72,
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
          ),
          child: Column(
            children: [
              // Handle
              Container(
                margin: const EdgeInsets.only(top: 12, bottom: 8),
                width: 40, height: 4,
                decoration: BoxDecoration(
                  color: const Color(0xFFDDDDDD),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),

              // Título
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                child: Row(
                  children: [
                    const Text('Comentários',
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: Colors.black)),
                    const Spacer(),
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: const Icon(Icons.close, color: Color(0xFF888888), size: 22),
                    ),
                  ],
                ),
              ),

              const Divider(height: 1),

              // Lista de comentários
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  itemCount: _comentarios.length,
                  itemBuilder: (_, i) {
                    final c = _comentarios[i];
                    return TweenAnimationBuilder<double>(
                      tween: Tween(begin: 0, end: 1),
                      duration: Duration(milliseconds: 300 + i * 80),
                      curve: Curves.easeOutCubic,
                      builder: (_, v, child) => Opacity(
                        opacity: v,
                        child: Transform.translate(offset: Offset(0, 20 * (1 - v)), child: child),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.only(bottom: 18),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CircleAvatar(
                              radius: 18,
                              backgroundColor: const Color(0xFF4E79D1),
                              child: const Text('A', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w700)),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Text(c['nome']!, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13)),
                                      const SizedBox(width: 8),
                                      Text('Há ${c['tempo']}', style: const TextStyle(color: Color(0xFF999999), fontSize: 11)),
                                    ],
                                  ),
                                  const SizedBox(height: 4),
                                  Text(c['texto']!, style: const TextStyle(fontSize: 13, color: Colors.black87, height: 1.4)),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),

              // Campo de resposta
              Container(
                padding: EdgeInsets.fromLTRB(16, 10, 16, 16 + MediaQuery.paddingOf(context).bottom),
                decoration: BoxDecoration(
                  color: Colors.white,
                  boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.06), blurRadius: 10, offset: const Offset(0, -3))],
                ),
                child: Material(
                  color: Colors.transparent,
                  child: Row(
                  children: [
                    Expanded(
                      child: Container(
                        height: 42,
                        decoration: BoxDecoration(
                          color: const Color(0xFFF2F2F2),
                          borderRadius: BorderRadius.circular(21),
                        ),
                        child: const TextField(
                          decoration: InputDecoration(
                            hintText: 'Adicionar comentário...',
                            hintStyle: TextStyle(color: Color(0xFF999999), fontSize: 13),
                            border: InputBorder.none,
                            contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Container(
                      width: 42, height: 42,
                      decoration: const BoxDecoration(
                        color: Color(0xFF4ECDC4),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.send_rounded, color: Colors.white, size: 18),
                    ),
                  ],
                ),
                ),
              ),
            ],
          ),
        ),
        ),
      ),
    );
  }
}