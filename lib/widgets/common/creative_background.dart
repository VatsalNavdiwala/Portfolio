import 'dart:math';
import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/perf_config.dart';

class CreativeBackground extends StatefulWidget {
  const CreativeBackground({super.key, required this.child});

  final Widget child;

  @override
  State<CreativeBackground> createState() => _CreativeBackgroundState();
}

class _CreativeBackgroundState extends State<CreativeBackground>
    with SingleTickerProviderStateMixin {
  AnimationController? _controller;

  @override
  void initState() {
    super.initState();
    if (PerfConfig.enableAuroraAnimation) {
      _controller = AnimationController(
        vsync: this,
        duration: const Duration(seconds: 18),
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
              painter: _MeshPainter(_controller!.value),
              size: Size.infinite,
            ),
          )
        else
          CustomPaint(
            painter: _MeshPainter(0),
            size: Size.infinite,
          ),
        CustomPaint(
          painter: _DotGridPainter(),
          size: Size.infinite,
        ),
        widget.child,
      ],
    );
  }
}

class _MeshPainter extends CustomPainter {
  _MeshPainter(this.t);
  final double t;

  @override
  void paint(Canvas canvas, Size size) {
    final blobs = [
      (AppColors.primary, 0.18, 0.12),
      (AppColors.secondary, 0.82, 0.08),
      (AppColors.pink, 0.55, 0.75),
      (AppColors.accent, 0.1, 0.65),
      (AppColors.green, 0.9, 0.55),
    ];

    for (var i = 0; i < blobs.length; i++) {
      final (color, bx, by) = blobs[i];
      final drift = sin(t * 2 * pi + i) * 0.04;
      final cx = size.width * (bx + drift);
      final cy = size.height * (by + cos(t * 2 * pi + i) * 0.03);
      final radius = size.width * (0.22 + i * 0.02);

      final paint = Paint()
        ..shader = RadialGradient(
          colors: [
            color.withValues(alpha: 0.14),
            color.withValues(alpha: 0.04),
            Colors.transparent,
          ],
          stops: const [0.0, 0.45, 1.0],
        ).createShader(Rect.fromCircle(center: Offset(cx, cy), radius: radius));

      canvas.drawCircle(Offset(cx, cy), radius, paint);
    }
  }

  @override
  bool shouldRepaint(covariant _MeshPainter old) => old.t != t;
}

class _DotGridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    const spacing = 32.0;
    final paint = Paint()
      ..color = AppColors.textMuted.withValues(alpha: 0.12)
      ..style = PaintingStyle.fill;

    for (double x = 0; x < size.width; x += spacing) {
      for (double y = 0; y < size.height; y += spacing) {
        canvas.drawCircle(Offset(x, y), 1, paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
