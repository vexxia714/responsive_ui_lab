import 'package:flutter/material.dart';

class ResponsiveService {
  static const mobile = 600;
  static const tablet = 1024;

  static bool isMobile(BuildContext c) => MediaQuery.of(c).size.width < mobile;

  static bool isTablet(BuildContext c) {
    final w = MediaQuery.of(c).size.width;
    return w >= mobile && w < tablet;
  }

  static bool isDesktop(BuildContext c) =>
      MediaQuery.of(c).size.width >= tablet;

  static double padding(BuildContext c) => isMobile(c) ? 16 : 32;

  static int gridCount(BuildContext c) => isMobile(c)
      ? 1
      : isTablet(c)
          ? 2
          : 4;
}
