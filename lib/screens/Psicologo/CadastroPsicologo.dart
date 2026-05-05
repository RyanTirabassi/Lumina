// lib/screens/Psicologo/CadastroPsicologo.dart — V1
// Idêntico ao Cadastro.dart do paciente, com:
//  1. "Versão Psicólogo" em azul abaixo de "Lumina"
//  2. Campo CIP adicionado após o campo Número

import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';
import 'TermosDeUsoPsicologo.dart';

class CadastroPsicologo extends StatefulWidget {
  const CadastroPsicologo({super.key});

  @override
  CadastroPsicologoState createState() => CadastroPsicologoState();
}

class CadastroPsicologoState extends State<CadastroPsicologo> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _senhaController = TextEditingController();
  final TextEditingController _numeroController = TextEditingController();
  final TextEditingController _cipController = TextEditingController();

  bool _senhaVisivel = false;
  bool _concordo = false;
  bool _carregando = false;

  String _erroEmail = '';
  String _erroSenha = '';
  String _erroNumero = '';
  String _erroCip = '';
  int _forcaSenha = 0;

  final _mascaraCelular = MaskTextInputFormatter(
    mask: '(##) #####-####',
    filter: {'#': RegExp(r'[0-9]')},
    type: MaskAutoCompletionType.lazy,
  );

  static const String _baseUrl = 'http://10.0.2.2:3000/api/psicologo/auth';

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
    _cipController.dispose();
    super.dispose();
  }

  // ── Validação email ────────────────────────────────────────────────────────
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

  // ── Força da senha ─────────────────────────────────────────────────────────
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

  // ── Validação número ───────────────────────────────────────────────────────
  void _avaliarNumero() {
    final digits = _numeroController.text.replaceAll(RegExp(r'\D'), '');
    setState(() {
      if (digits.isEmpty) {
        _erroNumero = '';
        return;
      }
      if (digits.length != 11) {
        _erroNumero = 'Número incompleto. Ex: (15) 99876-5432';
        return;
      }
      final ddd = int.parse(digits.substring(0, 2));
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
      if (digits[2] != '9') {
        _erroNumero = 'Deve ser celular (começa com 9). Ex: (15) 99876-5432';
        return;
      }
      _erroNumero = '';
    });
  }

  // ── Validação CIP ──────────────────────────────────────────────────────────
  void _avaliarCip() {
    setState(() {
      _erroCip = _cipController.text.trim().isEmpty ? 'CIP é obrigatório.' : '';
    });
  }

  // ── Validação final ────────────────────────────────────────────────────────
  String? _validar() {
    final email = _emailController.text.trim();
    final senha = _senhaController.text;
    final digits = _numeroController.text.replaceAll(RegExp(r'\D'), '');
    final cip = _cipController.text.trim();

    if (email.isEmpty) return 'Preencha o email.';
    if (_erroEmail.isNotEmpty) return _erroEmail;
    if (senha.isEmpty) return 'Preencha a senha.';
    if (_forcaSenha == 0) return 'Preencha a senha.';
    if (_forcaSenha == 1) return _erroSenha;
    if (digits.isEmpty) return 'Preencha o número de celular.';
    if (_erroNumero.isNotEmpty) return _erroNumero;
    if (cip.isEmpty) return 'Preencha o CIP.';
    if (!_concordo) return 'Aceite os Termos de Serviço para continuar.';
    return null;
  }

  void _avancar() {
    _avaliarEmail();
    _avaliarNumero();
    _avaliarCip();
    final erro = _validar();
    if (erro != null) {
      _snackBar(erro, erro: true);
      return;
    }

    final digits = _numeroController.text.replaceAll(RegExp(r'\D'), '');

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => TermosDeUsoPsicologo(
          email: _emailController.text.trim(),
          senha: _senhaController.text,
          numero: digits,
          cip: _cipController.text.trim(),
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
                  Image.network(
                    "https://storage.googleapis.com/tagjs-prod.appspot.com/v1/g1iehVKFu5/st3ywg85_expires_30_days.png",
                    width: 150,
                    height: 150,
                    fit: BoxFit.contain,
                  ),

                  const SizedBox(height: 16),

                  // Lumina
                  const Text(
                    "Lumina",
                    style: TextStyle(
                      color: Color(0xFF2D3748),
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 6),

                  // ── Badge exclusivo do psicólogo ──────────────────────────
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

                  // Subtítulo
                  const Text(
                    "Seu espaço de apoio emocional",
                    style: TextStyle(color: Color(0xFF718096), fontSize: 14),
                    textAlign: TextAlign.center,
                  ),

                  const SizedBox(height: 30),

                  // ── Email ──────────────────────────────────────────────────
                  _CampoComErro(
                    child: Container(
                      decoration: _boxDecoration(
                        _erroEmail.isNotEmpty ? const Color(0xFFE53E3E) : null,
                      ),
                      child: TextField(
                        controller: _emailController,
                        keyboardType: TextInputType.emailAddress,
                        onChanged: (_) => _avaliarEmail(),
                        decoration: _inputDecoration(
                          "Email",
                          Icons.email_outlined,
                        ),
                      ),
                    ),
                    erro: _erroEmail,
                  ),

                  const SizedBox(height: 16),

                  // ── Senha ──────────────────────────────────────────────────
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        decoration: _boxDecoration(
                          _erroSenha.isNotEmpty
                              ? const Color(0xFFE53E3E)
                              : _forcaSenha >= 2
                              ? const Color(0xFF38A169)
                              : null,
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

                  // ── Número ─────────────────────────────────────────────────
                  _CampoComErro(
                    child: Container(
                      decoration: _boxDecoration(
                        _erroNumero.isNotEmpty ? const Color(0xFFE53E3E) : null,
                      ),
                      child: TextField(
                        controller: _numeroController,
                        keyboardType: TextInputType.number,
                        inputFormatters: [_mascaraCelular],
                        onChanged: (_) => _avaliarNumero(),
                        decoration: _inputDecoration(
                          "(XX) 9XXXX-XXXX",
                          Icons.phone_outlined,
                        ),
                      ),
                    ),
                    erro: _erroNumero,
                  ),

                  const SizedBox(height: 16),

                  // ── CIP ────────────────────────────────────────────────────
                  _CampoComErro(
                    child: Container(
                      decoration: _boxDecoration(
                        _erroCip.isNotEmpty ? const Color(0xFFE53E3E) : null,
                      ),
                      child: TextField(
                        controller: _cipController,
                        keyboardType: TextInputType.text,
                        onChanged: (_) => _avaliarCip(),
                        decoration: _inputDecoration(
                          "CIP",
                          Icons.badge_outlined,
                        ),
                      ),
                    ),
                    erro: _erroCip,
                  ),

                  const SizedBox(height: 26),

                  // ── Checkbox + Termos ──────────────────────────────────────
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

                  // ── Botão Cadastrar ────────────────────────────────────────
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

  // ── Helpers ────────────────────────────────────────────────────────────────
  BoxDecoration _boxDecoration(Color? borderColor) => BoxDecoration(
    borderRadius: BorderRadius.circular(8),
    color: Colors.white,
    border: borderColor != null
        ? Border.all(color: borderColor, width: 1.5)
        : null,
    boxShadow: const [
      BoxShadow(color: Color(0x1F000000), blurRadius: 3, offset: Offset(0, 1)),
    ],
  );

  InputDecoration _inputDecoration(String hint, IconData icone) =>
      InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: Color(0xFF4A5568), fontSize: 14),
        prefixIcon: Icon(icone, color: const Color(0xFF718096), size: 20),
        border: InputBorder.none,
        contentPadding: const EdgeInsets.symmetric(
          vertical: 12,
          horizontal: 15,
        ),
      );
}

// ── Widget: campo com mensagem de erro ─────────────────────────────────────
class _CampoComErro extends StatelessWidget {
  final Widget child;
  final String erro;
  const _CampoComErro({required this.child, required this.erro});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        child,
        if (erro.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 4, left: 4),
            child: Text(
              erro,
              style: const TextStyle(color: Color(0xFFE53E3E), fontSize: 11),
            ),
          ),
      ],
    );
  }
}

// ── Widget: indicador de força da senha ────────────────────────────────────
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
        ...List.generate(
          3,
          (i) => Expanded(
            child: Container(
              margin: EdgeInsets.only(right: i < 2 ? 4 : 0),
              height: 4,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(2),
                color: i < forca ? cores[forca] : const Color(0xFFE2E8F0),
              ),
            ),
          ),
        ),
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

// ── Widget: barra inferior ─────────────────────────────────────────────────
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
