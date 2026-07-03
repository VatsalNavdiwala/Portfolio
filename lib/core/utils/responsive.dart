import 'package:flutter/material.dart';

enum ScreenType { mobile, tablet, desktop }

class Responsive {
  static const mobileBreakpoint = 768.0;
  static const tabletBreakpoint = 1200.0;

  static ScreenType of(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    if (width < mobileBreakpoint) return ScreenType.mobile;
    if (width < tabletBreakpoint) return ScreenType.tablet;
    return ScreenType.desktop;
  }

  static bool isMobile(BuildContext context) =>
      of(context) == ScreenType.mobile;

  static bool isTablet(BuildContext context) =>
      of(context) == ScreenType.tablet;

  static bool isDesktop(BuildContext context) =>
      of(context) == ScreenType.desktop;

  static double horizontalPadding(BuildContext context) {
    return switch (of(context)) {
      ScreenType.mobile => 20,
      ScreenType.tablet => 40,
      ScreenType.desktop => 80,
    };
  }

  static double maxContentWidth(BuildContext context) {
    return switch (of(context)) {
      ScreenType.mobile => double.infinity,
      ScreenType.tablet => 900,
      ScreenType.desktop => 1200,
    };
  }

  static int gridColumns(BuildContext context) {
    return switch (of(context)) {
      ScreenType.mobile => 1,
      ScreenType.tablet => 2,
      ScreenType.desktop => 3,
    };
  }

  static double value(
    BuildContext context, {
    required double mobile,
    required double tablet,
    required double desktop,
  }) {
    return switch (of(context)) {
      ScreenType.mobile => mobile,
      ScreenType.tablet => tablet,
      ScreenType.desktop => desktop,
    };
  }
}
