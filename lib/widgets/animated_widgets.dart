import 'package:flutter/material.dart';

/// Simple subtle floating icon to replace the complex orbital one
class SimpleAnimatedIcon extends StatefulWidget {
  final IconData icon;
  final Color color;
  final double size;

  const SimpleAnimatedIcon({
    super.key,
    required this.icon,
    required this.color,
    this.size = 32,
  });

  @override
  State<SimpleAnimatedIcon> createState() => _SimpleAnimatedIconState();
}

class _SimpleAnimatedIconState extends State<SimpleAnimatedIcon>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _float;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat(reverse: true);

    _float = Tween<double>(begin: -2, end: 2).animate(
      CurvedAnimation(parent: _ctrl, curve: Curves.easeInOut),
    );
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
        return Transform.translate(
          offset: Offset(0, _float.value),
          child: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: widget.color.withAlpha(15),
              border: Border.all(
                color: widget.color.withAlpha(30),
                width: 1,
              ),
            ),
            child: Icon(
              widget.icon,
              color: widget.color,
              size: widget.size,
            ),
          ),
        );
      },
    );
  }
}

/// Simple Badge as per DESIGN.md "Chips/Badges"
class SimpleBadge extends StatelessWidget {
  final String text;
  final Color backgroundColor;
  final Color textColor;

  const SimpleBadge({
    super.key,
    required this.text,
    required this.backgroundColor,
    required this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(999), // Pill shape
      ),
      child: Text(
        text,
        style: TextStyle(
          color: textColor,
          fontSize: 12, // label-sm
          fontWeight: FontWeight.w600,
          letterSpacing: 0.05 * 12,
        ),
      ),
    );
  }
}

/// Minimal Indicator (replacing the wave)
class MinimalIndicator extends StatefulWidget {
  final Color color;
  const MinimalIndicator({super.key, required this.color});

  @override
  State<MinimalIndicator> createState() => _MinimalIndicatorState();
}

class _MinimalIndicatorState extends State<MinimalIndicator>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);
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
      builder: (ctx, _) => Container(
        width: 8,
        height: 8,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: widget.color.withAlpha((_ctrl.value * 150 + 105).toInt()),
          boxShadow: [
            BoxShadow(
              color: widget.color.withAlpha((_ctrl.value * 100).toInt()),
              blurRadius: 6,
              spreadRadius: 1,
            )
          ],
        ),
      ),
    );
  }
}
