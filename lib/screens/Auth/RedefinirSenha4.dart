// lib/screens/Auth/RedefinirSenha4.dart — V1
// Tela de código OTP: 6 caixas individuais (Figma: Redefinir Senha 4 / 5)
// Recebe: email, novaSenha, confirmarSenha, metodoEscolhido

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../services/api_service.dart';
import '../TelaDeLogin.dart';

class RedefinirSenha4 extends StatefulWidget {
  final String email;
  final String novaSenha;
  final String confirmarSenha;
  final String metodoEscolhido; // 'email' ou 'sms'
  final String? numeroParcial;

  const RedefinirSenha4({
    super.key,
    required this.email,
    required this.novaSenha,
    required this.confirmarSenha,
    required this.metodoEscolhido,
    this.numeroParcial,
  });

  @override
  RedefinirSenha4State createState() => RedefinirSenha4State();
}

class RedefinirSenha4State extends State<RedefinirSenha4> {
  bool _carregando = false;
  bool _sucesso = false;

  // 6 controllers + focusNodes para cada caixa
  final List<TextEditingController> _controllers =
      List.generate(6, (_) => TextEditingController());
  final List<FocusNode> _focusNodes = List.generate(6, (_) => FocusNode());

  @override
  void dispose() {
    for (final c in _controllers) c.dispose();
    for (final f in _focusNodes) f.dispose();
    super.dispose();
  }

  String get _codigoCompleto =>
      _controllers.map((c) => c.text).join();

  // ── Verifica código ────────────────────────────────────────────────────────
  Future<void> _confirmarCodigo() async {
    final codigo = _codigoCompleto;

    if (codigo.length != 6) {
      _snackBar('Digite o código de 6 dígitos.', erro: true);
      return;
    }

    setState(() => _carregando = true);

    try {
      final resposta = await ApiService.verificarCodigo(
        widget.email,
        codigo,
        widget.metodoEscolhido,
      );

      if (!mounted) return;

      if (resposta['sucesso'] == true) {
        setState(() => _sucesso = true);
      } else {
        _snackBar(resposta['mensagem'] ?? 'Código inválido.', erro: true);
        for (final c in _controllers) c.clear();
        _focusNodes[0].requestFocus();
      }
    } catch (_) {
      if (!mounted) return;
      _snackBar('Erro ao conectar com o servidor.', erro: true);
    } finally {
      if (mounted) setState(() => _carregando = false);
    }
  }

  // ── Reenvia código ─────────────────────────────────────────────────────────
  Future<void> _reenviarCodigo() async {
    setState(() => _carregando = true);
    try {
      final resposta =
          await ApiService.enviarCodigo(widget.email, widget.metodoEscolhido);
      if (!mounted) return;
      _snackBar(
        resposta['mensagem'] ?? 'Código reenviado.',
        erro: resposta['sucesso'] != true,
      );
    } catch (_) {
      if (!mounted) return;
      _snackBar('Erro ao conectar com o servidor.', erro: true);
    } finally {
      if (mounted) setState(() => _carregando = false);
    }
  }

  void _snackBar(String msg, {required bool erro}) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(msg, style: const TextStyle(color: Colors.white)),
      backgroundColor:
          erro ? const Color(0xFFE53E3E) : const Color(0xFF38A169),
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      margin: const EdgeInsets.all(16),
    ));
  }

  // ── Dots da barra inferior ─────────────────────────────────────────────────
  Widget _dot({required double width, required Color color}) {
    return Container(
      width: width,
      height: 13,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(100),
        color: color,
      ),
    );
  }

  // ── 6 caixas de dígito (Figma: 32×32, borda branca, gap 30px) ─────────────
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
                    borderSide:
                        const BorderSide(color: Colors.white, width: 1.5),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(4),
                    borderSide:
                        const BorderSide(color: Colors.white, width: 2),
                  ),
                  fillColor: Colors.white12,
                  filled: true,
                  contentPadding: EdgeInsets.zero,
                ),
                onChanged: (val) {
                  if (val.isNotEmpty && i < 5) {
                    _focusNodes[i + 1].requestFocus();
                  }
                  // Confirma automaticamente ao preencher o último
                  if (i == 5 && val.isNotEmpty) {
                    _confirmarCodigo();
                  }
                },
              ),
            ),
            if (i < 5) const SizedBox(width: 14),
          ],
        );
      }),
    );
  }

  // ── Tela: digitar código ──────────────────────────────────────────────────
  Widget _telaCodigo() {
    final isEmail = widget.metodoEscolhido == 'email';
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Título com destaque (E-MAIL ou SMS)
        RichText(
          textAlign: TextAlign.center,
          text: TextSpan(
            style: const TextStyle(
                fontSize: 20, fontWeight: FontWeight.w800, color: Colors.black),
            children: [
              const TextSpan(text: 'Código de 6 dígitos foi\nenviado para o seu '),
              TextSpan(
                text: isEmail ? 'E-MAIL' : 'SMS',
                style: const TextStyle(color: Colors.white),
              ),
            ],
          ),
        ),

        const SizedBox(height: 46),

        // 6 caixas
        _caixasCodigo(),

        const SizedBox(height: 46),

        // Botão Confirmar (Figma: 148×43, branco, rounded 8)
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

        // Reenviar código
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

  // ── Tela: sucesso ─────────────────────────────────────────────────────────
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
              fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white),
        ),
        const SizedBox(height: 32),
        InkWell(
          onTap: () => Navigator.of(context).pushAndRemoveUntil(
            MaterialPageRoute(builder: (_) => const TelaDeLogin()),
            (route) => false,
          ),
          child: Container(
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8), color: Colors.white),
            padding:
                const EdgeInsets.symmetric(horizontal: 39, vertical: 15),
            child: const Text(
              'Fazer Login',
              style: TextStyle(
                  color: Colors.black,
                  fontSize: 16,
                  fontWeight: FontWeight.bold),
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
              // ── Conteúdo principal ─────────────────────────────────────────
              Expanded(
                child: SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.only(top: 80),
                    child: Column(
                      children: [
                        // Logo
                        Container(
                          margin: const EdgeInsets.only(bottom: 46),
                          width: 150,
                          height: 151,
                          child: Image.network(
                            'https://storage.googleapis.com/tagjs-prod.appspot.com/v1/gHgnVxyjGG/9v1kxwcs_expires_30_days.png',
                            fit: BoxFit.fill,
                          ),
                        ),

                        // Lumina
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

                        // Fase ativa
                        _sucesso ? _telaSucesso() : _telaCodigo(),
                      ],
                    ),
                  ),
                ),
              ),

              // ── Barra inferior (oculta no sucesso) ─────────────────────────
              if (!_sucesso)
                Container(
                  color: Colors.white,
                  padding: const EdgeInsets.symmetric(
                      horizontal: 29, vertical: 20),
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
                              color: Color.fromARGB(255, 15, 15, 15),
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