// lib/screens/Psicologo/TelaDeLoginPsicologo.dart — V1

import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'CadastroPsicologo.dart';
import 'Auth/RedefinirSenhaPsi2.dart';

class TelaDeLoginPsicologo extends StatefulWidget {
  const TelaDeLoginPsicologo({super.key});

  @override
  TelaDeLoginPsicologoState createState() => TelaDeLoginPsicologoState();
}

class TelaDeLoginPsicologoState extends State<TelaDeLoginPsicologo> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _senhaController = TextEditingController();
  final TextEditingController _cipController = TextEditingController();

  bool _senhaVisivel = false;
  bool _carregando = false;

  static const String _baseUrl =
      'https://lumina-api-production-26c8.up.railway.app/api/psicologo/auth';

  @override
  void dispose() {
    _emailController.dispose();
    _senhaController.dispose();
    _cipController.dispose();
    super.dispose();
  }

  Future<void> _login() async {
    final email = _emailController.text.trim();
    final senha = _senhaController.text;
    final cip = _cipController.text.trim();

    if (email.isEmpty || senha.isEmpty || cip.isEmpty) {
      _snackBar('Preencha email, senha e CIP.', erro: true);
      return;
    }

    setState(() => _carregando = true);
    bool sucesso = false;

    try {
      final response = await http.post(
        Uri.parse('$_baseUrl/login'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'email': email, 'senha': senha, 'cip': cip}),
      );

      if (!mounted) return;
      final dados = jsonDecode(response.body) as Map<String, dynamic>;

      if (response.statusCode == 200 && dados['sucesso'] == true) {
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString('lumina_token', dados['token']);
        await prefs.setString('lumina_usuario', jsonEncode(dados['usuario']));
        _snackBar('Login realizado com sucesso!', erro: false);
        sucesso = true;
      } else {
        _snackBar(dados['mensagem'] ?? 'Credenciais inválidas.', erro: true);
      }
    } catch (_) {
      if (mounted)
        _snackBar('Erro de conexão. Verifique sua internet.', erro: true);
    } finally {
      if (mounted) setState(() => _carregando = false);
    }

    if (sucesso && mounted) {
      await Future.delayed(const Duration(milliseconds: 800));
      if (mounted) Navigator.pushReplacementNamed(context, '/homePsicologo');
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFB8CEEA), Color(0xFF4E7ACD)],
            stops: [0.67, 1.0],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 60),

                Image.asset(
                  'assets/logo.png',
                  width: 150,
                  height: 150,
                  fit: BoxFit.contain,
                ),

                const SizedBox(height: 16),

                const Text(
                  "Lumina",
                  style: TextStyle(
                    color: Color(0xFF2D3748),
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 6),

                const Text(
                  "Versão  Psicólogo",
                  style: TextStyle(
                    color: Color(0xFF517DCE),
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 0.5,
                  ),
                ),

                const SizedBox(height: 8),

                const Text(
                  "Seu espaço de apoio emocional",
                  style: TextStyle(color: Color(0xFF718096), fontSize: 14),
                ),

                const SizedBox(height: 40),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 35),
                  child: Column(
                    children: [
                      // Email
                      _Campo(
                        controller: _emailController,
                        hint: "Email",
                        icone: Icons.email_outlined,
                        teclado: TextInputType.emailAddress,
                      ),

                      const SizedBox(height: 16),

                      // Senha
                      Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          color: Colors.white,
                          boxShadow: const [
                            BoxShadow(
                              color: Color(0x1C000000),
                              blurRadius: 3,
                              offset: Offset(0, 1),
                            ),
                          ],
                        ),
                        child: TextField(
                          controller: _senhaController,
                          obscureText: !_senhaVisivel,
                          decoration: InputDecoration(
                            hintText: "Senha",
                            hintStyle: const TextStyle(
                              color: Color(0xFF4A5568),
                              fontSize: 14,
                            ),
                            prefixIcon: const Icon(
                              Icons.lock_outline,
                              color: Color(0xFF718096),
                            ),
                            suffixIcon: IconButton(
                              icon: Icon(
                                _senhaVisivel
                                    ? Icons.visibility_outlined
                                    : Icons.visibility_off_outlined,
                                color: const Color(0xFF718096),
                              ),
                              onPressed: () => setState(
                                () => _senhaVisivel = !_senhaVisivel,
                              ),
                            ),
                            border: InputBorder.none,
                            contentPadding: const EdgeInsets.symmetric(
                              vertical: 16,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 16),

                      // CIP
                      _Campo(
                        controller: _cipController,
                        hint: "CIP",
                        icone: Icons.badge_outlined,
                        teclado: TextInputType.text,
                      ),

                      const SizedBox(height: 24),

                      // Botão Entrar
                      Center(
                        child: Container(
                          width: 110,
                          height: 43,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(8),
                            boxShadow: const [
                              BoxShadow(
                                color: Color(0x1C000000),
                                blurRadius: 4,
                                offset: Offset(0, 2),
                              ),
                            ],
                          ),
                          child: InkWell(
                            borderRadius: BorderRadius.circular(8),
                            onTap: _carregando ? null : _login,
                            child: Center(
                              child: _carregando
                                  ? const SizedBox(
                                      width: 20,
                                      height: 20,
                                      child: CircularProgressIndicator(
                                        strokeWidth: 2.5,
                                        valueColor:
                                            AlwaysStoppedAnimation<Color>(
                                              Color(0xFF517DCE),
                                            ),
                                      ),
                                    )
                                  : const Text(
                                      "Entrar",
                                      style: TextStyle(
                                        color: Color(0xFF2D3748),
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 16),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text(
                            "Esqueceu sua senha? ",
                            style: TextStyle(
                              color: Color(0xFF2D3748),
                              fontSize: 13,
                            ),
                          ),
                          GestureDetector(
                            onTap: () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => const RedefinirSenhaPsi2(
                                  novaSenha: '',
                                  confirmarSenha: '',
                                ),
                              ),
                            ),
                            child: const Text(
                              "Recuperar",
                              style: TextStyle(
                                color: Color(0xFF2D3748),
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                                decoration: TextDecoration.underline,
                              ),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 8),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text(
                            "Não tem uma conta? ",
                            style: TextStyle(
                              color: Color(0xFF2D3748),
                              fontSize: 13,
                            ),
                          ),
                          GestureDetector(
                            onTap: () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => const CadastroPsicologo(),
                              ),
                            ),
                            child: const Text(
                              "Cadastre-se",
                              style: TextStyle(
                                color: Color(0xFF2D3748),
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                                decoration: TextDecoration.underline,
                              ),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 30),

                      const Row(
                        children: [
                          Expanded(
                            child: Divider(
                              color: Color(0xFFE2E8F0),
                              thickness: 1,
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 12),
                            child: Text(
                              "Ou entre com",
                              style: TextStyle(
                                color: Color(0xFF2D3748),
                                fontSize: 13,
                              ),
                            ),
                          ),
                          Expanded(
                            child: Divider(
                              color: Color(0xFFE2E8F0),
                              thickness: 1,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 20),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          _BotaoSocial(
                            icon: Icons.facebook,
                            color: const Color(0xFF1877F2),
                            onTap: () {},
                          ),
                          const SizedBox(width: 20),
                          GestureDetector(
                            onTap: () {},
                            child: Container(
                              width: 50,
                              height: 50,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(25),
                                boxShadow: const [
                                  BoxShadow(
                                    color: Color(0x1C000000),
                                    blurRadius: 4,
                                    offset: Offset(0, 2),
                                  ),
                                ],
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(10),
                                child: Image.network(
                                  "https://www.google.com/favicon.ico",
                                  width: 28,
                                  height: 28,
                                  fit: BoxFit.contain,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 20),
                          _BotaoSocial(
                            icon: Icons.apple,
                            color: Colors.black,
                            onTap: () {},
                          ),
                        ],
                      ),

                      const SizedBox(height: 40),
                    ],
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

class _Campo extends StatelessWidget {
  final TextEditingController controller;
  final String hint;
  final IconData icone;
  final TextInputType teclado;

  const _Campo({
    required this.controller,
    required this.hint,
    required this.icone,
    required this.teclado,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: Colors.white,
        boxShadow: const [
          BoxShadow(
            color: Color(0x1C000000),
            blurRadius: 3,
            offset: Offset(0, 1),
          ),
        ],
      ),
      child: TextField(
        controller: controller,
        keyboardType: teclado,
        enableSuggestions: false,
        autocorrect: false,
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: const TextStyle(color: Color(0xFF4A5568), fontSize: 14),
          prefixIcon: Icon(icone, color: const Color(0xFF718096)),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(vertical: 16),
        ),
      ),
    );
  }
}

class _BotaoSocial extends StatelessWidget {
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const _BotaoSocial({
    required this.icon,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 50,
        height: 50,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(25),
          boxShadow: const [
            BoxShadow(
              color: Color(0x1C000000),
              blurRadius: 4,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Icon(icon, color: color, size: 28),
      ),
    );
  }
}
