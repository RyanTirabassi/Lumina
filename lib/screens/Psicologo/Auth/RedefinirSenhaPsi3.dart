// lib/screens/Psicologo/Auth/RedefinirSenhaPsi3.dart — V1

import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'RedefinirSenhaPsi4.dart';

class RedefinirSenhaPsi3 extends StatefulWidget {
  final String email;
  final String novaSenha;
  final String confirmarSenha;
  final bool temNumero;

  const RedefinirSenhaPsi3({
    super.key,
    required this.email,
    required this.novaSenha,
    required this.confirmarSenha,
    required this.temNumero,
  });

  @override
  RedefinirSenhaPsi3State createState() => RedefinirSenhaPsi3State();
}

class RedefinirSenhaPsi3State extends State<RedefinirSenhaPsi3> {
  bool _carregando = false;

  static const _baseUrl =
      'https://lumina-api-production-26c8.up.railway.app/api/psicologo/auth';

  Future<void> _enviarCodigo(String metodo) async {
    if (metodo == 'sms' && !widget.temNumero) {
      _snackBar('Nenhum número cadastrado. Use o email.', erro: true);
      return;
    }
    setState(() => _carregando = true);
    try {
      final response = await http.post(
        Uri.parse('$_baseUrl/enviar-codigo'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'email': widget.email, 'metodo': metodo}),
      );
      if (!mounted) return;
      final dados = jsonDecode(response.body) as Map<String, dynamic>;

      if (dados['sucesso'] == true) {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => RedefinirSenhaPsi4(
              email: widget.email,
              novaSenha: widget.novaSenha,
              confirmarSenha: widget.confirmarSenha,
              metodoEscolhido: metodo,
            ),
          ),
        );
      } else {
        _snackBar(dados['mensagem'] ?? 'Erro ao enviar código.', erro: true);
      }
    } catch (_) {
      if (mounted) _snackBar('Erro ao conectar com o servidor.', erro: true);
    } finally {
      if (mounted) setState(() => _carregando = false);
    }
  }

  void _snackBar(String msg, {required bool erro}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(msg, style: const TextStyle(color: Colors.white)),
        backgroundColor: erro
            ? const Color(0xFFE53E3E)
            : const Color(0xFF38A169),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        margin: const EdgeInsets.all(16),
      ),
    );
  }

  Widget _dot({required double width, required Color color}) => Container(
    width: width,
    height: 13,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(100),
      color: color,
    ),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFB8CEEA),
      body: Container(
        constraints: const BoxConstraints.expand(),
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFB8CEEA), Color(0xFF8AA3C2)],
          ),
        ),
        child: SafeArea(
          bottom: false,
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.only(top: 80),
                    child: Column(
                      children: [
                        Container(
                          margin: const EdgeInsets.only(bottom: 46),
                          width: 150,
                          height: 150,
                          child: Image.asset(
                            'assets/logo.png',
                            fit: BoxFit.fill,
                          ),
                        ),
                        const Padding(
                          padding: EdgeInsets.only(bottom: 46),
                          child: Text(
                            'Lumina',
                            style: TextStyle(
                              color: Color(0xFF2D3748),
                              fontSize: 32,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),

                        RichText(
                          textAlign: TextAlign.center,
                          text: const TextSpan(
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w800,
                            ),
                            children: [
                              TextSpan(
                                text: 'Escolha a ',
                                style: TextStyle(color: Colors.black),
                              ),
                              TextSpan(
                                text: 'Opção',
                                style: TextStyle(color: Colors.white),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 46),

                        // Botão SMS
                        GestureDetector(
                          onTap: _carregando
                              ? null
                              : () => _enviarCodigo('sms'),
                          child: SizedBox(
                            width: 304,
                            height: 53,
                            child: DecoratedBox(
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color: Colors.black,
                                  width: 1,
                                ),
                                borderRadius: BorderRadius.circular(5),
                              ),
                              child: const Center(
                                child: Text(
                                  'CÓDIGO DE CONFIRMAÇÃO SERÁ ENVIADO PARA SEU SMS',
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 46),

                        // Botão Email
                        GestureDetector(
                          onTap: _carregando
                              ? null
                              : () => _enviarCodigo('email'),
                          child: SizedBox(
                            width: 304,
                            height: 53,
                            child: DecoratedBox(
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color: Colors.black,
                                  width: 1,
                                ),
                                borderRadius: BorderRadius.circular(5),
                              ),
                              child: const Center(
                                child: Text(
                                  'CÓDIGO DE CONFIRMAÇÃO SERÁ ENVIADO PARA SEU EMAIL',
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                              ),
                            ),
                          ),
                        ),

                        if (_carregando)
                          const Padding(
                            padding: EdgeInsets.only(top: 24),
                            child: CircularProgressIndicator(),
                          ),
                      ],
                    ),
                  ),
                ),
              ),
              Container(
                color: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 29,
                  vertical: 20,
                ),
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Align(
                      alignment: Alignment.centerLeft,
                      child: GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: const Text(
                          'Anterior',
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _dot(width: 13, color: const Color(0xFFCCCCCC)),
                        const SizedBox(width: 4),
                        _dot(width: 13, color: const Color(0xFFCCCCCC)),
                        const SizedBox(width: 4),
                        _dot(width: 39, color: const Color(0xFFA3A3A3)),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
