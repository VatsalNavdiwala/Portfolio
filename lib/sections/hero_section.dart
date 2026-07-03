import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../core/constants/app_constants.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/responsive.dart';
import '../../data/portfolio_data.dart';
import '../../widgets/common/glow_button.dart';
import '../../widgets/common/gradient_border.dart';
import '../../widgets/common/marquee_strip.dart';
import '../../widgets/common/stat_card.dart';
import '../../widgets/common/tilt_card.dart';

class HeroSection extends StatefulWidget {
  const HeroSection({super.key, this.onViewProjects});

  final VoidCallback? onViewProjects;

  @override
  State<HeroSection> createState() => _HeroSectionState();
}

class _HeroSectionState extends State<HeroSection>
    with SingleTickerProviderStateMixin {
  late AnimationController _floatController;

  static const _marqueeItems = [
    'Flutter',
    'Firebase',
    'Dart',
    'Android',
    'iOS',
    'Python',
    'ML Kit',
    'REST APIs',
    'Git',
    'Figma',
  ];

  @override
  void initState() {
    super.initState();
    _floatController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 5),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _floatController.dispose();
    super.dispose();
  }

  Future<void> _launch(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);
    final size = MediaQuery.sizeOf(context);

    return Stack(
      clipBehavior: Clip.none,
      children: [
        Positioned(
          right: isMobile ? -40 : 40,
          top: isMobile ? 20 : 60,
          child: Opacity(
            opacity: 0.04,
            child: Text(
              'BUILD',
              style: TextStyle(
                fontSize: isMobile ? 120 : 200,
                fontWeight: FontWeight.w900,
                letterSpacing: -8,
                foreground: Paint()
                  ..shader = const LinearGradient(
                    colors: AppColors.prismGradient,
                  ).createShader(Rect.fromLTWH(0, 0, 400, 200)),
              ),
            ),
          ),
        ),
        Container(
          key: const ValueKey('hero'),
          constraints: BoxConstraints(minHeight: size.height * 0.88),
          padding: EdgeInsets.symmetric(
            horizontal: Responsive.horizontalPadding(context),
            vertical: isMobile ? 32 : 48,
          ),
          child: Center(
            child: ConstrainedBox(
              constraints: BoxConstraints(
                maxWidth: Responsive.maxContentWidth(context),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  isMobile
                      ? _buildMobile(context)
                      : _buildDesktop(context),
                  const SizedBox(height: 40),
                  MarqueeStrip(items: _marqueeItems),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildMobile(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Center(child: _buildProfileWithOrbit(context, 170)),
        const SizedBox(height: 36),
        _buildHeadline(context),
        const SizedBox(height: 28),
        _buildStats(context),
      ],
    );
  }

  Widget _buildDesktop(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(flex: 5, child: _buildHeadline(context)),
        const SizedBox(width: 48),
        Expanded(flex: 4, child: _buildProfileWithOrbit(context, 300)),
      ],
    );
  }

  Widget _buildHeadline(BuildContext context) {
    final isMobile = Responsive.isMobile(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        FloatingBadge(
          label: 'Available for work',
          icon: Icons.fiber_manual_record,
          color: AppColors.green,
        ).animate().fadeIn(delay: 150.ms).slideX(begin: -0.15),
        SizedBox(height: isMobile ? 24 : 32),
        Text(
          'CRAFTING',
          style: Theme.of(context).textTheme.displayMedium?.copyWith(
                foreground: Paint()
                  ..shader = LinearGradient(
                    colors: [
                      AppColors.textPrimary,
                      AppColors.textPrimary.withValues(alpha: 0.5),
                    ],
                  ).createShader(const Rect.fromLTWH(0, 0, 400, 60)),
              ),
        ).animate().fadeIn(delay: 200.ms).slideY(begin: 0.2),
        ShaderMask(
          shaderCallback: (bounds) => const LinearGradient(
            colors: AppColors.prismGradient,
          ).createShader(bounds),
          child: Text(
            'DIGITAL',
            style: Theme.of(context).textTheme.displayLarge?.copyWith(
                  color: Colors.white,
                  fontSize: isMobile ? 52 : 72,
                ),
          ),
        ).animate().fadeIn(delay: 300.ms).slideY(begin: 0.25),
        Text(
          'EXPERIENCES',
          style: Theme.of(context).textTheme.displayMedium?.copyWith(
                color: AppColors.textMuted.withValues(alpha: 0.6),
                fontWeight: FontWeight.w600,
              ),
        ).animate().fadeIn(delay: 400.ms).slideY(begin: 0.2),
        const SizedBox(height: 20),
        Text(
          AppConstants.shortName,
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                color: AppColors.textSecondary,
                fontWeight: FontWeight.w500,
              ),
        ).animate().fadeIn(delay: 500.ms),
        const SizedBox(height: 8),
        SizedBox(
          height: isMobile ? 52 : 40,
          child: AnimatedTextKit(
            animatedTexts: AppConstants.typingRoles
                .map(
                  (role) => TypewriterAnimatedText(
                    role,
                    textStyle: Theme.of(context).textTheme.titleLarge?.copyWith(
                          color: AppColors.primary,
                          fontWeight: FontWeight.w600,
                          fontSize: role.length > 28 ? 16 : 20,
                        ),
                    speed: const Duration(milliseconds: 65),
                  ),
                )
                .toList(),
            repeatForever: true,
            pause: const Duration(milliseconds: 2200),
          ),
        ),
        const SizedBox(height: 16),
        Text(
          AppConstants.subtitle,
          style: Theme.of(context).textTheme.bodyLarge,
          maxLines: 3,
        ).animate().fadeIn(delay: 600.ms),
        const SizedBox(height: 8),
        Row(
          children: [
            Icon(Icons.location_on_outlined,
                size: 15, color: AppColors.textMuted.withValues(alpha: 0.8)),
            const SizedBox(width: 4),
            Text(
              AppConstants.location,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColors.textMuted,
                  ),
            ),
          ],
        ).animate().fadeIn(delay: 650.ms),
        const SizedBox(height: 28),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            GlowButton(
              label: 'Hire Me',
              icon: Icons.rocket_launch_outlined,
              onPressed: () => _launch('mailto:${AppConstants.email}'),
            ),
            GlowButton(
              label: 'View Projects',
              outlined: true,
              icon: Icons.grid_view_rounded,
              onPressed: widget.onViewProjects ?? () {},
            ),
            if (!isMobile)
              GlowButton(
                label: 'Download CV',
                outlined: true,
                icon: Icons.download_outlined,
                color: AppColors.secondary,
                onPressed: () => _launch(AppConstants.resumeUrl),
              ),
          ],
        ).animate().fadeIn(delay: 700.ms).slideY(begin: 0.15),
        if (!isMobile) ...[
          const SizedBox(height: 40),
          _buildStats(context),
        ],
      ],
    );
  }

  Widget _buildProfileWithOrbit(BuildContext context, double size) {
    final compact = size <= 200;
    final orbitPadding = compact ? 68.0 : 100.0;
    final orbitRadius = size / 2 + (compact ? 34 : 56);

    return SizedBox(
      width: size + orbitPadding * 2,
      height: size + orbitPadding * 2,
      child: Stack(
        alignment: Alignment.center,
        clipBehavior: Clip.none,
        children: [
          AnimatedBuilder(
            animation: _floatController,
            builder: (context, _) {
              return Transform.rotate(
                angle: _floatController.value * pi * 0.04,
                child: Container(
                  width: orbitRadius * 2 + 32,
                  height: orbitRadius * 2 + 32,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: AppColors.primary.withValues(alpha: 0.15),
                      width: 1,
                    ),
                  ),
                ),
              );
            },
          ),
          Container(
            width: orbitRadius * 2,
            height: orbitRadius * 2,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [
                  AppColors.secondary.withValues(alpha: 0.2),
                  Colors.transparent,
                ],
              ),
            ),
          ),
          _buildProfileImage(size),
          ..._buildOrbitingLogos(size, compact: compact),
        ],
      ),
    );
  }

  List<Widget> _buildOrbitingLogos(double profileSize, {required bool compact}) {
    final radius = profileSize / 2 + (compact ? 32 : 52);

    return techLogos.asMap().entries.map((entry) {
      final index = entry.key;
      final angle = (2 * pi * index / techLogos.length) - pi / 2;

      return Transform.translate(
        offset: Offset(cos(angle) * radius, sin(angle) * radius),
        child: _floatingTechLogo(entry.value, phase: index.toDouble(), compact: compact),
      );
    }).toList();
  }

  Widget _floatingTechLogo(TechLogo logo, {required double phase, required bool compact}) {
    final iconSize = compact ? 24.0 : 30.0;
    final tileSize = compact ? 44.0 : 54.0;

    return AnimatedBuilder(
      animation: _floatController,
      builder: (context, child) {
        final offset = sin(_floatController.value * pi + phase) * (compact ? 4 : 7);
        return Transform.translate(offset: Offset(0, offset), child: child);
      },
      child: Container(
        width: tileSize,
        height: tileSize,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          color: Colors.white,
          border: Border.all(
            color: AppColors.primary.withValues(alpha: 0.35),
            width: 1.5,
          ),
          boxShadow: [
            BoxShadow(
              color: AppColors.primary.withValues(alpha: 0.25),
              blurRadius: 16,
              offset: const Offset(0, 4),
            ),
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.2),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        padding: const EdgeInsets.all(8),
        child: logo.assetPath != null
            ? Image.asset(
                logo.assetPath!,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) => Center(
                  child: Text(
                    logo.icon ?? '⚙️',
                    style: TextStyle(fontSize: iconSize),
                  ),
                ),
              )
            : Center(
                child: Text(
                  logo.icon ?? '⚙️',
                  style: TextStyle(fontSize: iconSize),
                ),
              ),
      ),
    );
  }

  Widget _buildProfileImage(double size) {
    return AnimatedBuilder(
      animation: _floatController,
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(0, sin(_floatController.value * pi) * 6),
          child: child,
        );
      },
      child: TiltCard(
        child: Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.surface.withValues(alpha: 0.85),
            border: Border.all(
              color: AppColors.glassBorder,
              width: 2,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.35),
                blurRadius: 24,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Stack(
            alignment: Alignment.center,
            children: [
              Container(
                width: size - 16,
                height: size - 16,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.surfaceLight.withValues(alpha: 0.6),
                  border: Border.all(
                    color: AppColors.primary.withValues(alpha: 0.12),
                  ),
                ),
                child: Center(
                  child: Text(
                    'VN',
                    style: TextStyle(
                      fontSize: size * 0.22,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textMuted.withValues(alpha: 0.55),
                      letterSpacing: 2,
                    ),
                  ),
                ),
              ),
              Positioned(
                bottom: size * 0.1,
                right: size * 0.1,
                child: Container(
                  width: 16,
                  height: 16,
                  decoration: BoxDecoration(
                    color: AppColors.green,
                    shape: BoxShape.circle,
                    border: Border.all(color: AppColors.background, width: 2),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    ).animate().fadeIn(duration: 900.ms).scale(
          begin: const Offset(0.9, 0.9),
          curve: Curves.easeOutCubic,
        );
  }

  Widget _buildStats(BuildContext context) {
    const accents = [
      AppColors.primary,
      AppColors.secondary,
      AppColors.pink,
      AppColors.accent,
      AppColors.green,
    ];
    final stats = AppConstants.heroStats;

    if (Responsive.isDesktop(context)) {
      return Row(
        children: List.generate(stats.length, (i) {
          final (value, label) = stats[i];
          return Expanded(
            child: Padding(
              padding: EdgeInsets.only(right: i < stats.length - 1 ? 10 : 0),
              child: StatCard(
                value: value,
                label: label,
                accentColor: accents[i],
                centered: true,
              ),
            ),
          );
        }),
      ).animate().fadeIn(delay: 800.ms);
    }

    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: stats.asMap().entries.map((entry) {
        final (value, label) = entry.value;
        return SizedBox(
          width: (MediaQuery.sizeOf(context).width -
                  Responsive.horizontalPadding(context) * 2 -
                  10) /
              2,
          child: StatCard(
            value: value,
            label: label,
            accentColor: accents[entry.key % accents.length],
            centered: true,
          ),
        ).animate(delay: (entry.key * 80).ms).fadeIn().slideY(begin: 0.2);
      }).toList(),
    );
  }
}
