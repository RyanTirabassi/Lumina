// Cadastro.dart — V6
// Alterações em relação ao V5:
// 1. Removidos imports: dart:convert, http, shared_preferences
// 2. _cadastrar() substituído por _avancar() — sem chamada API
// 3. Navegação passa email/senha/numero para TermosDeUso
// Todo o resto (UI, validações, máscara, widgets) idêntico ao V5

import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';
import 'TermosDeUso.dart';

class Cadastro extends StatefulWidget {
  const Cadastro({super.key});

  @override
  CadastroState createState() => CadastroState();
}

class CadastroState extends State<Cadastro> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _senhaController = TextEditingController();
  final TextEditingController _numeroController = TextEditingController();
  bool _senhaVisivel = false;
  bool _concordo = false;

  // V3
  bool _carregando = false;
  String _erroEmail = '';
  String _erroSenha = '';
  int _forcaSenha = 0;

  // V4
  String _erroNumero = '';

  final _mascaraCelular = MaskTextInputFormatter(
    mask: '(##) #####-####',
    filter: {'#': RegExp(r'[0-9]')},
    type: MaskAutoCompletionType.lazy,
  );

  static const String _baseUrl =
      'https://lumina-api-production-26c8.up.railway.app/api/auth';

  @override
  void initState() {
    super.initState();
    _senhaController.addListener(_avaliarSenha);
  }

  @override
  void dispose() {
    _emailController.dispose();
    _senhaController.dispose();
    _numeroController.dispose();
    super.dispose();
  }

  // ── V3: Validação de email ─────────────────────────────────────────────────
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

  // ── V3: Força da senha ─────────────────────────────────────────────────────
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

  // ── V4: Validação de celular brasileiro ───────────────────────────────────
  void _avaliarNumero() {
    final apenasDigitos = _numeroController.text.replaceAll(RegExp(r'\D'), '');

    setState(() {
      if (apenasDigitos.isEmpty) {
        _erroNumero = '';
        return;
      }

      if (apenasDigitos.length != 11) {
        _erroNumero = 'Número incompleto. Ex: (15) 99876-5432';
        return;
      }

      final ddd = int.parse(apenasDigitos.substring(0, 2));
      const dddsValidos = [
        11,
        12,
        13,
        14,
        15,
        16,
        17,
        18,
        19,
        21,
        22,
        24,
        27,
        28,
        31,
        32,
        33,
        34,
        35,
        37,
        38,
        41,
        42,
        43,
        44,
        45,
        46,
        47,
        48,
        49,
        51,
        53,
        54,
        55,
        61,
        62,
        64,
        63,
        65,
        66,
        67,
        68,
        69,
        71,
        73,
        74,
        75,
        77,
        79,
        81,
        87,
        82,
        83,
        84,
        85,
        88,
        86,
        89,
        91,
        93,
        94,
        92,
        97,
        95,
        96,
        98,
        99,
      ];

      if (!dddsValidos.contains(ddd)) {
        _erroNumero = 'DDD inválido. Ex: (15) 99876-5432';
        return;
      }

      final nono = apenasDigitos[2];
      if (nono != '9') {
        _erroNumero = 'Deve ser celular (começa com 9). Ex: (15) 99876-5432';
        return;
      }

      _erroNumero = '';
    });
  }

  // ── Validação final ────────────────────────────────────────────────────────
  String? _validar() {
    final email = _emailController.text.trim();
    final senha = _senhaController.text;
    final digits = _numeroController.text.replaceAll(RegExp(r'\D'), '');

    if (email.isEmpty) return 'Preencha o email.';
    if (_erroEmail.isNotEmpty) return _erroEmail;
    if (senha.isEmpty) return 'Preencha a senha.';
    if (_forcaSenha == 0) return 'Preencha a senha.';
    if (_forcaSenha == 1) return _erroSenha;
    if (digits.isEmpty) return 'Preencha o número de celular.';
    if (_erroNumero.isNotEmpty) return _erroNumero;
    if (!_concordo) return 'Aceite os Termos de Serviço para continuar.';
    return null;
  }

  // ── V6: Sem API — valida e navega para TermosDeUso ────────────────────────
  void _avancar() {
    _avaliarEmail();
    _avaliarNumero();
    final erro = _validar();
    if (erro != null) {
      _snackBar(erro, erro: true);
      return;
    }

    final apenasDigitos = _numeroController.text.replaceAll(RegExp(r'\D'), '');

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => TermosDeUso(
          email: _emailController.text.trim(),
          senha: _senhaController.text,
          numero: apenasDigitos,
          baseUrl: _baseUrl,
        ),
      ),
    );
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
      bottomNavigationBar: _BarraInferior(),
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
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 35),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const SizedBox(height: 55),

                  // Logo
                  Image.asset(
                    'assets/logo.png',
                    width: 150,
                    height: 150,
                    fit: BoxFit.contain,
                  ),

                  const SizedBox(height: 55),

                  // Lumina
                  const Text(
                    "Lumina",
                    style: TextStyle(
                      color: Color(0xFF2D3748),
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 55),

                  // Subtítulo
                  const Text(
                    "Seu espaço de apoio emocional",
                    style: TextStyle(color: Color(0xFF718096), fontSize: 14),
                    textAlign: TextAlign.center,
                  ),

                  const SizedBox(height: 55),

                  // Campo Email — V3
                  Column(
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
                              color: Color(0x1F000000),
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
                              color: Color(0xFF4A5568),
                              fontSize: 14,
                            ),
                            prefixIcon: Icon(
                              Icons.email_outlined,
                              color: Color(0xFF718096),
                              size: 20,
                            ),
                            border: InputBorder.none,
                            contentPadding: EdgeInsets.symmetric(
                              vertical: 12,
                              horizontal: 15,
                            ),
                          ),
                        ),
                      ),
                      if (_erroEmail.isNotEmpty)
                        Padding(
                          padding: const EdgeInsets.only(top: 4, left: 4),
                          child: Text(
                            _erroEmail,
                            style: const TextStyle(
                              color: Color(0xFFE53E3E),
                              fontSize: 11,
                            ),
                          ),
                        ),
                    ],
                  ),

                  const SizedBox(height: 16),

                  // Campo Senha — V3
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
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
                              color: Color(0x1F000000),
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
                              size: 20,
                            ),
                            suffixIcon: IconButton(
                              icon: Icon(
                                _senhaVisivel
                                    ? Icons.visibility_outlined
                                    : Icons.visibility_off_outlined,
                                color: const Color(0xFF718096),
                                size: 20,
                              ),
                              onPressed: () => setState(
                                () => _senhaVisivel = !_senhaVisivel,
                              ),
                            ),
                            border: InputBorder.none,
                            contentPadding: const EdgeInsets.symmetric(
                              vertical: 12,
                              horizontal: 15,
                            ),
                          ),
                        ),
                      ),
                      if (_forcaSenha > 0) ...[
                        const SizedBox(height: 6),
                        _IndicadorForca(forca: _forcaSenha),
                        if (_erroSenha.isNotEmpty)
                          Padding(
                            padding: const EdgeInsets.only(top: 4, left: 4),
                            child: Text(
                              _erroSenha,
                              style: const TextStyle(
                                color: Color(0xFFE53E3E),
                                fontSize: 11,
                              ),
                            ),
                          ),
                      ],
                    ],
                  ),

                  const SizedBox(height: 16),

                  // Campo Número — V4
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          color: Colors.white,
                          border: _erroNumero.isNotEmpty
                              ? Border.all(
                                  color: const Color(0xFFE53E3E),
                                  width: 1.5,
                                )
                              : null,
                          boxShadow: const [
                            BoxShadow(
                              color: Color(0x1F000000),
                              blurRadius: 3,
                              offset: Offset(0, 1),
                            ),
                          ],
                        ),
                        child: TextField(
                          controller: _numeroController,
                          keyboardType: TextInputType.number,
                          inputFormatters: [_mascaraCelular],
                          onChanged: (_) => _avaliarNumero(),
                          decoration: const InputDecoration(
                            hintText: "(XX) 9XXXX-XXXX",
                            hintStyle: TextStyle(
                              color: Color(0xFF4A5568),
                              fontSize: 14,
                            ),
                            prefixIcon: Icon(
                              Icons.phone_outlined,
                              color: Color(0xFF718096),
                              size: 20,
                            ),
                            border: InputBorder.none,
                            contentPadding: EdgeInsets.symmetric(
                              vertical: 12,
                              horizontal: 15,
                            ),
                          ),
                        ),
                      ),
                      if (_erroNumero.isNotEmpty)
                        Padding(
                          padding: const EdgeInsets.only(top: 4, left: 4),
                          child: Text(
                            _erroNumero,
                            style: const TextStyle(
                              color: Color(0xFFE53E3E),
                              fontSize: 11,
                            ),
                          ),
                        ),
                    ],
                  ),

                  const SizedBox(height: 26),

                  // Checkbox + Termos
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      SizedBox(
                        width: 24,
                        height: 24,
                        child: Checkbox(
                          value: _concordo,
                          onChanged: (value) =>
                              setState(() => _concordo = value ?? false),
                          activeColor: const Color(0xFF517DCE),
                          shape: const CircleBorder(),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: RichText(
                          text: TextSpan(
                            style: const TextStyle(
                              color: Colors.black,
                              fontSize: 14,
                              fontFamily: 'Raleway',
                            ),
                            children: [
                              const TextSpan(
                                text: "Ao criar uma conta, eu concordo com os ",
                              ),
                              TextSpan(
                                text: "Termos de Serviço",
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w800,
                                ),
                                recognizer: TapGestureRecognizer()
                                  ..onTap = () {},
                              ),
                              const TextSpan(text: " do "),
                              const TextSpan(
                                text: "Lumina",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 26),

                  // Botão Cadastrar — V6: chama _avancar (sem API)
                  GestureDetector(
                    onTap: (_concordo && !_carregando) ? _avancar : null,
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(
                        vertical: 15,
                        horizontal: 12,
                      ),
                      decoration: BoxDecoration(
                        color: (_concordo && !_carregando)
                            ? Colors.white
                            : Colors.white.withOpacity(0.55),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Center(
                        child: _carregando
                            ? const SizedBox(
                                width: 22,
                                height: 22,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2.5,
                                  valueColor: AlwaysStoppedAnimation<Color>(
                                    Color(0xFF517DCE),
                                  ),
                                ),
                              )
                            : const Text(
                                "Cadastrar",
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ══════════════════════════════════════════════════════════════════════════════
// WIDGET: Indicador de força da senha — V3
// ══════════════════════════════════════════════════════════════════════════════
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

// ══════════════════════════════════════════════════════════════════════════════
// WIDGETS PRIVADOS
// ══════════════════════════════════════════════════════════════════════════════
class _CampoTexto extends StatelessWidget {
  final TextEditingController controller;
  final String hint;
  final IconData icone;
  final TextInputType teclado;

  const _CampoTexto({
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
            color: Color(0x1F000000),
            blurRadius: 3,
            offset: Offset(0, 1),
          ),
        ],
      ),
      child: TextField(
        controller: controller,
        keyboardType: teclado,
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: const TextStyle(color: Color(0xFF4A5568), fontSize: 14),
          prefixIcon: Icon(icone, color: const Color(0xFF718096), size: 20),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(
            vertical: 12,
            horizontal: 15,
          ),
        ),
      ),
    );
  }
}

class _BarraInferior extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      height: 79,
      padding: const EdgeInsets.symmetric(horizontal: 29),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: const Text(
              "Anterior",
              style: TextStyle(
                color: Colors.black,
                fontSize: 20,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Row(
            children: [
              Container(
                width: 43,
                height: 15,
                decoration: BoxDecoration(
                  color: const Color(0xFFA3A3A3),
                  borderRadius: BorderRadius.circular(100),
                ),
              ),
              const SizedBox(width: 4),
              Container(
                width: 14,
                height: 15,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(100),
                  gradient: const LinearGradient(
                    colors: [Color(0xFFB8CEEA), Color(0xFF8AA3C2)],
                  ),
                ),
              ),
              const SizedBox(width: 4),
              Container(
                width: 14,
                height: 15,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(100),
                  gradient: const LinearGradient(
                    colors: [Color(0xFFB8CEEA), Color(0xFF8AA3C2)],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(width: 80),
        ],
      ),
    );
  }
}
