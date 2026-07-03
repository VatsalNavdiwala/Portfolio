import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/responsive.dart';
import '../../data/portfolio_data.dart';
import '../../widgets/common/glass_card.dart';
import '../../widgets/common/gradient_border.dart';
import '../../widgets/common/scroll_reveal.dart';
import '../../widgets/common/section_container.dart';
import '../../widgets/common/tilt_card.dart';

class ProjectsSection extends StatelessWidget {
  const ProjectsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);

    return SectionContainer(
      sectionKey: const ValueKey('projects'),
      accentAlignment: Alignment.centerLeft,
      child: ScrollReveal(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SectionHeader(
              sectionNumber: '06',
              eyebrow: 'Work',
              title: 'Projects',
              subtitle: 'Featured apps & production case studies',
            ),
            const SizedBox(height: 48),
            if (isMobile)
              ...projects.asMap().entries.map(
                    (e) => Padding(
                      padding: const EdgeInsets.only(bottom: 20),
                      child: _ProjectCard(project: e.value),
                    ),
                  )
            else
              Column(
                children: [
                  _ProjectCard(
                    project: projects[0],
                    featured: true,
                  ),
                  const SizedBox(height: 24),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: _ProjectCard(project: projects[1]),
                      ),
                      const SizedBox(width: 24),
                      Expanded(
                        child: _ProjectCard(project: projects[2]),
                      ),
                    ],
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}

class _ProjectCard extends StatelessWidget {
  const _ProjectCard({
    required this.project,
    this.featured = false,
  });

  final ProjectItem project;
  final bool featured;

  @override
  Widget build(BuildContext context) {
    final gradientColors = project.gradient.map((c) => Color(c)).toList();
    final imageHeight = featured ? 220.0 : 160.0;

    final card = TiltCard(
      child: GradientBorderBox(
        borderRadius: 22,
        padding: 1.5,
        colors: gradientColors,
        child: GlassCard(
          elevated: true,
          padding: EdgeInsets.zero,
          borderRadius: 20,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: imageHeight,
                decoration: BoxDecoration(
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(20),
                  ),
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      gradientColors.first.withValues(alpha: 0.85),
                      gradientColors.last.withValues(alpha: 0.95),
                    ],
                  ),
                ),
                child: Stack(
                  children: [
                    Positioned(
                      right: -30,
                      top: -30,
                      child: Container(
                        width: 140,
                        height: 140,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white.withValues(alpha: 0.15),
                        ),
                      ),
                    ),
                    Positioned(
                      left: -20,
                      bottom: -20,
                      child: Container(
                        width: 100,
                        height: 100,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white.withValues(alpha: 0.08),
                        ),
                      ),
                    ),
                    Center(
                      child: Text(
                        project.icon,
                        style: TextStyle(fontSize: featured ? 80 : 64),
                      ),
                    ),
                    Positioned(
                      top: 14,
                      left: 14,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(50),
                          color: Colors.white.withValues(alpha: 0.92),
                        ),
                        child: Text(
                          featured ? '★ Featured Project' : 'Production App',
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: gradientColors.first,
                          ),
                        ),
                      ),
                    ),
                    if (featured)
                      Positioned(
                        bottom: 14,
                        right: 14,
                        child: FloatingBadge(
                          label: '${project.features.length} Features',
                          icon: Icons.bolt,
                          color: gradientColors.first,
                        ),
                      ),
                  ],
                ),
              ),
              Padding(
                padding: EdgeInsets.all(featured ? 24 : 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      project.title,
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontSize: featured ? 22 : 18,
                          ),
                    ),
                    SizedBox(height: featured ? 16 : 12),
                    Wrap(
                      spacing: 6,
                      runSpacing: 6,
                      children: project.features
                          .take(featured ? 6 : 4)
                          .map(
                            (f) => Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 5,
                              ),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8),
                                color: AppColors.surface,
                                border: Border.all(color: AppColors.glassBorder),
                              ),
                              child: Text(
                                f,
                                style: const TextStyle(
                                  fontSize: 11,
                                  color: AppColors.textSecondary,
                                ),
                              ),
                            ),
                          )
                          .toList(),
                    ),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 6,
                      runSpacing: 6,
                      children: project.technologies.map((tech) {
                        return Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(50),
                            gradient: LinearGradient(
                              colors: [
                                gradientColors.first.withValues(alpha: 0.15),
                                gradientColors.last.withValues(alpha: 0.08),
                              ],
                            ),
                          ),
                          child: Text(
                            tech,
                            style: TextStyle(
                              fontSize: 11,
                              color: gradientColors.first,
                              fontWeight: FontWeight.w600,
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
      ),
    );

    return featured
        ? card.animate().fadeIn().slideY(begin: 0.1)
        : card;
  }
}
