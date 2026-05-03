// TelaDeComoEstaSeSentindo.dart — V5
// Figma: frame 430×945 — node 215:2420
// Card: X=15, Y=746, W=400, H=148 + botão, fill #FFFFFF, corner=20

import 'package:flutter/material.dart';

class TelaDeComoEstaSeSentindo extends StatefulWidget {
  const TelaDeComoEstaSeSentindo({super.key});

  @override
  TelaDeComoEstaSeSentindoState createState() =>
      TelaDeComoEstaSeSentindoState();
}

class TelaDeComoEstaSeSentindoState extends State<TelaDeComoEstaSeSentindo> {
  double _humor = 2;

  static const _emojis = ['😠', '😕', '😐', '🙂', '😁'];
  static const _labels = ['Péssimo', 'Mal', 'Neutro', 'Bem', 'Ótimo'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFB8CEEA), Color(0xFF4E7ACD)],
            stops: [0.67, 1.0],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // ── Área superior escalada sobre 430×746 ─────────────────────
              Expanded(
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final aW = constraints.maxWidth;
                    final aH = constraints.maxHeight;
                    final kW = aW / 430;
                    final kH = aH / 746;

                    return Stack(
                      clipBehavior: Clip.none,
                      children: [
                        // ── Logo (x=140, y=39, 150×150) ──────────────────
                        Positioned(
                          top: 39 * kH,
                          left: 140 * kW,
                          width: 150 * kW,
                          height: 150 * kH,
                          child: Image.asset(
                            'assets/logo.png',
                            fit: BoxFit.contain,
                          ),
                        ),

                        // ── Balão (x=119, y=167, 319×319) ────────────────
                        Positioned(
                          top: 167 * kH,
                          left: 119 * kW,
                          width: 319 * kW,
                          height: 319 * kH,
                          child: Stack(
                            children: [
                              Positioned.fill(
                                child: Image.asset(
                                  'assets/Balao-Sentimentos.png',
                                  fit: BoxFit.fill,
                                ),
                              ),
                              // Texto: Figma x=168,y=278 canvas → rel=49,111 | w=214
                              Positioned(
                                left: 49 * kW,
                                top: 111 * kH,
                                width: 214 * kW,
                                child: Text(
                                  'Como você está se\nsentindo hoje?',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontFamily: 'Inter',
                                    color: Colors.black,
                                    fontSize: 20 * kW,
                                    fontWeight: FontWeight.w900,
                                    height: 41.6 / 20,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),

                        // ── Nuvem (x=13, y=413, 408×271) ─────────────────
                        Positioned(
                          top: 413 * kH,
                          left: 13 * kW,
                          width: 408 * kW,
                          height: 271 * kH,
                          child: Image.asset(
                            'assets/Nuvem.png',
                            fit: BoxFit.contain,
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),

              // ── Card inferior — Figma X=15, W=400, corner 20, #FFFFFF ────
              Padding(
                padding: const EdgeInsets.fromLTRB(15, 0, 15, 14),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: const [
                      BoxShadow(
                        color: Color(0x25000000),
                        blurRadius: 16,
                        offset: Offset(0, -2),
                      ),
                    ],
                  ),
                  padding: const EdgeInsets.fromLTRB(18, 14, 18, 14),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // ── Emojis ──────────────────────────────────────────
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: List.generate(5, (i) {
                          final sel = i == _humor.round();
                          return GestureDetector(
                            onTap: () =>
                                setState(() => _humor = i.toDouble()),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                AnimatedDefaultTextStyle(
                                  duration:
                                      const Duration(milliseconds: 200),
                                  style: TextStyle(
                                    fontSize: sel ? 42 : 34,
                                  ),
                                  child: Text(_emojis[i]),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  _labels[i],
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: sel
                                        ? FontWeight.bold
                                        : FontWeight.normal,
                                    color: sel
                                        ? const Color(0xFF2D3748)
                                        : const Color(0xFF718096),
                                  ),
                                ),
                              ],
                            ),
                          );
                        }),
                      ),

                      // ── Slider ──────────────────────────────────────────
                      SliderTheme(
                        data: SliderTheme.of(context).copyWith(
                          activeTrackColor: const Color(0xFF3E5FA3),
                          inactiveTrackColor: const Color(0xFFD8E0F0),
                          thumbColor: const Color(0xFF3E5FA3),
                          overlayColor: const Color(0x223E5FA3),
                          trackHeight: 8,
                          thumbShape: const RoundSliderThumbShape(
                            enabledThumbRadius: 10,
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

                      const SizedBox(height: 10),

                      // ── Botão Continuar ──────────────────────────────────
                      SizedBox(
                        width: double.infinity,
                        height: 48,
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.pushReplacementNamed(context, '/home');
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF517DCE),
                            foregroundColor: Colors.white,
                            padding: EdgeInsets.zero,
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
              ),
            ],
          ),
        ),
      ),
    );
  }
}