import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/responsive.dart';
import '../../data/portfolio_data.dart';
import '../../widgets/common/glass_card.dart';
import '../../widgets/common/scroll_reveal.dart';
import '../../widgets/common/section_container.dart';
import '../../widgets/common/tilt_card.dart';

class TechStackSection extends StatelessWidget {
  const TechStackSection({super.key});

  @override
  Widget build(BuildContext context) {
    return SectionContainer(
      accentAlignment: Alignment.bottomLeft,
      child: ScrollReveal(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SectionHeader(
              sectionNumber: '07',
              eyebrow: 'Toolbox',
              title: 'Tech Stack',
              subtitle: 'Technologies powering my development workflow',
            ),
            const SizedBox(height: 48),
            Wrap(
              alignment: WrapAlignment.start,
              spacing: 14,
              runSpacing: 14,
              children: techLogos.asMap().entries.map((entry) {
                return _TechLogoCard(logo: entry.value)
                    .animate(delay: (entry.key * 50).ms)
                    .fadeIn()
                    .scale(begin: const Offset(0.92, 0.92));
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}

class _TechLogoCard extends StatelessWidget {
  const _TechLogoCard({required this.logo});
  final TechLogo logo;

  @override
  Widget build(BuildContext context) {
    return TiltCard(
      scale: 1.04,
      child: GlassCard(
        elevated: true,
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
        borderRadius: 16,
        child: SizedBox(
          width: Responsive.isMobile(context) ? 96 : 108,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 44,
                height: 44,
                padding: const EdgeInsets.all(7),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.primary.withValues(alpha: 0.12),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: logo.assetPath != null
                    ? Image.asset(
                        logo.assetPath!,
                        fit: BoxFit.contain,
                        errorBuilder: (context, error, stack) => Text(
                          logo.icon ?? '⚙️',
                          style: const TextStyle(fontSize: 22),
                        ),
                      )
                    : Text(
                        logo.icon ?? '⚙️',
                        style: const TextStyle(fontSize: 22),
                      ),
              ),
              const SizedBox(height: 10),
              Text(
                logo.name,
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      fontSize: 12,
                    ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
