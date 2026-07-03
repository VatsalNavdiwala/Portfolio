import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/perf_config.dart';

class MarqueeStrip extends StatefulWidget {
  const MarqueeStrip({
    super.key,
    required this.items,
    this.speed = 28,
  });

  final List<String> items;
  final double speed;

  @override
  State<MarqueeStrip> createState() => _MarqueeStripState();
}

class _MarqueeStripState extends State<MarqueeStrip>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: Duration(seconds: widget.items.length * 3),
    );
    if (PerfConfig.enableInfiniteShimmer) {
      _controller.repeat();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final doubled = [...widget.items, ...widget.items];

    return ClipRect(
      child: Container(
        height: 52,
        decoration: BoxDecoration(
          border: Border(
            top: BorderSide(color: AppColors.glassBorder),
            bottom: BorderSide(color: AppColors.glassBorder),
          ),
          gradient: LinearGradient(
            colors: [
              AppColors.surface.withValues(alpha: 0.6),
              AppColors.surfaceLight.withValues(alpha: 0.4),
            ],
          ),
        ),
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, _) {
            return OverflowBox(
              alignment: Alignment.centerLeft,
              maxWidth: double.infinity,
              child: Transform.translate(
                offset: Offset(-_controller.value * widget.items.length * 160, 0),
                child: Row(
                  children: doubled.map(_item).toList(),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _item(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 28),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 6,
            height: 6,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                colors: AppColors.prismGradient,
              ),
            ),
          ),
          const SizedBox(width: 14),
          ShaderMask(
            shaderCallback: (bounds) => const LinearGradient(
              colors: [AppColors.textPrimary, AppColors.primary],
            ).createShader(bounds),
            child: Text(
              text.toUpperCase(),
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                letterSpacing: 2.5,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
