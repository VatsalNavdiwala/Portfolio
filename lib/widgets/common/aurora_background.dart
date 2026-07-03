import 'dart:math';
import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/perf_config.dart';

class AuroraBackground extends StatefulWidget {
  const AuroraBackground({super.key, required this.child});

  final Widget child;

  @override
  State<AuroraBackground> createState() => _AuroraBackgroundState();
}

class _AuroraBackgroundState extends State<AuroraBackground>
    with SingleTickerProviderStateMixin {
  AnimationController? _controller;

  @override
  void initState() {
    super.initState();
    if (PerfConfig.enableAuroraAnimation) {
      _controller = AnimationController(
        vsync: this,
        duration: const Duration(seconds: 20),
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
        RepaintBoundary(
          child: PerfConfig.enableAuroraAnimation
              ? AnimatedBuilder(
                  animation: _controller!,
                  builder: (context, _) {
                    return CustomPaint(
                      painter: _AuroraPainter(_controller!.value),
                      size: Size.infinite,
                    );
                  },
                )
              : CustomPaint(
                  painter: _AuroraPainter(0),
                  size: Size.infinite,
                ),
        ),
        widget.child,
      ],
    );
  }
}

class _AuroraPainter extends CustomPainter {
  _AuroraPainter(this.t);
  final double t;

  @override
  void paint(Canvas canvas, Size size) {
    final blobs = [
      _Blob(
        color: AppColors.primary.withValues(alpha: 0.08),
        cx: size.width * (0.2 + 0.1 * sin(t * 2 * pi)),
        cy: size.height * (0.15 + 0.08 * cos(t * 2 * pi)),
        radius: size.width * 0.35,
      ),
      _Blob(
        color: AppColors.secondary.withValues(alpha: 0.06),
        cx: size.width * (0.75 + 0.1 * cos(t * 2 * pi + 1)),
        cy: size.height * (0.3 + 0.1 * sin(t * 2 * pi + 1)),
        radius: size.width * 0.3,
      ),
      _Blob(
        color: AppColors.pink.withValues(alpha: 0.05),
        cx: size.width * (0.5 + 0.15 * sin(t * 2 * pi + 2)),
        cy: size.height * (0.65 + 0.08 * cos(t * 2 * pi + 2)),
        radius: size.width * 0.4,
      ),
    ];

    for (final blob in blobs) {
      final paint = Paint()
        ..shader = RadialGradient(
          colors: [blob.color, blob.color.withValues(alpha: 0)],
        ).createShader(
          Rect.fromCircle(
            center: Offset(blob.cx, blob.cy),
            radius: blob.radius,
          ),
        );
      canvas.drawCircle(Offset(blob.cx, blob.cy), blob.radius, paint);
    }
  }

  @override
  bool shouldRepaint(covariant _AuroraPainter old) => old.t != t;
}

class _Blob {
  _Blob({
    required this.color,
    required this.cx,
    required this.cy,
    required this.radius,
  });
  final Color color;
  final double cx;
  final double cy;
  final double radius;
}
