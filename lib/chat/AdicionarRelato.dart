// lib/chat/AdicionarRelato.dart — V1

import 'package:flutter/material.dart';

class AdicionarRelato extends StatefulWidget {
  const AdicionarRelato({super.key});
  @override
  AdicionarRelatoState createState() => AdicionarRelatoState();
}

class AdicionarRelatoState extends State<AdicionarRelato> {
  final TextEditingController _textoController = TextEditingController();
  bool _anonimo = true;

  static const _teal = Color(0xFF4ECDC4);

  @override
  void dispose() {
    _textoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final statusH = MediaQuery.paddingOf(context).top;
    return Scaffold(
      backgroundColor: const Color(0xFFE8F8F8),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Barra superior ────────────────────────────────────────────────
          Container(
            color: const Color(0xFFE8F8F8),
            padding: EdgeInsets.only(top: statusH + 8, left: 16, right: 16, bottom: 12),
            child: Row(
              children: [
                // Botão voltar
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Container(
                    width: 34, height: 34,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                      boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.1), blurRadius: 6)],
                    ),
                    child: const Icon(Icons.chevron_left, color: Colors.black, size: 22),
                  ),
                ),
                const Spacer(),
                // Toggle anônimo
                const Text('Anonimo', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500)),
                const SizedBox(width: 8),
                Switch(
                  value: _anonimo,
                  onChanged: (v) => setState(() => _anonimo = v),
                  activeColor: Colors.white,
                  activeTrackColor: _teal,
                  inactiveThumbColor: Colors.white,
                  inactiveTrackColor: Colors.grey.shade300,
                ),
              ],
            ),
          ),

          // ── Título + campo de texto ───────────────────────────────────────
          Expanded(
            child: Container(
              color: const Color(0xFFE8F8F8),
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Adicionar Relato',
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: Colors.black)),
                  const Divider(height: 16, color: Color(0xFFCCCCCC)),
                  Expanded(
                    child: TextField(
                      controller: _textoController,
                      maxLines: null,
                      expands: true,
                      autofocus: true,
                      style: const TextStyle(fontSize: 15, color: Colors.black87, height: 1.5),
                      decoration: const InputDecoration(
                        hintText: 'Comece a escrever...',
                        hintStyle: TextStyle(color: Color(0xFF888888), fontSize: 15),
                        border: InputBorder.none,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}