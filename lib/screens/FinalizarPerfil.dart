// lib/screens/FinalizarPerfil.dart — V3
// Cor correta (B8CEEA→8AA3C2), tela inteira sem gaps

import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FinalizarPerfil extends StatefulWidget {
  final String email;
  final String senha;
  final String numero;
  final String baseUrl;

  const FinalizarPerfil({
    super.key,
    required this.email,
    required this.senha,
    required this.numero,
    required this.baseUrl,
  });

  @override
  FinalizarPerfilState createState() => FinalizarPerfilState();
}

class FinalizarPerfilState extends State<FinalizarPerfil> {
  final TextEditingController _nomeController      = TextEditingController();
  final TextEditingController _sobrenomeController = TextEditingController();

  File? _foto;
  bool  _carregando = false;

  @override
  void dispose() {
    _nomeController.dispose();
    _sobrenomeController.dispose();
    super.dispose();
  }

  Future<void> _escolherFoto() async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: ImageSource.gallery, imageQuality: 80);
    if (picked != null) setState(() => _foto = File(picked.path));
  }

  Future<void> _finalizar() async {
    final nome      = _nomeController.text.trim();
    final sobrenome = _sobrenomeController.text.trim();

    if (nome.isEmpty || sobrenome.isEmpty) {
      _snackBar('Preencha nome e sobrenome.', erro: true);
      return;
    }

    setState(() => _carregando = true);
    bool sucesso = false;

    try {
      final response = await http.post(
        Uri.parse('${widget.baseUrl}/cadastro'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'email':     widget.email,
          'senha':     widget.senha,
          'numero':    widget.numero,
          'nome':      nome,
          'sobrenome': sobrenome,
          'tipo':      'paciente',
        }),
      );

      if (!mounted) return;
      final dados = jsonDecode(response.body) as Map<String, dynamic>;

      if (response.statusCode == 201 && dados['sucesso'] == true) {
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString('lumina_token', dados['token']);
        await prefs.setString('lumina_usuario', jsonEncode(dados['usuario']));
        if (_foto != null) {
          await prefs.setString('lumina_foto', _foto!.path);
        }
        _snackBar('Cadastro realizado com sucesso!', erro: false);
        sucesso = true;
      } else {
        _snackBar(dados['mensagem'] ?? 'Erro ao cadastrar.', erro: true);
      }
    } catch (_) {
      if (mounted) _snackBar('Erro de conexão. Verifique sua internet.', erro: true);
    } finally {
      if (mounted) setState(() => _carregando = false);
    }

    if (sucesso && mounted) {
      await Future.delayed(const Duration(milliseconds: 600));
      if (mounted) {
        Navigator.pushNamedAndRemoveUntil(context, '/home', (route) => false);
      }
    }
  }

  void _snackBar(String msg, {required bool erro}) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(msg, style: const TextStyle(color: Colors.white)),
      backgroundColor: erro ? const Color(0xFFE53E3E) : const Color(0xFF38A169),
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      margin: const EdgeInsets.all(16),
    ));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFFB8CEEA), Color(0xFF8AA3C2)],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // ── Área superior ─────────────────────────────────────────────
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 18, 24, 0),
                child: Column(
                  children: [
                    // Voltar
                    Align(
                      alignment: Alignment.centerLeft,
                      child: GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              width: 33,
                              height: 33,
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.25),
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.chevron_left,
                                color: Colors.white,
                                size: 22,
                              ),
                            ),
                            const SizedBox(width: 7),
                            const Text(
                              'Voltar',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 26),

                    // Título
                    const Text(
                      'Seu Perfil',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF2D3748),
                      ),
                    ),

                    const SizedBox(height: 28),

                    // Avatar
                    Stack(
                      clipBehavior: Clip.none,
                      children: [
                        GestureDetector(
                          onTap: _escolherFoto,
                          child: Container(
                            width: 118,
                            height: 118,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(color: Colors.white, width: 3),
                              color: Colors.white.withOpacity(0.18),
                            ),
                            child: _foto != null
                                ? ClipOval(
                                    child: Image.file(_foto!, fit: BoxFit.cover),
                                  )
                                : const Icon(
                                    Icons.person,
                                    size: 72,
                                    color: Colors.white70,
                                  ),
                          ),
                        ),
                        Positioned(
                          bottom: 6,
                          right: -2,
                          child: GestureDetector(
                            onTap: _escolherFoto,
                            child: Container(
                              width: 34,
                              height: 34,
                              decoration: BoxDecoration(
                                color: const Color(0xFF517DCE),
                                shape: BoxShape.circle,
                                border: Border.all(color: Colors.white, width: 2),
                              ),
                              child: const Icon(Icons.edit, color: Colors.white, size: 16),
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 26),
                  ],
                ),
              ),

              // ── Card inferior — ocupa todo o espaço restante ───────────────
              Expanded(
                child: Container(
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [Color(0xFFB8CEEA), Color(0xFF8AA3C2)],
                    ),
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(22),
                      topRight: Radius.circular(22),
                    ),
                  ),
                  padding: const EdgeInsets.fromLTRB(24, 26, 24, 22),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const _Label('SEU NOME'),
                      const SizedBox(height: 8),
                      _Campo(controller: _nomeController),

                      const SizedBox(height: 18),

                      const _Label('SEU SOBRENOME'),
                      const SizedBox(height: 8),
                      _Campo(controller: _sobrenomeController),

                      const SizedBox(height: 18),

                      const _Label('EMAIL'),
                      const SizedBox(height: 8),
                      _CampoEmail(email: widget.email),

                      const Spacer(),

                      // Botão Finalizar perfil
                      GestureDetector(
                        onTap: _carregando ? null : _finalizar,
                        child: Container(
                          height: 64,
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(horizontal: 18),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(16),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.08),
                                blurRadius: 14,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text(
                                'Finalizar perfil',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w700,
                                  color: Color(0xFF3B4252),
                                ),
                              ),
                              _carregando
                                  ? const SizedBox(
                                      width: 22,
                                      height: 22,
                                      child: CircularProgressIndicator(
                                        strokeWidth: 2.5,
                                        valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF517DCE)),
                                      ),
                                    )
                                  : Container(
                                      width: 42,
                                      height: 42,
                                      decoration: const BoxDecoration(
                                        shape: BoxShape.circle,
                                        gradient: LinearGradient(
                                          colors: [Color(0xFFA7BDE7), Color(0xFF5B82DF)],
                                        ),
                                      ),
                                      child: const Icon(
                                        Icons.arrow_forward,
                                        color: Colors.white,
                                        size: 20,
                                      ),
                                    ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Label extends StatelessWidget {
  final String text;
  const _Label(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 13,
        fontWeight: FontWeight.w800,
        color: Color(0xFF5D6780),
        letterSpacing: 0.4,
      ),
    );
  }
}

class _Campo extends StatelessWidget {
  final TextEditingController controller;
  const _Campo({required this.controller});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 58,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: TextField(
        controller: controller,
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          color: Color(0xFF3E4450),
        ),
        decoration: const InputDecoration(
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 18),
        ),
      ),
    );
  }
}

class _CampoEmail extends StatelessWidget {
  final String email;
  const _CampoEmail({required this.email});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 58,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: TextField(
        readOnly: true,
        controller: TextEditingController(text: email),
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w500,
          color: Color(0xFF6B7280),
        ),
        decoration: const InputDecoration(
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 18),
        ),
      ),
    );
  }
}