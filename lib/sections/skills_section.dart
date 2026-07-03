import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/responsive.dart';
import '../../data/portfolio_data.dart';
import '../../widgets/common/glass_card.dart';
import '../../widgets/common/scroll_reveal.dart';
import '../../widgets/common/tilt_card.dart';

class SkillsSection extends StatelessWidget {
  const SkillsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);
    final maxWidth = Responsive.maxContentWidth(context);
    final cardWidth = isMobile ? maxWidth : (maxWidth - 20) / 2;

    return Container(
      key: const ValueKey('skills'),
      padding: EdgeInsets.symmetric(
        horizontal: Responsive.horizontalPadding(context),
        vertical: 80,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: maxWidth),
          child: ScrollReveal(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SectionHeader(
                  sectionNumber: '03',
                  eyebrow: 'Expertise',
                  title: 'Skills',
                  subtitle: 'Technologies I work with daily',
                ),
                const SizedBox(height: 32),
                AnimationLimiter(
                  child: Wrap(
                    spacing: 20,
                    runSpacing: 20,
                    children: skillCategories.asMap().entries.map((entry) {
                      return AnimationConfiguration.staggeredList(
                        position: entry.key,
                        duration: const Duration(milliseconds: 500),
                        child: SlideAnimation(
                          verticalOffset: 24,
                          child: FadeInAnimation(
                            child: SizedBox(
                              width: cardWidth,
                              child: _SkillCard(category: entry.value),
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _SkillCard extends StatelessWidget {
  const _SkillCard({required this.category});
  final SkillCategory category;

  static const _icons = {
    'Programming': Icons.code,
    'State Management': Icons.account_tree_outlined,
    'Backend': Icons.cloud_outlined,
    'Payments': Icons.payment_outlined,
    'Tools': Icons.build_outlined,
    'AI': Icons.psychology_outlined,
  };

  static const _colors = {
    'Programming': AppColors.primary,
    'State Management': AppColors.secondary,
    'Backend': AppColors.accent,
    'Payments': AppColors.green,
    'Tools': AppColors.pink,
    'AI': AppColors.secondary,
  };

  @override
  Widget build(BuildContext context) {
    final color = _colors[category.title] ?? AppColors.primary;
    final icon = _icons[category.title] ?? Icons.star_outline;

    return TiltCard(
      child: GlassCard(
        padding: EdgeInsets.zero,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 3,
              decoration: BoxDecoration(
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(20),
                ),
                gradient: LinearGradient(
                  colors: [color, color.withValues(alpha: 0.4)],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          color: color.withValues(alpha: 0.12),
                        ),
                        child: Icon(icon, color: color, size: 20),
                      ),
                      const SizedBox(width: 10),
                      Text(
                        category.title,
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: category.skills.map((skill) {
                      return Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 11,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(50),
                          color: color.withValues(alpha: 0.08),
                          border: Border.all(
                            color: color.withValues(alpha: 0.2),
                          ),
                        ),
                        child: Text(
                          skill,
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                color: AppColors.textPrimary,
                                fontWeight: FontWeight.w500,
                                fontSize: 12,
                              ),
                        ),
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
