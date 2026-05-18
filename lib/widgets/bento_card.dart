import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../theme/app_colors.dart';

/// Glass bento card — frosted white pane with an optional per-app accent tint.
class BentoCard extends StatefulWidget {
  final Widget child;
  final double borderRadius;
  final VoidCallback? onTap;

  /// When provided, tints the card background with this color (soft pastel).
  final Color? accentColor;

  const BentoCard({
    super.key,
    required this.child,
    this.borderRadius = 22.0,
    this.onTap,
    this.accentColor,
  });

  @override
  State<BentoCard> createState() => _BentoCardState();
}

class _BentoCardState extends State<BentoCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _press;
  late Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _press = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 110),
      reverseDuration: const Duration(milliseconds: 300),
    );
    _scale = Tween<double>(begin: 1.0, end: 0.967).animate(
      CurvedAnimation(parent: _press, curve: Curves.easeOut),
    );
  }

  @override
  void dispose() {
    _press.dispose();
    super.dispose();
  }

  void _down(TapDownDetails _) {
    HapticFeedback.lightImpact();
    _press.forward();
  }

  void _up(TapUpDetails _) {
    _press.reverse();
    widget.onTap?.call();
  }

  void _cancel() => _press.reverse();

  @override
  Widget build(BuildContext context) {
    // Blend accent into frosted surface: 94% white + 6% accent tint
    final bg = widget.accentColor != null
        ? Color.lerp(Colors.white.withAlpha(225), widget.accentColor!, 0.06)!
        : Colors.white.withAlpha(215);

    return GestureDetector(
      onTapDown: _down,
      onTapUp: _up,
      onTapCancel: _cancel,
      child: AnimatedBuilder(
        animation: _press,
        builder: (_, child) => Transform.scale(
          scale: _scale.value,
          child: child,
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(widget.borderRadius),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 24, sigmaY: 24),
            child: Container(
              decoration: BoxDecoration(
                color: bg,
                borderRadius: BorderRadius.circular(widget.borderRadius),
                border: Border.all(
                  color: widget.accentColor != null
                      ? widget.accentColor!.withAlpha(25)
                      : AppColors.borderInner,
                  width: 1.0,
                ),
                boxShadow: [
                  BoxShadow(
                    color: (widget.accentColor ?? Colors.black).withAlpha(12),
                    blurRadius: 28,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: widget.child,
            ),
          ),
        ),
      ),
    );
  }
}
