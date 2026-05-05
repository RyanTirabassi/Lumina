// lib/screens/FinalizarPerfil.dart — V4 CREATIVE
// Design acolhedor para paciente — diferente do psicólogo:
//  • Header com gradiente suave Lumina + ondas decorativas
//  • Badge "PACIENTE" em verde-azulado
//  • Avatar com anel branco suave e brilho
//  • Card branco com cantos arredondados
//  • Botão degradê suave azul-claro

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

class FinalizarPerfilState extends State<FinalizarPerfil>
    with TickerProviderStateMixin {
  final TextEditingController _nomeController      = TextEditingController();
  final TextEditingController _sobrenomeController = TextEditingController();

  File? _foto;
  bool  _carregando = false;

  late AnimationController _pulseCtrl;
  late AnimationController _fadeCtrl;
  late Animation<double>   _pulseAnim;
  late Animation<double>   _fadeAnim;

  @override
  void initState() {
    super.initState();
    _pulseCtrl = AnimationController(vsync: this, duration: const Duration(seconds: 2))
      ..repeat(reverse: true);
    _pulseAnim = Tween<double>(begin: 1.0, end: 1.05).animate(
      CurvedAnimation(parent: _pulseCtrl, curve: Curves.easeInOut),
    );
    _fadeCtrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 700));
    _fadeAnim = CurvedAnimation(parent: _fadeCtrl, curve: Curves.easeOut);
    _fadeCtrl.forward();
  }

  @override
  void dispose() {
    _pulseCtrl.dispose();
    _fadeCtrl.dispose();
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
        await prefs.setString('lumina_token',   dados['token']);
        await prefs.setString('lumina_usuario', jsonEncode(dados['usuario']));
        if (_foto != null) await prefs.setString('lumina_foto', _foto!.path);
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
      if (mounted) Navigator.pushNamedAndRemoveUntil(context, '/home', (r) => false);
    }
  }

  void _snackBar(String msg, {required bool erro}) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(msg, style: const TextStyle(color: Colors.white)),
      backgroundColor: erro ? const Color(0xFFE53E3E) : const Color(0xFF38A169),
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      margin: const EdgeInsets.all(16),
    ));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFB8CEEA),
      body: FadeTransition(
        opacity: _fadeAnim,
        child: Column(
          children: [
            _buildHeader(),
            Expanded(
              child: Container(
                width: double.infinity,
                decoration: const BoxDecoration(
                  color: Color(0xFFF5F8FC),
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(32),
                    topRight: Radius.circular(32),
                  ),
                ),
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(24, 32, 24, 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Título seção
                      Row(
                        children: [
                          Container(
                            width: 4, height: 22,
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                colors: [Color(0xFF8AA3C2), Color(0xFFB8CEEA)],
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                              ),
                              borderRadius: BorderRadius.circular(2),
                            ),
                          ),
                          const SizedBox(width: 10),
                          const Text(
                            'Seus Dados',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w800,
                              color: Color(0xFF2D3748),
                              letterSpacing: 0.3,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 24),

                      _buildCampo(label: 'NOME', controller: _nomeController, hint: 'Ex: Ana'),
                      const SizedBox(height: 16),
                      _buildCampo(label: 'SOBRENOME', controller: _sobrenomeController, hint: 'Ex: Silva'),
                      const SizedBox(height: 16),
                      _buildCampoEmail(),

                      const SizedBox(height: 36),

                      // Botão Finalizar
                      GestureDetector(
                        onTap: _carregando ? null : _finalizar,
                        child: Container(
                          height: 62,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [Color(0xFF7A9EC4), Color(0xFFB8CEEA)],
                              begin: Alignment.centerLeft,
                              end: Alignment.centerRight,
                            ),
                            borderRadius: BorderRadius.circular(18),
                            boxShadow: [
                              BoxShadow(
                                color: const Color(0xFF8AA3C2).withOpacity(0.5),
                                blurRadius: 20,
                                offset: const Offset(0, 8),
                              ),
                            ],
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              if (_carregando)
                                const SizedBox(
                                  width: 22, height: 22,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2.5,
                                    valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                                  ),
                                )
                              else ...[
                                const Text(
                                  'Finalizar perfil',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 16,
                                    fontWeight: FontWeight.w700,
                                    letterSpacing: 0.5,
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Container(
                                  width: 32, height: 32,
                                  decoration: BoxDecoration(
                                    color: Colors.white.withOpacity(0.25),
                                    shape: BoxShape.circle,
                                  ),
                                  child: const Icon(Icons.arrow_forward_rounded, color: Colors.white, size: 18),
                                ),
                              ],
                            ],
                          ),
                        ),
                      ),

                      const SizedBox(height: 16),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ── Header com gradiente Lumina + ondas + avatar ────────────────────────────
  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFB8CEEA), Color(0xFF8AA3C2)],
        ),
      ),
      child: SafeArea(
        bottom: false,
        child: Stack(
          children: [
            // Bolhas decorativas suaves
            Positioned(top: -20, right: -20,
              child: _bolha(160, opacity: 0.12)),
            Positioned(top: 60, right: 30,
              child: _bolha(60, opacity: 0.08)),
            Positioned(bottom: 20, left: -30,
              child: _bolha(120, opacity: 0.1)),
            Positioned(top: 20, left: 40,
              child: _bolha(40, opacity: 0.09)),

            Padding(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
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
                            width: 34, height: 34,
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.3),
                              shape: BoxShape.circle,
                              border: Border.all(color: Colors.white.withOpacity(0.5)),
                            ),
                            child: const Icon(Icons.chevron_left, color: Colors.white, size: 22),
                          ),
                          const SizedBox(width: 8),
                          const Text(
                            'Voltar',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  // Badge PACIENTE
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 5),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.white.withOpacity(0.6)),
                      borderRadius: BorderRadius.circular(20),
                      color: Colors.white.withOpacity(0.2),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 5, height: 5,
                          decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                        ),
                        const SizedBox(width: 7),
                        const Text(
                          'PACIENTE',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 1.5,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 12),

                  const Text(
                    'Seu Perfil',
                    style: TextStyle(
                      color: Color(0xFF2D3748),
                      fontSize: 26,
                      fontWeight: FontWeight.w800,
                      letterSpacing: -0.3,
                    ),
                  ),

                  const SizedBox(height: 4),

                  Text(
                    'Quase lá! Complete seus dados',
                    style: TextStyle(color: Colors.white.withOpacity(0.75), fontSize: 13),
                  ),

                  const SizedBox(height: 24),

                  // Avatar pulsante
                  ScaleTransition(
                    scale: _pulseAnim,
                    child: Stack(
                      clipBehavior: Clip.none,
                      alignment: Alignment.center,
                      children: [
                        // Anel externo branco suave
                        Container(
                          width: 134, height: 134,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.white.withOpacity(0.35), width: 2),
                          ),
                        ),
                        // Avatar principal
                        GestureDetector(
                          onTap: _escolherFoto,
                          child: Container(
                            width: 116, height: 116,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(color: Colors.white, width: 3),
                              color: Colors.white.withOpacity(0.22),
                            ),
                            child: ClipOval(
                              child: _foto != null
                                  ? Image.file(_foto!, fit: BoxFit.cover)
                                  : Column(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Icon(Icons.person_rounded, size: 50, color: Colors.white.withOpacity(0.75)),
                                        const SizedBox(height: 2),
                                        Text(
                                          'Adicionar foto',
                                          style: TextStyle(color: Colors.white.withOpacity(0.55), fontSize: 9),
                                        ),
                                      ],
                                    ),
                            ),
                          ),
                        ),
                        // Botão câmera
                        Positioned(
                          bottom: 4, right: -4,
                          child: GestureDetector(
                            onTap: _escolherFoto,
                            child: Container(
                              width: 36, height: 36,
                              decoration: BoxDecoration(
                                color: const Color(0xFF517DCE),
                                shape: BoxShape.circle,
                                border: Border.all(color: Colors.white, width: 2.5),
                                boxShadow: [
                                  BoxShadow(
                                    color: const Color(0xFF517DCE).withOpacity(0.45),
                                    blurRadius: 10,
                                  ),
                                ],
                              ),
                              child: const Icon(Icons.camera_alt_rounded, color: Colors.white, size: 16),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _bolha(double size, {double opacity = 0.1}) {
    return Container(
      width: size, height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.white.withOpacity(opacity),
      ),
    );
  }

  Widget _buildCampo({
    required String label,
    required TextEditingController controller,
    String hint = '',
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(
          fontSize: 11, fontWeight: FontWeight.w800,
          color: Color(0xFF8A96B0), letterSpacing: 1.2,
        )),
        const SizedBox(height: 6),
        Container(
          height: 54,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF8AA3C2).withOpacity(0.12),
                blurRadius: 12, offset: const Offset(0, 4),
              ),
            ],
          ),
          child: TextField(
            controller: controller,
            style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: Color(0xFF2D3748)),
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: TextStyle(color: Colors.grey.shade400, fontSize: 14),
              border: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 17),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildCampoEmail() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('EMAIL', style: TextStyle(
          fontSize: 11, fontWeight: FontWeight.w800,
          color: Color(0xFF8A96B0), letterSpacing: 1.2,
        )),
        const SizedBox(height: 6),
        Container(
          height: 54,
          decoration: BoxDecoration(
            color: const Color(0xFFF0F4FA),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: const Color(0xFFDDE4EF)),
          ),
          child: Row(
            children: [
              const SizedBox(width: 16),
              Icon(Icons.lock_outline_rounded, size: 16, color: Colors.grey.shade400),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  widget.email,
                  style: TextStyle(fontSize: 14, color: Colors.grey.shade500, fontWeight: FontWeight.w500),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}