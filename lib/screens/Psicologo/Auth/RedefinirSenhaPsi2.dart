// lib/screens/Psicologo/Auth/RedefinirSenhaPsi2.dart — V1
// Igual ao RedefinirSenha2 do paciente, mas usa /api/psicologo/auth/

import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'RedefinirSenhaPsi3.dart';

class RedefinirSenhaPsi2 extends StatefulWidget {
  final String novaSenha;
  final String confirmarSenha;

  const RedefinirSenhaPsi2({
    super.key,
    required this.novaSenha,
    required this.confirmarSenha,
  });

  @override
  RedefinirSenhaPsi2State createState() => RedefinirSenhaPsi2State();
}

class RedefinirSenhaPsi2State extends State<RedefinirSenhaPsi2> {
  final _emailController = TextEditingController();
  bool _carregando = false;
  String _erroEmail = '';

  static const _baseUrl =
      'https://lumina-api-production-26c8.up.railway.app/api/psicologo/auth';

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  void _avaliarEmail() {
    final email = _emailController.text.trim();
    setState(() {
      if (email.isEmpty) {
        _erroEmail = '';
      } else if (!RegExp(
        r'^[\w\.\+\-]+@[a-zA-Z0-9\-]+\.[a-zA-Z]{2,}$',
      ).hasMatch(email)) {
        _erroEmail = 'Digite um email válido. Ex: nome@gmail.com';
      } else {
        _erroEmail = '';
      }
    });
  }

  Future<void> _avancar() async {
    _avaliarEmail();
    if (_erroEmail.isNotEmpty) return;

    final email = _emailController.text.trim();
    if (email.isEmpty) {
      _snackBar('Informe seu email.', erro: true);
      return;
    }

    setState(() => _carregando = true);
    try {
      final response = await http.post(
        Uri.parse('$_baseUrl/verificar-email'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'email': email}),
      );
      if (!mounted) return;
      final dados = jsonDecode(response.body) as Map<String, dynamic>;

      if (dados['sucesso'] == true) {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => RedefinirSenhaPsi3(
              email: email,
              novaSenha: widget.novaSenha,
              confirmarSenha: widget.confirmarSenha,
              temNumero: dados['temNumero'] == true,
            ),
          ),
        );
      } else {
        _snackBar(
          dados['mensagem'] ?? 'Email inválido ou não cadastrado.',
          erro: true,
        );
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

  Widget _dot({required double width, required bool active}) => Container(
    width: width,
    height: 13,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(100),
      color: active ? const Color(0xFFA3A3A3) : const Color(0xFF8AA3C2),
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
                          margin: const EdgeInsets.only(bottom: 24),
                          width: 150,
                          height: 150,
                          child: Image.asset(
                            'assets/logo.png',
                            fit: BoxFit.fill,
                          ),
                        ),
                        const Padding(
                          padding: EdgeInsets.only(bottom: 24),
                          child: Text(
                            "Lumina",
                            style: TextStyle(
                              color: Color(0xFF2D3748),
                              fontSize: 32,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        Container(
                          margin: const EdgeInsets.only(bottom: 32),
                          width: 257,
                          child: RichText(
                            textAlign: TextAlign.center,
                            text: const TextSpan(
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                              children: [
                                TextSpan(
                                  text: "Informe seu ",
                                  style: TextStyle(color: Colors.black),
                                ),
                                TextSpan(
                                  text: "E-MAIL",
                                  style: TextStyle(color: Colors.white),
                                ),
                                TextSpan(
                                  text: " para a redefinição de senha",
                                  style: TextStyle(color: Colors.black),
                                ),
                              ],
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 35),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(8),
                                  color: Colors.white,
                                  border: _erroEmail.isNotEmpty
                                      ? Border.all(
                                          color: const Color(0xFFE53E3E),
                                          width: 1.5,
                                        )
                                      : null,
                                  boxShadow: const [
                                    BoxShadow(
                                      color: Color(0x1C000000),
                                      blurRadius: 3,
                                      offset: Offset(0, 1),
                                    ),
                                  ],
                                ),
                                child: TextField(
                                  controller: _emailController,
                                  keyboardType: TextInputType.emailAddress,
                                  onChanged: (_) => _avaliarEmail(),
                                  decoration: const InputDecoration(
                                    hintText: "Email",
                                    hintStyle: TextStyle(
                                      color: Color(0xFF2D3748),
                                      fontSize: 15,
                                    ),
                                    prefixIcon: Icon(
                                      Icons.email_outlined,
                                      color: Color(0xFF718096),
                                      size: 20,
                                    ),
                                    border: InputBorder.none,
                                    contentPadding: EdgeInsets.symmetric(
                                      horizontal: 15,
                                      vertical: 14,
                                    ),
                                  ),
                                ),
                              ),
                              if (_erroEmail.isNotEmpty)
                                Padding(
                                  padding: const EdgeInsets.only(
                                    top: 4,
                                    left: 4,
                                  ),
                                  child: Text(
                                    _erroEmail,
                                    style: const TextStyle(
                                      color: Color(0xFFE53E3E),
                                      fontSize: 11,
                                    ),
                                  ),
                                ),
                              const SizedBox(height: 32),
                              Center(
                                child: InkWell(
                                  onTap: _carregando ? null : _avancar,
                                  child: Container(
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(8),
                                      color: Colors.white,
                                    ),
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 43,
                                      vertical: 15,
                                    ),
                                    child: _carregando
                                        ? const SizedBox(
                                            width: 20,
                                            height: 20,
                                            child: CircularProgressIndicator(
                                              strokeWidth: 2,
                                            ),
                                          )
                                        : const Text(
                                            "Próximo",
                                            style: TextStyle(
                                              color: Colors.black,
                                              fontSize: 16,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                  ),
                                ),
                              ),
                            ],
                          ),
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
                          "Anterior",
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
                        _dot(width: 13, active: false),
                        const SizedBox(width: 4),
                        _dot(width: 39, active: true),
                        const SizedBox(width: 4),
                        _dot(width: 13, active: false),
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
