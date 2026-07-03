import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';

class GradientBorderBox extends StatelessWidget {
  const GradientBorderBox({
    super.key,
    required this.child,
    this.borderRadius = 20,
    this.padding = 2,
    this.colors,
  });

  final Widget child;
  final double borderRadius;
  final double padding;
  final List<Color>? colors;

  @override
  Widget build(BuildContext context) {
    final gradientColors = colors ??
        const [
          AppColors.primary,
          AppColors.secondary,
          AppColors.pink,
          AppColors.primary,
        ];

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(borderRadius),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: gradientColors,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.secondary.withValues(alpha: 0.15),
            blurRadius: 24,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      padding: EdgeInsets.all(padding),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(borderRadius - padding),
        child: child,
      ),
    );
  }
}

class FloatingBadge extends StatelessWidget {
  const FloatingBadge({
    super.key,
    required this.label,
    this.icon,
    this.color,
  });

  final String label;
  final IconData? icon;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final c = color ?? AppColors.primary;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(50),
        gradient: LinearGradient(
          colors: [
            c.withValues(alpha: 0.12),
            c.withValues(alpha: 0.04),
          ],
        ),
        border: Border.all(color: c.withValues(alpha: 0.25)),
        boxShadow: [
          BoxShadow(
            color: c.withValues(alpha: 0.1),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 14, color: c),
            const SizedBox(width: 6),
          ],
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: c,
              letterSpacing: 0.3,
            ),
          ),
        ],
      ),
    );
  }
}
