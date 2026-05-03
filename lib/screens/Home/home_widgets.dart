// lib/screens/Home/home_widgets.dart

import 'package:flutter/material.dart';

// ─── Cores ────────────────────────────────────────────────────────────────────
const teal      = Color(0xFF4ECDC4);
const tealLight = Color(0xFFDFFFFB);
const blue      = Color(0xFF4E79D1);
const muted     = Color(0xFF8A93C7);
const screenBg  = Color(0xFFF1F4F8);
const cardBorder = Color(0x33000000); // #000000 @ 20%

// ─── Helpers responsivos ──────────────────────────────────────────────────────
double rClamp(double w, double f, double mn, double mx) => (w * f).clamp(mn, mx);

BoxDecoration cardDecor(double w, {Color? borderColor, double bw = 0}) =>
    BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(rClamp(w, 0.078, 28, 36)),
      border: (borderColor != null && bw > 0)
          ? Border.all(color: borderColor, width: bw)
          : null,
      boxShadow: [
        BoxShadow(
          color: Colors.black.withValues(alpha: 0.12),
          blurRadius: 14,
          offset: const Offset(0, 6),
        ),
      ],
    );

// ─── Shell (container base dos cards) ────────────────────────────────────────
class CardShell extends StatelessWidget {
  final double? height;
  final Widget child;
  final Color? borderColor;
  final double borderWidth;
  const CardShell({
    super.key,
    this.height,
    required this.child,
    this.borderColor,
    this.borderWidth = 0,
  });

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.sizeOf(context).width;
    return Container(
      height: height,
      margin: const EdgeInsets.symmetric(horizontal: 18),
      padding: const EdgeInsets.fromLTRB(18, 12, 18, 16),
      decoration: cardDecor(w, borderColor: borderColor, bw: borderWidth),
      child: child,
    );
  }
}

// ─── Tag de seção ─────────────────────────────────────────────────────────────
class SectionTag extends StatelessWidget {
  final String texto;
  const SectionTag(this.texto, {super.key});

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
    decoration: BoxDecoration(color: tealLight, borderRadius: BorderRadius.circular(18)),
    child: Text(texto, style: const TextStyle(color: teal, fontSize: 13, fontWeight: FontWeight.w800, height: 1)),
  );
}

// ─── Item de navegação ────────────────────────────────────────────────────────
class NavItem extends StatelessWidget {
  final bool selected;
  final IconData icon, selectedIcon;
  final VoidCallback onTap;
  const NavItem(this.selected, this.icon, this.selectedIcon, this.onTap, {super.key});

  @override
  Widget build(BuildContext context) => Expanded(
    child: Center(
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          customBorder: const StadiumBorder(),
          child: SizedBox(
            width: 58, height: 58,
            child: Center(
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                curve: Curves.easeOut,
                width: selected ? 58 : 42, height: 30,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: selected ? const Color(0xFFCFF5F7) : Colors.transparent,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Icon(selected ? selectedIcon : icon, color: Colors.black, size: selected ? 23 : 22),
              ),
            ),
          ),
        ),
      ),
    ),
  );
}

// ─── Status item (Progresso) ──────────────────────────────────────────────────
class StatusItem extends StatelessWidget {
  final String img, label, valor;
  const StatusItem(this.img, this.label, this.valor, {super.key});

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.sizeOf(context).width;
    return Expanded(
      child: Container(
        height: double.infinity,
        margin: const EdgeInsets.symmetric(horizontal: 8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(rClamp(w, 0.07, 26, 34)),
          border: Border.all(color: cardBorder, width: 1.0),
          boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.14), blurRadius: 13, offset: const Offset(0, 7))],
        ),
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          Image.network(img, width: rClamp(w, 0.105, 40, 54), fit: BoxFit.contain),
          SizedBox(height: rClamp(w, 0.045, 16, 24)),
          Text(label, style: TextStyle(fontSize: rClamp(w, 0.03, 11.5, 14), height: 1)),
          SizedBox(height: rClamp(w, 0.02, 7, 10)),
          Text(valor, style: TextStyle(fontWeight: FontWeight.w800, fontSize: rClamp(w, 0.033, 12.5, 16), height: 1)),
        ]),
      ),
    );
  }
}

// ─── Mood tag (Relatos) ───────────────────────────────────────────────────────
class MoodTag extends StatelessWidget {
  final String texto;
  const MoodTag(this.texto, {super.key});

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 5),
    decoration: BoxDecoration(color: const Color(0xFFC8D9F2), borderRadius: BorderRadius.circular(16)),
    child: Text(texto, style: const TextStyle(color: blue, fontSize: 9.5, fontWeight: FontWeight.w600, height: 1)),
  );
}