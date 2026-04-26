// TelaDeComoEstaSeSentindo.dart — V1
// Tela exibida após TelaHome
// Layout fiel à imagem: logo topo, mascote com balão, emojis + slider

import 'package:flutter/material.dart';

class TelaDeComoEstaSeSentindo extends StatefulWidget {
  const TelaDeComoEstaSeSentindo({super.key});

  @override
  TelaDeComoEstaSeSentindoState createState() =>
      TelaDeComoEstaSeSentindoState();
}

class TelaDeComoEstaSeSentindoState
    extends State<TelaDeComoEstaSeSentindo> {
  double _humor = 2; // 0=Péssimo, 1=Mal, 2=Neutro, 3=Bem, 4=Ótimo

  static const _emojis = ['😠', '😕', '😐', '🙂', '😁'];
  static const _labels = ['Péssimo', 'Mal', 'Neutro', 'Bem', 'Ótimo'];

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final w = size.width;
    final h = size.height;

    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFB8CEEA), Color(0xFF7BAAD6)],
            stops: [0.0, 1.0],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // ── Área superior: logo + mascote + balão ──────────────────
              Expanded(
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    // Logo topo centro
                    Positioned(
                      top: h * 0.02,
                      child: Image.asset(
                        'assets/logo.png',
                        width: w * 0.18,
                        height: w * 0.18,
                        fit: BoxFit.contain,
                      ),
                    ),

                    // Mascote (nuvem/cloud character)
                    Positioned(
                      bottom: 0,
                      child: Image.network(
                        'https://storage.googleapis.com/tagjs-prod.appspot.com/v1/g1iehVKFu5/aovikqx7_expires_30_days.png',
                        width: w * 0.75,
                        height: h * 0.38,
                        fit: BoxFit.contain,
                      ),
                    ),

                    // Balão de fala
                    Positioned(
                      top: h * 0.14,
                      left: w * 0.08,
                      right: w * 0.08,
                      child: _Balao(
                        child: const Text(
                          'Como você está se\nsentindo hoje?',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 20,
                            fontWeight: FontWeight.w900,
                            height: 1.4,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // ── Card inferior: emojis + slider ────────────────────────
              Container(
                width: double.infinity,
                padding: const EdgeInsets.fromLTRB(24, 20, 24, 28),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(24),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Color(0x22000000),
                      blurRadius: 12,
                      offset: Offset(0, -4),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Emojis
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: List.generate(5, (i) {
                        final selecionado = i == _humor.round();
                        return GestureDetector(
                          onTap: () => setState(() => _humor = i.toDouble()),
                          child: Column(
                            children: [
                              AnimatedDefaultTextStyle(
                                duration: const Duration(milliseconds: 200),
                                style: TextStyle(
                                  fontSize: selecionado ? 38 : 30,
                                ),
                                child: Text(_emojis[i]),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                _labels[i],
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: selecionado
                                      ? FontWeight.bold
                                      : FontWeight.normal,
                                  color: selecionado
                                      ? const Color(0xFF2D3748)
                                      : const Color(0xFF718096),
                                ),
                              ),
                            ],
                          ),
                        );
                      }),
                    ),

                    const SizedBox(height: 16),

                    // Slider
                    SliderTheme(
                      data: SliderTheme.of(context).copyWith(
                        activeTrackColor: const Color(0xFF517DCE),
                        inactiveTrackColor: const Color(0xFFE2E8F0),
                        thumbColor: const Color(0xFF517DCE),
                        overlayColor: const Color(0x22517DCE),
                        trackHeight: 6,
                        thumbShape: const RoundSliderThumbShape(
                          enabledThumbRadius: 8,
                        ),
                      ),
                      child: Slider(
                        min: 0,
                        max: 4,
                        divisions: 4,
                        value: _humor,
                        onChanged: (v) => setState(() => _humor = v),
                      ),
                    ),

                    const SizedBox(height: 12),

                    // Botão Continuar
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {
                          // TODO: navegar para próxima tela
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF517DCE),
                          foregroundColor: Colors.white,
                          padding:
                              const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          elevation: 0,
                        ),
                        child: const Text(
                          'Continuar',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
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
    );
  }
}

// ── Widget: Balão de fala estilo comic ────────────────────────────────────────
class _Balao extends StatelessWidget {
  final Widget child;
  const _Balao({required this.child});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _BalaoPainter(),
      child: Container(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 28),
        child: child,
      ),
    );
  }
}

class _BalaoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;

    final borderPaint = Paint()
      ..color = Colors.black
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.5;

    final r = 16.0;
    final tailH = 28.0;
    final w = size.width;
    final h = size.height - tailH;

    // Corpo do balão
    final path = Path()
      ..moveTo(r, 0)
      ..lineTo(w - r, 0)
      ..arcToPoint(Offset(w, r),
          radius: Radius.circular(r), clockwise: true)
      ..lineTo(w, h - r)
      ..arcToPoint(Offset(w - r, h),
          radius: Radius.circular(r), clockwise: true)
      // rabinho (cauda) do balão — canto inferior esquerdo
      ..lineTo(w * 0.38, h)
      ..lineTo(w * 0.22, h + tailH)
      ..lineTo(w * 0.28, h)
      ..lineTo(r, h)
      ..arcToPoint(Offset(0, h - r),
          radius: Radius.circular(r), clockwise: true)
      ..lineTo(0, r)
      ..arcToPoint(Offset(r, 0),
          radius: Radius.circular(r), clockwise: true)
      ..close();

    canvas.drawPath(path, paint);
    canvas.drawPath(path, borderPaint);

    // Pontilhado decorativo (estilo comic)
    final dotPaint = Paint()
      ..color = const Color(0xFFCCCCCC)
      ..style = PaintingStyle.fill;

    for (var row = 0; row < 3; row++) {
      for (var col = 0; col < 3; col++) {
        canvas.drawCircle(
          Offset(w - 18 - col * 8.0, h - 14 - row * 8.0),
          2,
          dotPaint,
        );
      }
    }
  }

  @override
  bool shouldRepaint(_BalaoPainter oldDelegate) => false;
}