import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../core/theme/app_theme.dart';

class GlowButton extends StatefulWidget {
  const GlowButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.outlined = false,
    this.color,
  });

  final String label;
  final VoidCallback onPressed;
  final IconData? icon;
  final bool outlined;
  final Color? color;

  @override
  State<GlowButton> createState() => _GlowButtonState();
}

class _GlowButtonState extends State<GlowButton> {
  bool _hovering = false;
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final color = widget.color ?? AppColors.primary;

    return MouseRegion(
      onEnter: (_) => setState(() => _hovering = true),
      onExit: (_) => setState(() => _hovering = false),
      child: GestureDetector(
        onTapDown: (_) => setState(() => _pressed = true),
        onTapUp: (_) {
          setState(() => _pressed = false);
          widget.onPressed();
        },
        onTapCancel: () => setState(() => _pressed = false),
        child: AnimatedContainer(
          duration: 200.ms,
          padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(50),
            gradient: widget.outlined
                ? null
                : LinearGradient(
                    colors: [color, color.withValues(alpha: 0.7)],
                  ),
            border: widget.outlined
                ? Border.all(
                    color: _hovering ? color : AppColors.glassBorder,
                    width: 1.5,
                  )
                : null,
            boxShadow: _hovering
                ? [
                    BoxShadow(
                      color: color.withValues(alpha: widget.outlined ? 0.2 : 0.4),
                      blurRadius: widget.outlined ? 16 : 24,
                      spreadRadius: widget.outlined ? 0 : 2,
                    ),
                  ]
                : null,
          ),
          transform: Matrix4.identity()
            ..scaleByDouble(
              _pressed ? 0.96 : 1.0,
              _pressed ? 0.96 : 1.0,
              1.0,
              1.0,
            ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (widget.icon != null) ...[
                Icon(
                  widget.icon,
                  size: 18,
                  color: widget.outlined ? color : Colors.white,
                ),
                const SizedBox(width: 8),
              ],
              Text(
                widget.label,
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                  color: widget.outlined ? color : Colors.white,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class NavBar extends StatelessWidget {
  const NavBar({
    super.key,
    required this.onNavTap,
  });

  final void Function(String section) onNavTap;

  static const _items = [
    ('Home', 'hero'),
    ('About', 'about'),
    ('Skills', 'skills'),
    ('Experience', 'experience'),
    ('Projects', 'projects'),
    ('Contact', 'contact'),
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 12, 24, 0),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 900),
            child: _FloatingNavShell(
              child: Row(
                children: [
                  const _NavBrand(fontSize: 18),
                  const Spacer(),
                  ..._items.map(
                    (item) => _NavLink(
                      label: item.$1,
                      onTap: () => onNavTap(item.$2),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class MobileNavBar extends StatelessWidget {
  const MobileNavBar({
    super.key,
    required this.onNavTap,
  });

  final void Function(String section) onNavTap;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 10, 16, 0),
        child: _FloatingNavShell(
          child: Row(
            children: [
              const _NavBrand(fontSize: 16),
              const Spacer(),
              PopupMenuButton<String>(
                icon: const Icon(Icons.menu_rounded, color: AppColors.textPrimary),
                color: AppColors.surface,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                  side: const BorderSide(color: AppColors.glassBorder),
                ),
                onSelected: onNavTap,
                itemBuilder: (context) => NavBar._items
                    .map(
                      (item) => PopupMenuItem(
                        value: item.$2,
                        child: Text(item.$1),
                      ),
                    )
                    .toList(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FloatingNavShell extends StatelessWidget {
  const _FloatingNavShell({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 56,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(50),
        color: AppColors.surface.withValues(alpha: 0.75),
        border: Border.all(color: AppColors.glassBorder),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha: 0.06),
            blurRadius: 24,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: child,
    );
  }
}

class _NavLink extends StatefulWidget {
  const _NavLink({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  State<_NavLink> createState() => _NavLinkState();
}

class _NavLinkState extends State<_NavLink> {
  bool _hovering = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovering = true),
      onExit: (_) => setState(() => _hovering = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                widget.label,
                style: TextStyle(
                  color: _hovering ? AppColors.primary : AppColors.textSecondary,
                  fontSize: 14,
                  fontWeight: _hovering ? FontWeight.w600 : FontWeight.w500,
                ),
              ),
              const SizedBox(height: 4),
              AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                width: _hovering ? 20 : 0,
                height: 2,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(1),
                  gradient: const LinearGradient(
                    colors: [AppColors.primary, AppColors.secondary],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavBrand extends StatelessWidget {
  const _NavBrand({required this.fontSize});

  final double fontSize;

  @override
  Widget build(BuildContext context) {
    return ShaderMask(
      shaderCallback: (bounds) => const LinearGradient(
        colors: [AppColors.primary, AppColors.secondary],
      ).createShader(bounds),
      child: Text(
        'Portfolio',
        style: TextStyle(
          fontWeight: FontWeight.w700,
          fontSize: fontSize,
          color: Colors.white,
        ),
      ),
    );
  }
}

class ScrollProgressBar extends StatelessWidget {
  const ScrollProgressBar({super.key, required this.progress});

  final double progress;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(2),
        child: SizedBox(
          height: 2,
          child: Stack(
            children: [
              Container(color: AppColors.glassBorder),
              FractionallySizedBox(
                widthFactor: progress.clamp(0, 1),
                child: Container(
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: AppColors.prismGradient,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
