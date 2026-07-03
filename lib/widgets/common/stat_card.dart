import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';
import 'glass_card.dart';
import 'scroll_reveal.dart';
import 'tilt_card.dart';

class StatCard extends StatelessWidget {
  const StatCard({
    super.key,
    required this.value,
    required this.label,
    this.width,
    this.accentColor,
    this.centered = false,
    this.largeValue = false,
  });

  final String value;
  final String label;
  final double? width;
  final Color? accentColor;
  final bool centered;
  final bool largeValue;

  @override
  Widget build(BuildContext context) {
    final color = accentColor ?? AppColors.primary;
    final align = centered ? CrossAxisAlignment.center : CrossAxisAlignment.start;

    return SizedBox(
      width: width,
      child: TiltCard(
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                  AppColors.primary.withValues(alpha: 0.35),
                  AppColors.glassBorder,
              ],
            ),
          ),
          padding: const EdgeInsets.all(1.2),
          child: GlassCard(
            padding: const EdgeInsets.all(18),
            borderRadius: 19,
            child: Column(
              crossAxisAlignment: align,
              children: [
                ShaderMask(
                  shaderCallback: (bounds) => LinearGradient(
                    colors: [color, AppColors.secondary],
                  ).createShader(bounds),
                  child: AnimatedCounter(
                    value: value,
                    suffix: '',
                    style: (largeValue
                            ? Theme.of(context).textTheme.displaySmall
                            : Theme.of(context).textTheme.headlineSmall)
                        ?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w800,
                          fontSize: largeValue ? 42 : null,
                          height: 1.1,
                        ),
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  label,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppColors.textMuted,
                        letterSpacing: 0.2,
                      ),
                  textAlign: centered ? TextAlign.center : TextAlign.start,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
