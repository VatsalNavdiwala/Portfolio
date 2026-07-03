import 'package:flutter/foundation.dart';

/// Toggles expensive visual effects — especially important on Flutter Web.
abstract final class PerfConfig {
  static bool get isWeb => kIsWeb;

  static bool get enableBackdropBlur => !kIsWeb;

  static bool get enableParticles => !kIsWeb;

  static bool get enableMouseGlow => !kIsWeb;

  static bool get enableAuroraAnimation => !kIsWeb;

  static bool get enableTiltOnHover => !kIsWeb;

  static bool get enableInfiniteShimmer => !kIsWeb;

  static int get particleCount => kIsWeb ? 0 : 25;

  /// Shorter loading on web — debug builds compile slowly.
  static Duration get loadingDuration =>
      kIsWeb ? const Duration(milliseconds: 1200) : const Duration(milliseconds: 2000);
}
