// lib/screens/Psicologo/Auth/RedefinirSenhaPsi4.dart — V1
// Igual ao RedefinirSenha4 do paciente, mas:
//  - usa /api/psicologo/auth/verificar-codigo
//  - redireciona para TelaDeLoginPsicologo após sucesso

import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;
import '../TelaDeLoginPsicologo.dart';

class RedefinirSenhaPsi4 extends StatefulWidget {
  final String email;
  final String novaSenha;
  final String confirmarSenha;
  final String metodoEscolhido;

  const RedefinirSenhaPsi4({
    super.key,
    required this.email,
    required this.novaSenha,
    required this.confirmarSenha,
    required this.metodoEscolhido,
  });

  @override
  RedefinirSenhaPsi4State createState() => RedefinirSenhaPsi4State();
}

class RedefinirSenhaPsi4State extends State<RedefinirSenhaPsi4> {
  bool _carregando = false;
  bool _sucesso = false;

  static const _baseUrl =
      'https://lumina-api-production-26c8.up.railway.app/api/psicologo/auth';

  final List<TextEditingController> _controllers = List.generate(
    6,
    (_) => TextEditingController(),
  );
  final List<FocusNode> _focusNodes = List.generate(6, (_) => FocusNode());

  @override
  void dispose() {
    for (final c in _controllers) c.dispose();
    for (final f in _focusNodes) f.dispose();
    super.dispose();
  }

  String get _codigoCompleto => _controllers.map((c) => c.text).join();

  Future<void> _confirmarCodigo() async {
    final codigo = _codigoCompleto;
    if (codigo.length != 6) {
      _snackBar('Digite o código de 6 dígitos.', erro: true);
      return;
    }

    setState(() => _carregando = true);
    try {
      final response = await http.post(
        Uri.parse('$_baseUrl/verificar-codigo'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'email': widget.email,
          'codigo': codigo,
          'metodo': widget.metodoEscolhido,
        }),
      );
      if (!mounted) return;
      final dados = jsonDecode(response.body) as Map<String, dynamic>;

      if (dados['sucesso'] == true) {
        setState(() => _sucesso = true);
      } else {
        _snackBar(dados['mensagem'] ?? 'Código inválido.', erro: true);
        for (final c in _controllers) c.clear();
        _focusNodes[0].requestFocus();
      }
    } catch (_) {
      if (mounted) _snackBar('Erro ao conectar com o servidor.', erro: true);
    } finally {
      if (mounted) setState(() => _carregando = false);
    }
  }

  Future<void> _reenviarCodigo() async {
    setState(() => _carregando = true);
    try {
      final response = await http.post(
        Uri.parse('$_baseUrl/enviar-codigo'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'email': widget.email,
          'metodo': widget.metodoEscolhido,
        }),
      );
      if (!mounted) return;
      final dados = jsonDecode(response.body) as Map<String, dynamic>;
      _snackBar(
        dados['mensagem'] ?? 'Código reenviado.',
        erro: dados['sucesso'] != true,
      );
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

  Widget _caixasCodigo() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(6, (i) {
        return Row(
          children: [
            SizedBox(
              width: 42,
              height: 42,
              child: TextField(
                controller: _controllers[i],
                focusNode: _focusNodes[i],
                textAlign: TextAlign.center,
                keyboardType: TextInputType.number,
                maxLength: 1,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                decoration: InputDecoration(
                  counterText: '',
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(4),
                    borderSide: const BorderSide(
                      color: Colors.white,
                      width: 1.5,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(4),
                    borderSide: const BorderSide(color: Colors.white, width: 2),
                  ),
                  fillColor: Colors.white12,
                  filled: true,
                  contentPadding: EdgeInsets.zero,
                ),
                onChanged: (val) {
                  if (val.isNotEmpty && i < 5)
                    _focusNodes[i + 1].requestFocus();
                  if (i == 5 && val.isNotEmpty) _confirmarCodigo();
                },
              ),
            ),
            if (i < 5) const SizedBox(width: 14),
          ],
        );
      }),
    );
  }

  Widget _telaCodigo() {
    final isEmail = widget.metodoEscolhido == 'email';
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        RichText(
          textAlign: TextAlign.center,
          text: TextSpan(
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w800,
              color: Colors.black,
            ),
            children: [
              const TextSpan(
                text: 'Código de 6 dígitos foi\nenviado para o seu ',
              ),
              TextSpan(
                text: isEmail ? 'E-MAIL' : 'SMS',
                style: const TextStyle(color: Colors.white),
              ),
            ],
          ),
        ),
        const SizedBox(height: 46),
        _caixasCodigo(),
        const SizedBox(height: 46),
        InkWell(
          onTap: _carregando ? null : _confirmarCodigo,
          child: Container(
            width: 148,
            height: 43,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
            ),
            alignment: Alignment.center,
            child: _carregando
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Text(
                    'Confirmar',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
          ),
        ),
        const SizedBox(height: 16),
        TextButton(
          onPressed: _carregando ? null : _reenviarCodigo,
          child: const Text(
            'Reenviar código',
            style: TextStyle(
              color: Color(0xFF2D3748),
              fontSize: 14,
              decoration: TextDecoration.underline,
            ),
          ),
        ),
      ],
    );
  }

  Widget _telaSucesso() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Icon(Icons.check_circle_outline, color: Colors.white, size: 80),
        const SizedBox(height: 24),
        const Text(
          'Senha redefinida\ncom sucesso!',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 32),
        InkWell(
          onTap: () => Navigator.of(context).pushAndRemoveUntil(
            MaterialPageRoute(builder: (_) => const TelaDeLoginPsicologo()),
            (route) => false,
          ),
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              color: Colors.white,
            ),
            padding: const EdgeInsets.symmetric(horizontal: 39, vertical: 15),
            child: const Text(
              'Fazer Login',
              style: TextStyle(
                color: Colors.black,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ],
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
                          margin: const EdgeInsets.only(bottom: 46),
                          width: 150,
                          height: 151,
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
                        _sucesso ? _telaSucesso() : _telaCodigo(),
                      ],
                    ),
                  ),
                ),
              ),
              if (!_sucesso)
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
