import 'package:flutter/material.dart';
import 'TelaDeLogin.dart';
import 'Psicologo/TelaDeLoginPsicologo.dart';

class PsiOuPac extends StatefulWidget {
  const PsiOuPac({super.key});

  @override
  PsiOuPacState createState() => PsiOuPacState();
}

class PsiOuPacState extends State<PsiOuPac> {
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final w = size.width;
    final h = size.height;
    final sx = w / 430;
    final sy = h / 945;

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
          child: Stack(
            children: [
              // Logo
              Positioned(
                left: 140 * sx,
                top: 45 * sy,
                child: Image.asset(
                  'assets/logo.png',
                  width: 150 * sx,
                  height: 130 * sy,
                  fit: BoxFit.contain,
                ),
              ),

              // LUMINA
              Positioned(
                left: 0,
                right: 0,
                top: 175 * sy,
                child: const Text(
                  "LUMINA",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Color(0xFFF7F9FC),
                    fontSize: 35,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 3,
                    shadows: [
                      Shadow(
                        color: Color(0x40000000),
                        offset: Offset(0, 4),
                        blurRadius: 4,
                      ),
                    ],
                  ),
                ),
              ),

              // Robô
              Positioned(
                left: 90 * sx,
                top: 362 * sy,
                child: Image.network(
                  "https://storage.googleapis.com/tagjs-prod.appspot.com/v1/g1iehVKFu5/aovikqx7_expires_30_days.png",
                  width: 361 * sx,
                  height: 300 * sy,
                  fit: BoxFit.contain,
                ),
              ),

              // Balão de fala
              Positioned(
                left: 8 * sx,
                top: 226 * sy,
                child: Transform.rotate(
                  angle: -6.99 * 3.14159 / 180,
                  child: Image.asset(
                    'assets/balao.png',
                    width: 226 * sx,
                    height: 229 * sy,
                    fit: BoxFit.contain,
                  ),
                ),
              ),

              // Texto do balão
              Positioned(
                left: 38 * sx,
                top: 265 * sy,
                width: 175 * sx,
                height: 140 * sy,
                child: const Center(
                  child: Text(
                    "Como você deseja realizar o login?",
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 18,
                      fontWeight: FontWeight.w900,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),

              // Botão Paciente
              Positioned(
                left: 50 * sx,
                top: 652 * sy,
                child: _BotaoLogin(
                  label: "Paciente",
                  width: 158 * sx,
                  height: 201 * sy,
                  imageUrl:
                      "https://storage.googleapis.com/tagjs-prod.appspot.com/v1/g1iehVKFu5/pasi69ch_expires_30_days.png",
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const TelaDeLogin(),
                      ),
                    );
                  },
                ),
              ),

              // Botão Psicólogo
              Positioned(
                left: 222 * sx,
                top: 652 * sy,
                child: _BotaoLogin(
                  label: "Psicólogo",
                  width: 158 * sx,
                  height: 201 * sy,
                  imageUrl:
                      "https://storage.googleapis.com/tagjs-prod.appspot.com/v1/g1iehVKFu5/k92iv6na_expires_30_days.png",
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const TelaDeLoginPsicologo(),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _BotaoLogin extends StatefulWidget {
  final String label;
  final String imageUrl;
  final VoidCallback onTap;
  final double width;
  final double height;

  const _BotaoLogin({
    required this.label,
    required this.imageUrl,
    required this.onTap,
    required this.width,
    required this.height,
  });

  @override
  State<_BotaoLogin> createState() => _BotaoLoginState();
}

class _BotaoLoginState extends State<_BotaoLogin> {
  bool _pressionado = false;
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final bool escurecer = _pressionado || _hover;

    return MouseRegion(
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: GestureDetector(
        onTapDown: (_) => setState(() => _pressionado = true),
        onTapUp: (_) {
          setState(() => _pressionado = false);
          widget.onTap();
        },
        onTapCancel: () => setState(() => _pressionado = false),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          width: widget.width,
          height: widget.height,
          decoration: BoxDecoration(
            color: escurecer
                ? const Color(0xFF3A5FA0)
                : const Color(0xFF517DCE),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: const Color(0x80000000), width: 1),
            boxShadow: const [
              BoxShadow(
                color: Color(0x40000000),
                blurRadius: 4,
                offset: Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.network(
                widget.imageUrl,
                width: widget.width * 0.63,
                height: widget.height * 0.5,
                fit: BoxFit.contain,
              ),
              const SizedBox(height: 8),
              Text(
                widget.label,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
