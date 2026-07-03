import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../core/utils/responsive.dart';
import '../../data/portfolio_data.dart';
import '../../widgets/common/glass_card.dart';
import '../../widgets/common/scroll_reveal.dart';
import '../../widgets/common/tilt_card.dart';

class AcademicProjectsSection extends StatelessWidget {
  const AcademicProjectsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: Responsive.horizontalPadding(context),
        vertical: 80,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxWidth: Responsive.maxContentWidth(context),
          ),
          child: ScrollReveal(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SectionHeader(
                  sectionNumber: '09',
                  eyebrow: 'Research',
                  title: 'Academic Projects',
                  subtitle: 'Research & university capstone work',
                ),
                const SizedBox(height: 48),
                ...academicProjects.asMap().entries.map((entry) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 24),
                    child: _AcademicProjectCard(project: entry.value)
                        .animate(delay: (entry.key * 150).ms)
                        .fadeIn()
                        .slideY(begin: 0.15),
                  );
                }),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _AcademicProjectCard extends StatelessWidget {
  const _AcademicProjectCard({required this.project});
  final AcademicProjectItem project;

  @override
  Widget build(BuildContext context) {
    final gradientColors =
        project.gradient.map((c) => Color(c)).toList();
    final isMobile = Responsive.isMobile(context);

    return TiltCard(
      child: GlassCard(
        padding: EdgeInsets.zero,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(20),
                ),
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    gradientColors.first.withValues(alpha: 0.25),
                    gradientColors.last.withValues(alpha: 0.1),
                  ],
                ),
              ),
              child: isMobile
                  ? Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildHeader(context, gradientColors),
                      ],
                    )
                  : Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(child: _buildHeader(context, gradientColors)),
                        Text(
                          project.icon,
                          style: const TextStyle(fontSize: 56),
                        ),
                      ],
                    ),
            ),
            Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    project.description,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          height: 1.7,
                        ),
                  ),
                  const SizedBox(height: 20),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: project.technologies.map((tech) {
                      return Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(50),
                          border: Border.all(
                            color: gradientColors.first.withValues(alpha: 0.4),
                          ),
                          color: gradientColors.first.withValues(alpha: 0.08),
                        ),
                        child: Text(
                          tech,
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: gradientColors.first,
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

  Widget _buildHeader(BuildContext context, List<Color> gradientColors) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(50),
            color: gradientColors.first.withValues(alpha: 0.15),
          ),
          child: Text(
            project.degree,
            style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  fontSize: 12,
                  color: gradientColors.first,
                ),
          ),
        ),
        const SizedBox(height: 12),
        Text(
          project.title,
          style: Theme.of(context).textTheme.titleLarge,
        ),
        if (Responsive.isMobile(context)) ...[
          const SizedBox(height: 12),
          Text(project.icon, style: const TextStyle(fontSize: 40)),
        ],
      ],
    );
  }
}
