import 'package:flutter/material.dart';
import '../../core/utils/perf_config.dart';

class TiltCard extends StatefulWidget {
  const TiltCard({
    super.key,
    required this.child,
    this.maxTilt = 0.08,
    this.scale = 1.02,
  });

  final Widget child;
  final double maxTilt;
  final double scale;

  @override
  State<TiltCard> createState() => _TiltCardState();
}

class _TiltCardState extends State<TiltCard> {
  Offset _offset = Offset.zero;
  bool _hovering = false;

  void _onHover(PointerEvent event, BoxConstraints constraints) {
    final local = event.localPosition;
    final cx = constraints.maxWidth / 2;
    final cy = constraints.maxHeight / 2;
    setState(() {
      _hovering = true;
      _offset = Offset(
        (local.dy - cy) / cy * widget.maxTilt,
        -(local.dx - cx) / cx * widget.maxTilt,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    if (!PerfConfig.enableTiltOnHover) return widget.child;

    return LayoutBuilder(
      builder: (context, constraints) {
        return MouseRegion(
          onHover: (e) => _onHover(e, constraints),
          onExit: (_) => setState(() {
            _hovering = false;
            _offset = Offset.zero;
          }),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            curve: Curves.easeOutCubic,
            transform: Matrix4.identity()
              ..setEntry(3, 2, 0.001)
              ..rotateX(_offset.dx)
              ..rotateY(_offset.dy)
              ..scaleByDouble(
                _hovering ? widget.scale : 1.0,
                _hovering ? widget.scale : 1.0,
                1.0,
                1.0,
              ),
            transformAlignment: Alignment.center,
            child: widget.child,
          ),
        );
      },
    );
  }
}

class GradientBorderCard extends StatelessWidget {
  const GradientBorderCard({
    super.key,
    required this.child,
    this.borderRadius = 20,
    this.colors,
    this.padding = 1.5,
  });

  final Widget child;
  final double borderRadius;
  final List<Color>? colors;
  final double padding;

  @override
  Widget build(BuildContext context) {
    final gradientColors = colors ??
        const [
          Color(0xFF54C5F8),
          Color(0xFF8B5CF6),
          Color(0xFFEC4899),
        ];

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(borderRadius),
        gradient: LinearGradient(colors: gradientColors),
      ),
      padding: EdgeInsets.all(padding),
      child: child,
    );
  }
}
