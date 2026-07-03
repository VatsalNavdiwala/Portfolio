import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/perf_config.dart';

class MouseGlowOverlay extends StatefulWidget {
  const MouseGlowOverlay({super.key, required this.child});

  final Widget child;

  @override
  State<MouseGlowOverlay> createState() => _MouseGlowOverlayState();
}

class _MouseGlowOverlayState extends State<MouseGlowOverlay> {
  Offset _position = Offset.zero;
  bool _visible = false;

  @override
  Widget build(BuildContext context) {
    if (!PerfConfig.enableMouseGlow) return widget.child;

    return Listener(
      onPointerHover: (event) {
        final box = context.findRenderObject() as RenderBox?;
        if (box == null) return;
        final local = box.globalToLocal(event.position);
        if ((_position - local).distance > 12) {
          setState(() {
            _position = local;
            _visible = true;
          });
        }
      },
      onPointerDown: (_) => setState(() => _visible = false),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          widget.child,
          if (_visible)
            Positioned(
              left: _position.dx - 150,
              top: _position.dy - 150,
              child: IgnorePointer(
                child: RepaintBoundary(
                  child: Container(
                    width: 300,
                    height: 300,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: RadialGradient(
                        colors: [
                          AppColors.primary.withValues(alpha: 0.12),
                          AppColors.secondary.withValues(alpha: 0.06),
                          Colors.transparent,
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
