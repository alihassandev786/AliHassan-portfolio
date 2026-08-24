import 'package:flutter/material.dart';

/// ============================================================
///  AppSize — Responsive helper (MediaQuery based)
/// ============================================================
/// Call AppSize.init(context) once near the top of each screen/build
/// then use:
///   AppSize.height * 0.02
///   AppSize.width * 0.04
///   AppSize.sp(14)
///   AppSize.isMobile / AppSize.isTablet
///
class AppSize {
  AppSize._();

  static late MediaQueryData _mq;
  static late double width;
  static late double height;
  static late double shortest;
  static late double longest;
  static late double statusBar;
  static late double bottomBar;
  static bool _initialized = false;

  /// Call this at the start of every build method that needs sizing.
  static void init(BuildContext context) {
    _mq = MediaQuery.of(context);
    width = _mq.size.width;
    height = _mq.size.height;
    shortest = _mq.size.shortestSide;
    longest = _mq.size.longestSide;
    statusBar = _mq.padding.top;
    bottomBar = _mq.padding.bottom;
    _initialized = true;
  }

  static bool get isMobile => width < 800;
  static bool get isTablet => width >= 800 && width < 1200;
  static bool get isDesktop => width >= 1200;

  /// Scaled font size (based on width, design width = 390)
  static double sp(double size) {
    if (!_initialized) return size;
    final scale = width / 390.0;
    // Clamp so text doesn't get too big on desktop
    final clamped = scale.clamp(0.85, 1.35);
    return size * clamped;
  }

  /// Horizontal padding that adapts
  static double get horizontalPadding {
    if (isMobile) return width * 0.05; // ~20 on 390
    if (isTablet) return 40;
    return 48;
  }

  /// Section vertical padding
  static double get sectionVPadding {
    if (isMobile) return height * 0.04;
    return height * 0.08;
  }

  /// Max content width for centered layouts
  static double get maxContentWidth {
    if (isMobile) return width;
    if (isTablet) return 900;
    return 1100;
  }
}
