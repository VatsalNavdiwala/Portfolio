import 'dart:math';
import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/perf_config.dart';

class AdvancedBackground extends StatefulWidget {
  const AdvancedBackground({super.key, required this.child});

  final Widget child;

  @override
  State<AdvancedBackground> createState() => _AdvancedBackgroundState();
}

class _AdvancedBackgroundState extends State<AdvancedBackground>
    with SingleTickerProviderStateMixin {
  AnimationController? _controller;

  @override
  void initState() {
    super.initState();
    if (PerfConfig.enableAuroraAnimation) {
      _controller = AnimationController(
        vsync: this,
        duration: const Duration(seconds: 24),
      )..repeat();
    }
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        const ColoredBox(color: AppColors.background),
        if (_controller != null)
          AnimatedBuilder(
            animation: _controller!,
            builder: (context, _) => CustomPaint(
              painter: _PrismPainter(_controller!.value),
              size: Size.infinite,
            ),
          )
        else
          CustomPaint(
            painter: _PrismPainter(0),
            size: Size.infinite,
          ),
        widget.child,
      ],
    );
  }
}

class _PrismPainter extends CustomPainter {
  _PrismPainter(this.t);

  final double t;

  @override
  void paint(Canvas canvas, Size size) {
    _drawGrid(canvas, size);
    _drawOrbs(canvas, size);
    _drawVignette(canvas, size);
  }

  void _drawGrid(Canvas canvas, Size size) {
    const spacing = 48.0;
    final paint = Paint()
      ..color = Colors.white.withValues(alpha: 0.025)
      ..strokeWidth = 1;

    for (var x = 0.0; x < size.width; x += spacing) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }
    for (var y = 0.0; y < size.height; y += spacing) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }

    final accentPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          AppColors.primary.withValues(alpha: 0.04),
          Colors.transparent,
          AppColors.secondary.withValues(alpha: 0.03),
        ],
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height));
    canvas.drawRect(Rect.fromLTWH(0, 0, size.width, size.height), accentPaint);
  }

  void _drawOrbs(Canvas canvas, Size size) {
    final orbs = [
      (AppColors.primary, 0.18, Offset(size.width * 0.12, size.height * 0.2)),
      (AppColors.secondary, 0.16, Offset(size.width * 0.88, size.height * 0.15)),
      (AppColors.pink, 0.12, Offset(size.width * 0.75, size.height * 0.65)),
      (AppColors.accent, 0.1, Offset(size.width * 0.2, size.height * 0.75)),
    ];

    for (var i = 0; i < orbs.length; i++) {
      final (color, alpha, base) = orbs[i];
      final drift = sin(t * pi * 2 + i * 1.4) * 40;
      final center = Offset(base.dx + drift, base.dy + cos(t * pi * 2 + i) * 30);
      final radius = size.shortestSide * (0.28 + i * 0.04);

      final paint = Paint()
        ..shader = RadialGradient(
          colors: [
            color.withValues(alpha: alpha),
            color.withValues(alpha: alpha * 0.3),
            Colors.transparent,
          ],
          stops: const [0, 0.45, 1],
        ).createShader(Rect.fromCircle(center: center, radius: radius));

      canvas.drawCircle(center, radius, paint);
    }
  }

  void _drawVignette(Canvas canvas, Size size) {
    final paint = Paint()
      ..shader = RadialGradient(
        center: Alignment.center,
        radius: 0.85,
        colors: [
          Colors.transparent,
          AppColors.background.withValues(alpha: 0.55),
        ],
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height));
    canvas.drawRect(Rect.fromLTWH(0, 0, size.width, size.height), paint);
  }

  @override
  bool shouldRepaint(covariant _PrismPainter old) => old.t != t;
}
