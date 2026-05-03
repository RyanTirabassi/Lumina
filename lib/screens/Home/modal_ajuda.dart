// lib/screens/Home/modal_ajuda.dart

import 'package:flutter/material.dart';
import 'home_widgets.dart';

void showModalAjuda(BuildContext context) {
  showGeneralDialog(
    context: context,
    barrierDismissible: true,
    barrierLabel: 'Fechar',
    barrierColor: Colors.black.withValues(alpha: 0.5),
    transitionDuration: const Duration(milliseconds: 350),
    pageBuilder: (_, __, ___) => const _ModalAjuda(),
    transitionBuilder: (_, anim, __, child) {
      final curved = CurvedAnimation(parent: anim, curve: Curves.easeOutCubic);
      return SlideTransition(
        position: Tween<Offset>(begin: const Offset(0, 1), end: Offset.zero).animate(curved),
        child: child,
      );
    },
  );
}

class _ModalAjuda extends StatelessWidget {
  const _ModalAjuda();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: GestureDetector(
        onTap: () {}, // impede fechar ao tocar no card
        child: Dialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
          insetPadding: const EdgeInsets.symmetric(horizontal: 28),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(24, 28, 24, 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Estamos aqui para ajudar',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800, height: 1.2)),
                const SizedBox(height: 8),
                const Text('Respire fundo. Você não está sozinho.',
                    style: TextStyle(fontSize: 14, color: Color(0xFF666666), height: 1.4)),
                const SizedBox(height: 24),
                _BotaoAjuda(icon: Icons.phone_outlined,      label: 'Ligar para o contato de emergência', onTap: () {}),
                const SizedBox(height: 12),
                _BotaoAjuda(icon: Icons.back_hand_outlined,  label: 'CVV - 188',                         onTap: () {}),
                const SizedBox(height: 12),
                _BotaoAjuda(icon: Icons.chat_bubble_outline, label: 'Falar com a comunidade',            onTap: () {}),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton(
                    onPressed: () => Navigator.pop(context),
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: Color(0xFFCCCCCC)),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    child: const Text('Fechar',
                        style: TextStyle(fontSize: 15, color: Color(0xFF444444), fontWeight: FontWeight.w500)),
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

class _BotaoAjuda extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  const _BotaoAjuda({required this.icon, required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) => SizedBox(
    width: double.infinity,
    child: ElevatedButton.icon(
      onPressed: onTap,
      icon: Icon(icon, size: 20),
      label: Text(label, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
      style: ElevatedButton.styleFrom(
        backgroundColor: blue,
        foregroundColor: Colors.white,
        elevation: 0,
        padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 16),
        alignment: Alignment.centerLeft,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
      ),
    ),
  );
}