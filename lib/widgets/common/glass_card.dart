import 'dart:ui' show ImageFilter;
import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/perf_config.dart';

class GlassCard extends StatelessWidget {
  const GlassCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(24),
    this.borderRadius = 20,
    this.onTap,
    this.gradient,
    this.elevated = false,
  });

  final Widget child;
  final EdgeInsets padding;
  final double borderRadius;
  final VoidCallback? onTap;
  final Gradient? gradient;
  final bool elevated;

  @override
  Widget build(BuildContext context) {
    final boxDecoration = BoxDecoration(
      gradient: gradient ??
          LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              AppColors.surface.withValues(alpha: 0.9),
              AppColors.surfaceLight.withValues(alpha: 0.7),
            ],
          ),
      borderRadius: BorderRadius.circular(borderRadius),
      border: Border.all(
        color: elevated
            ? AppColors.primary.withValues(alpha: 0.2)
            : AppColors.glassBorder,
        width: 1,
      ),
      boxShadow: [
        BoxShadow(
          color: elevated
              ? AppColors.primary.withValues(alpha: 0.08)
              : AppColors.cardShadow.withValues(alpha: 0.4),
          blurRadius: elevated ? 32 : 20,
          offset: Offset(0, elevated ? 12 : 8),
        ),
      ],
    );

    Widget inner = DecoratedBox(
      decoration: boxDecoration,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(borderRadius),
          splashColor: AppColors.primary.withValues(alpha: 0.1),
          highlightColor: AppColors.primary.withValues(alpha: 0.05),
          child: Padding(padding: padding, child: child),
        ),
      ),
    );

    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: PerfConfig.enableBackdropBlur
          ? BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
              child: inner,
            )
          : inner,
    );
  }
}
