import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:visibility_detector/visibility_detector.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/responsive.dart';

class ScrollReveal extends StatefulWidget {
  const ScrollReveal({
    super.key,
    required this.child,
    this.delay = Duration.zero,
    this.offsetY = 40,
  });

  final Widget child;
  final Duration delay;
  final double offsetY;

  @override
  State<ScrollReveal> createState() => _ScrollRevealState();
}

class _ScrollRevealState extends State<ScrollReveal> {
  bool _visible = false;

  @override
  Widget build(BuildContext context) {
    return VisibilityDetector(
      key: Key('reveal_${widget.hashCode}'),
      onVisibilityChanged: (info) {
        if (info.visibleFraction > 0.12 && !_visible) {
          setState(() => _visible = true);
        }
      },
      child: AnimatedOpacity(
        opacity: _visible ? 1 : 0,
        duration: 800.ms,
        curve: Curves.easeOutCubic,
        child: AnimatedSlide(
          offset: _visible ? Offset.zero : Offset(0, widget.offsetY / 100),
          duration: 800.ms,
          curve: Curves.easeOutCubic,
          child: widget.child,
        ),
      ),
    );
  }
}

class SectionHeader extends StatelessWidget {
  const SectionHeader({
    super.key,
    required this.title,
    this.subtitle,
    this.eyebrow,
    this.sectionNumber,
    this.centered = false,
  });

  final String title;
  final String? subtitle;
  final String? eyebrow;
  final String? sectionNumber;
  final bool centered;

  @override
  Widget build(BuildContext context) {
    final align = centered ? CrossAxisAlignment.center : CrossAxisAlignment.start;
    final textAlign = centered ? TextAlign.center : TextAlign.start;

    return Stack(
      clipBehavior: Clip.none,
      children: [
        if (sectionNumber != null)
          Positioned(
            right: centered ? null : -8,
            left: centered ? 0 : null,
            top: -48,
            child: Text(
              sectionNumber!,
              style: TextStyle(
                fontSize: Responsive.isMobile(context) ? 88 : 140,
                fontWeight: FontWeight.w800,
                height: 0.85,
                letterSpacing: -4,
                foreground: Paint()
                  ..shader = LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      AppColors.primary.withValues(alpha: 0.12),
                      AppColors.secondary.withValues(alpha: 0.04),
                      Colors.transparent,
                    ],
                  ).createShader(const Rect.fromLTWH(0, 0, 200, 140)),
              ),
            ),
          ),
        Column(
          crossAxisAlignment: align,
          children: [
            Row(
              mainAxisAlignment:
                  centered ? MainAxisAlignment.center : MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                if (!centered)
                  Container(
                    width: 3,
                    height: 48,
                    margin: const EdgeInsets.only(right: 20),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(2),
                      gradient: const LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: AppColors.prismGradient,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.primary.withValues(alpha: 0.4),
                          blurRadius: 12,
                        ),
                      ],
                    ),
                  ),
                Flexible(
                  child: Column(
                    crossAxisAlignment: align,
                    children: [
                      if (eyebrow != null)
                        Text(
                          eyebrow!.toUpperCase(),
                          style: Theme.of(context).textTheme.labelLarge?.copyWith(
                                fontSize: 11,
                                letterSpacing: 3,
                                color: AppColors.primary,
                              ),
                        ),
                      if (eyebrow != null) const SizedBox(height: 8),
                      ShaderMask(
                        shaderCallback: (bounds) => const LinearGradient(
                          colors: [
                            AppColors.textPrimary,
                            AppColors.primary,
                            AppColors.secondary,
                          ],
                        ).createShader(bounds),
                        child: Text(
                          title,
                          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                                color: Colors.white,
                                letterSpacing: -0.5,
                              ),
                          textAlign: textAlign,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            if (subtitle != null) ...[
              SizedBox(height: centered ? 12 : 16),
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 560),
                child: Text(
                  subtitle!,
                  style: Theme.of(context).textTheme.bodyLarge,
                  textAlign: textAlign,
                ),
              ),
            ],
            const SizedBox(height: 24),
            if (centered)
              Container(
                width: 80,
                height: 2,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(1),
                  gradient: const LinearGradient(
                    colors: AppColors.prismGradient,
                  ),
                ),
              ),
          ],
        ),
      ],
    );
  }
}

class AnimatedCounter extends StatefulWidget {
  const AnimatedCounter({
    super.key,
    required this.value,
    required this.suffix,
    this.style,
  });

  final String value;
  final String suffix;
  final TextStyle? style;

  @override
  State<AnimatedCounter> createState() => _AnimatedCounterState();
}

class _AnimatedCounterState extends State<AnimatedCounter>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;
  double _target = 0;

  @override
  void initState() {
    super.initState();
    _target = _parseValue(widget.value);
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2000),
    );
    _animation = Tween<double>(begin: 0, end: _target).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic),
    );
  }

  double _parseValue(String v) {
    final cleaned = v.replaceAll(RegExp(r'[^0-9.]'), '');
    return double.tryParse(cleaned) ?? 0;
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _startIfVisible(bool visible) {
    if (visible && !_controller.isAnimating && _controller.value == 0) {
      _controller.forward();
    }
  }

  @override
  Widget build(BuildContext context) {
    final isPercent = widget.value.contains('%');
    final hasPlus = widget.value.contains('+');

    return VisibilityDetector(
      key: Key('counter_${widget.value}'),
      onVisibilityChanged: (info) => _startIfVisible(info.visibleFraction > 0.3),
      child: AnimatedBuilder(
        animation: _animation,
        builder: (context, _) {
          final display = _animation.value;
          final formatted = display == display.roundToDouble()
              ? display.toInt().toString()
              : display.toStringAsFixed(1);
          return Text(
            '$formatted${hasPlus ? '+' : ''}${isPercent ? '%' : ''}',
            style: widget.style,
          );
        },
      ),
    );
  }
}
