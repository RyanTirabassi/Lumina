// lib/chat/historia_curtida.dart — V1
// Animação de curtida: coração explode com partículas

import 'dart:math';
import 'package:flutter/material.dart';

class BotaoCurtida extends StatefulWidget {
  final int count;
  const BotaoCurtida({super.key, required this.count});
  @override
  BotaoCurtidaState createState() => BotaoCurtidaState();
}

class BotaoCurtidaState extends State<BotaoCurtida> with TickerProviderStateMixin {
  bool _curtido = false;
  late int _count;

  late AnimationController _scaleCtrl;
  late AnimationController _particleCtrl;
  late Animation<double> _scaleAnim;

  @override
  void initState() {
    super.initState();
    _count = widget.count;

    _scaleCtrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 400));
    _particleCtrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 700));

    _scaleAnim = TweenSequence([
      TweenSequenceItem(tween: Tween(begin: 1.0, end: 1.5).chain(CurveTween(curve: Curves.easeOut)), weight: 40),
      TweenSequenceItem(tween: Tween(begin: 1.5, end: 0.9).chain(CurveTween(curve: Curves.easeIn)), weight: 30),
      TweenSequenceItem(tween: Tween(begin: 0.9, end: 1.0).chain(CurveTween(curve: Curves.elasticOut)), weight: 30),
    ]).animate(_scaleCtrl);
  }

  @override
  void dispose() {
    _scaleCtrl.dispose();
    _particleCtrl.dispose();
    super.dispose();
  }

  void _toggle() {
    setState(() {
      _curtido = !_curtido;
      _count += _curtido ? 1 : -1;
    });
    if (_curtido) {
      _scaleCtrl.forward(from: 0);
      _particleCtrl.forward(from: 0);
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _toggle,
      child: SizedBox(
        width: 60,
        child: Stack(
          alignment: Alignment.center,
          clipBehavior: Clip.none,
          children: [
            // Partículas
            if (_curtido)
              AnimatedBuilder(
                animation: _particleCtrl,
                builder: (_, __) => CustomPaint(
                  painter: _ParticlePainter(_particleCtrl.value),
                  size: const Size(60, 40),
                ),
              ),
            // Coração
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                AnimatedBuilder(
                  animation: _scaleAnim,
                  builder: (_, child) => Transform.scale(
                    scale: _curtido ? _scaleAnim.value : 1.0,
                    child: child,
                  ),
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 200),
                    child: Icon(
                      _curtido ? Icons.favorite : Icons.favorite_border,
                      key: ValueKey(_curtido),
                      size: 18,
                      color: _curtido ? const Color(0xFFE53E3E) : const Color(0xFF9A9A9A),
                    ),
                  ),
                ),
                const SizedBox(width: 4),
                AnimatedDefaultTextStyle(
                  duration: const Duration(milliseconds: 200),
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: _curtido ? FontWeight.w700 : FontWeight.w400,
                    color: _curtido ? const Color(0xFFE53E3E) : const Color(0xFF9A9A9A),
                  ),
                  child: Text('$_count'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _ParticlePainter extends CustomPainter {
  final double progress;
  _ParticlePainter(this.progress);

  static const _colors = [
    Color(0xFFE53E3E), Color(0xFFFF6B6B), Color(0xFFFFB347),
    Color(0xFFFF69B4), Color(0xFFFFD700), Color(0xFFFF4500),
  ];

  @override
  void paint(Canvas canvas, Size size) {
    if (progress < 0.1 || progress > 0.9) return;
    final rand = Random(42);
    final center = Offset(size.width / 2, size.height / 2);
    for (int i = 0; i < 8; i++) {
      final angle = (i / 8) * 2 * pi;
      final dist = progress * 28;
      final opacity = (1.0 - progress).clamp(0.0, 1.0);
      final paint = Paint()
        ..color = _colors[i % _colors.length].withValues(alpha: opacity)
        ..style = PaintingStyle.fill;
      final x = center.dx + cos(angle) * dist;
      final y = center.dy + sin(angle) * dist;
      final radius = (2.5 * (1 - progress)).clamp(0.5, 3.0);
      canvas.drawCircle(Offset(x, y), radius, paint);
    }
  }

  @override
  bool shouldRepaint(_ParticlePainter old) => old.progress != progress;
}