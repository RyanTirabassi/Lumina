// lib/screens/Auth/RedefinirSenha.dart — V4
// + SnackBar padrão igual ao Cadastro

import 'package:flutter/material.dart';
import 'RedefinirSenha2.dart';

class RedefinirSenha extends StatefulWidget {
  const RedefinirSenha({super.key});
  @override
  RedefinirSenhaState createState() => RedefinirSenhaState();
}

class RedefinirSenhaState extends State<RedefinirSenha> {
  final _senhaController = TextEditingController();
  final _confirmarSenhaController = TextEditingController();
  bool _senhaVisivel = false;
  bool _confirmarSenhaVisivel = false;
  int _forcaSenha = 0;
  String _erroSenha = '';

  @override
  void initState() {
    super.initState();
    _senhaController.addListener(_avaliarSenha);
  }

  @override
  void dispose() {
    _senhaController.dispose();
    _confirmarSenhaController.dispose();
    super.dispose();
  }

  void _avaliarSenha() {
    final senha = _senhaController.text;
    int forca = 0;
    String erro = '';

    if (senha.isEmpty) {
      forca = 0;
      erro = '';
    } else if (senha.length < 6) {
      forca = 1;
      erro = 'Senha muito curta (mínimo 6 caracteres).';
    } else {
      final temMaiuscula = RegExp(r'[A-Z]').hasMatch(senha);
      final temMinuscula = RegExp(r'[a-z]').hasMatch(senha);
      final temNumero = RegExp(r'[0-9]').hasMatch(senha);
      final temEspecial = RegExp(r'[!@#\$%^&*(),.?":{}|<>_\-]').hasMatch(senha);
      final criterios = [
        temMaiuscula,
        temMinuscula,
        temNumero,
        temEspecial,
      ].where((c) => c).length;

      final senhasFracas = [
        '123456',
        '654321',
        '111111',
        '000000',
        'password',
        'senha',
        'abcdef',
        'qwerty',
        '123123',
        'abc123',
      ];
      if (senhasFracas.contains(senha.toLowerCase())) {
        forca = 1;
        erro = 'Senha muito fácil. Escolha uma mais segura.';
      } else if (criterios <= 1) {
        forca = 1;
        erro = 'Senha fraca. Adicione maiúsculas, números ou símbolos.';
      } else if (criterios == 2) {
        forca = 2;
        erro = '';
      } else {
        forca = 3;
        erro = '';
      }
    }

    setState(() {
      _forcaSenha = forca;
      _erroSenha = erro;
    });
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

  Widget _dot({required double width, required bool active}) {
    return Container(
      width: width,
      height: 13,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(100),
        color: active ? const Color(0xFFA3A3A3) : const Color(0xFF8AA3C2),
      ),
    );
  }

