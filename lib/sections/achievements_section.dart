import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../core/constants/app_constants.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/responsive.dart';
import '../../widgets/common/scroll_reveal.dart';
import '../../widgets/common/section_container.dart';
import '../../widgets/common/stat_card.dart';

class AchievementsSection extends StatelessWidget {
  const AchievementsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final columns = Responsive.isMobile(context) ? 2 : 5;
    const accents = [
      AppColors.primary,
      AppColors.secondary,
      AppColors.accent,
      AppColors.green,
      AppColors.pink,
    ];

    return SectionContainer(
      accentAlignment: Alignment.center,
      child: ScrollReveal(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SectionHeader(
              sectionNumber: '05',
              eyebrow: 'Impact',
              title: 'Achievements',
              subtitle: 'Measurable results from production work',
            ),
            const SizedBox(height: 48),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: columns,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: Responsive.isMobile(context) ? 1.1 : 1.15,
              ),
              itemCount: AppConstants.achievementStats.length,
              itemBuilder: (context, index) {
                final (value, label) = AppConstants.achievementStats[index];
                return StatCard(
                  value: value,
                  label: label,
                  centered: true,
                  largeValue: true,
                  accentColor: accents[index % accents.length],
                ).animate(delay: (index * 100).ms).fadeIn().scale(
                      begin: const Offset(0.9, 0.9),
                      curve: Curves.easeOutBack,
                    );
              },
            ),
          ],
        ),
      ),
    );
  }
}
