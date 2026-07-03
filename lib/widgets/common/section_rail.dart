import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/responsive.dart';

class SectionRail extends StatelessWidget {
  const SectionRail({
    super.key,
    required this.activeIndex,
    required this.onTap,
    required this.labels,
  });

  final int activeIndex;
  final void Function(int index) onTap;
  final List<String> labels;

  @override
  Widget build(BuildContext context) {
    if (!Responsive.isDesktop(context)) return const SizedBox.shrink();

    return Positioned(
      right: 28,
      top: MediaQuery.sizeOf(context).height * 0.35,
      child: Column(
        children: List.generate(labels.length, (i) {
          final active = i == activeIndex;
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: MouseRegion(
              cursor: SystemMouseCursors.click,
              child: GestureDetector(
                onTap: () => onTap(i),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (active) ...[
                      Text(
                        labels[i],
                        style: const TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                          color: AppColors.primary,
                          letterSpacing: 1,
                        ),
                      ),
                      const SizedBox(width: 8),
                    ],
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 250),
                      width: active ? 20 : 8,
                      height: 8,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(4),
                        gradient: active
                            ? const LinearGradient(
                                colors: AppColors.prismGradient,
                              )
                            : null,
                        color: active ? null : AppColors.glassBorder,
                        boxShadow: active
                            ? [
                                BoxShadow(
                                  color: AppColors.primary.withValues(alpha: 0.5),
                                  blurRadius: 12,
                                ),
                              ]
                            : null,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}