  void _irParaProximaTela() {
    final senha = _senhaController.text.trim();
    final confirmar = _confirmarSenhaController.text.trim();

    if (senha.isEmpty || confirmar.isEmpty) {
      _snackBar('Preencha todos os campos.', erro: true);
      return;
    }
    if (_forcaSenha == 1) {
      _snackBar(_erroSenha, erro: true);
      return;
    }
    if (senha != confirmar) {
      _snackBar('As senhas não coincidem.', erro: true);
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) =>
            RedefinirSenha2(novaSenha: senha, confirmarSenha: confirmar),
      ),
    );
  }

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
                          child: Image.network(
                            "https://storage.googleapis.com/tagjs-prod.appspot.com/v1/gHgnVxyjGG/8e305ipy_expires_30_days.png",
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
                        Padding(
                          padding: const EdgeInsets.only(bottom: 32),
                          child: RichText(
                            text: const TextSpan(
                              style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                              ),
                              children: [
                                TextSpan(
                                  text: "Redefina sua ",
                                  style: TextStyle(color: Colors.black),
                                ),
                                TextSpan(
                                  text: "senha",
                                  style: TextStyle(color: Colors.white),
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
                              // Campo Senha
                              Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(8),
                                  color: Colors.white,
                                  border: _erroSenha.isNotEmpty
                                      ? Border.all(
                                          color: const Color(0xFFE53E3E),
                                          width: 1.5,
                                        )
                                      : _forcaSenha >= 2
                                      ? Border.all(
                                          color: const Color(0xFF38A169),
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
                                  controller: _senhaController,
                                  obscureText: !_senhaVisivel,
                                  decoration: InputDecoration(
                                    hintText: "Senha",
                                    hintStyle: const TextStyle(
                                      color: Color(0xFF2D3748),
                                      fontSize: 14,
                                    ),
                                    prefixIcon: const Icon(
                                      Icons.lock_outline,
                                      color: Color(0xFF718096),
                                      size: 20,
                                    ),
                                    suffixIcon: IconButton(
                                      icon: Icon(
                                        _senhaVisivel
                                            ? Icons.visibility
                                            : Icons.visibility_off,
                                        color: const Color(0xFF718096),
                                        size: 20,
                                      ),
                                      onPressed: () => setState(
                                        () => _senhaVisivel = !_senhaVisivel,
                                      ),
                                    ),
                                    border: InputBorder.none,
                                    contentPadding: const EdgeInsets.symmetric(
                                      horizontal: 15,
                                      vertical: 14,
                                    ),
                                  ),
                                ),
                              ),

                              // Indicador de força
                              if (_forcaSenha > 0) ...[
                                const SizedBox(height: 6),
                                _IndicadorForca(forca: _forcaSenha),
                                if (_erroSenha.isNotEmpty)
                                  Padding(
                                    padding: const EdgeInsets.only(
                                      top: 4,
                                      left: 4,
                                    ),
                                    child: Text(
                                      _erroSenha,
                                      style: const TextStyle(
                                        color: Color(0xFFE53E3E),
                                        fontSize: 11,
                                      ),
                                    ),
                                  ),
                              ],

                              const SizedBox(height: 16),

                              // Campo Confirmar Senha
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
                                  controller: _confirmarSenhaController,
                                  obscureText: !_confirmarSenhaVisivel,
                                  decoration: InputDecoration(
                                    hintText: "Confirmar Senha",
                                    hintStyle: const TextStyle(
                                      color: Color(0xFF2D3748),
                                      fontSize: 14,
                                    ),
                                    prefixIcon: const Icon(
                                      Icons.lock_outline,
                                      color: Color(0xFF718096),
                                      size: 20,
                                    ),
                                    suffixIcon: IconButton(
                                      icon: Icon(
                                        _confirmarSenhaVisivel
                                            ? Icons.visibility
                                            : Icons.visibility_off,
                                        color: const Color(0xFF718096),
                                        size: 20,
                                      ),
                                      onPressed: () => setState(
                                        () => _confirmarSenhaVisivel =
                                            !_confirmarSenhaVisivel,
                                      ),
                                    ),
                                    border: InputBorder.none,
                                    contentPadding: const EdgeInsets.symmetric(
                                      horizontal: 15,
                                      vertical: 14,
                                    ),
                                  ),
                                ),
                              ),

                              const SizedBox(height: 24),

                              // Botão Redefinir
                              Center(
                                child: InkWell(
                                  onTap: _irParaProximaTela,
                                  child: Container(
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(8),
                                      color: Colors.white,
                                    ),
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 39,
                                      vertical: 15,
                                    ),
                                    child: const Text(
                                      "Redefinir",
                                      style: TextStyle(
                                        color: Color(0xFF000000),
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

              // Barra inferior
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
                            color: Color.fromARGB(255, 22, 22, 22),
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _dot(width: 39, active: true),
                        const SizedBox(width: 4),
                        _dot(width: 13, active: false),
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

// Indicador de força — idêntico ao Cadastro
class _IndicadorForca extends StatelessWidget {
  final int forca;
  const _IndicadorForca({required this.forca});

  @override
  Widget build(BuildContext context) {
    final labels = ['', 'Fraca', 'Média', 'Forte'];
    final cores = [
      Colors.transparent,
      const Color(0xFFE53E3E),
      const Color(0xFFD69E2E),
      const Color(0xFF38A169),
    ];
    return Row(
      children: [
        ...List.generate(3, (i) {
          return Expanded(
            child: Container(
              margin: EdgeInsets.only(right: i < 2 ? 4 : 0),
              height: 4,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(2),
                color: i < forca ? cores[forca] : const Color(0xFFE2E8F0),
              ),
            ),
          );
        }),
        const SizedBox(width: 8),
        Text(
          labels[forca],
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w600,
            color: cores[forca],
          ),
        ),
      ],
    );
  }
}
