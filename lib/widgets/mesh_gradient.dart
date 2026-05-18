import 'dart:math' as math;
import 'package:flutter/material.dart';

/// Slow, fluid mesh gradient painter for the app background.
/// Uses Deep Burgundy (#800020) and near-black orbs on a light canvas.
class BurgundiaMeshPainter extends CustomPainter {
  final double t; // 0.0 → 1.0

  BurgundiaMeshPainter({required this.t});

  @override
  void paint(Canvas canvas, Size size) {
    void drawOrb(double cx, double cy, double r, Color color) {
      final paint = Paint()
        ..shader = RadialGradient(
          colors: [color, color.withAlpha(0)],
          stops: const [0.0, 1.0],
        ).createShader(Rect.fromCircle(
          center: Offset(cx * size.width, cy * size.height),
          radius: r,
        ))
        ..blendMode = BlendMode.multiply; // Darkens light background subtly
      canvas.drawCircle(
        Offset(cx * size.width, cy * size.height),
        r,
        paint,
      );
    }

    // Orb 1 — top-left burgundy, slow drift
    final ox1 = 0.15 + 0.12 * math.sin(t * 2 * math.pi);
    final oy1 = 0.20 + 0.10 * math.cos(t * 2 * math.pi);
    drawOrb(ox1, oy1, size.width * 0.70, const Color(0x28800020));

    // Orb 2 — bottom-right warm burgundy, counter-drift
    final ox2 = 0.85 + 0.10 * math.cos(t * 2 * math.pi * 0.8);
    final oy2 = 0.75 + 0.12 * math.sin(t * 2 * math.pi * 0.8);
    drawOrb(ox2, oy2, size.width * 0.65, const Color(0x20AF2B3E));

    // Orb 3 — center dark charcoal, very subtle
    final ox3 = 0.50 + 0.15 * math.sin(t * 2 * math.pi * 0.6 + 1.2);
    final oy3 = 0.55 + 0.10 * math.cos(t * 2 * math.pi * 0.6 + 1.2);
    drawOrb(ox3, oy3, size.width * 0.55, const Color(0x121C1B1B));
  }

  @override
  bool shouldRepaint(BurgundiaMeshPainter old) => old.t != t;
}

class AnimatedMeshBackground extends StatefulWidget {
  final Widget child;

  const AnimatedMeshBackground({super.key, required this.child});

  @override
  State<AnimatedMeshBackground> createState() => _AnimatedMeshBackgroundState();
}

class _AnimatedMeshBackgroundState extends State<AnimatedMeshBackground>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 20), // Very slow, ambient
    )..repeat();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _ctrl,
      builder: (context, _) {
        return CustomPaint(
          painter: BurgundiaMeshPainter(t: _ctrl.value),
          child: widget.child,
        );
      },
    );
  }
}
