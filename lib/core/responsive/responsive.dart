import 'package:flutter/widgets.dart';

import 'responsive_breakpoints.dart';

/// Responsive helpers — always use these instead of raw MediaQuery checks.
class Responsive {
  Responsive._();

  static bool isMobile(BuildContext context) =>
      MediaQuery.sizeOf(context).width < ResponsiveBreakpoints.mobile;

  static bool isTablet(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    return width >= ResponsiveBreakpoints.mobile &&
        width < ResponsiveBreakpoints.desktop;
  }

  static bool isDesktop(BuildContext context) =>
      MediaQuery.sizeOf(context).width >= ResponsiveBreakpoints.desktop;

  static bool isLargeDesktop(BuildContext context) =>
      MediaQuery.sizeOf(context).width >= ResponsiveBreakpoints.largeDesktop;

  /// Desktop is treated as anything wider than a tablet.
  static bool isDesktopOrWider(BuildContext context) =>
      MediaQuery.sizeOf(context).width >= ResponsiveBreakpoints.desktop;
}
