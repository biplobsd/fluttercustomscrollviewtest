import 'package:flutter/material.dart';

class ResponsiveHelper {
  static const double _mobileMaxWidth = 768;
  static const double _desktopMinWidth = 1025;

  /// Get the current screen width
  static double screenWidth(BuildContext context) {
    return MediaQuery.of(context).size.width;
  }

  /// Get the current screen height
  static double screenHeight(BuildContext context) {
    return MediaQuery.of(context).size.height;
  }

  /// Check if current screen is mobile
  static bool isMobile(BuildContext context) {
    return screenWidth(context) < _mobileMaxWidth;
  }

  /// Check if current screen is tablet
  static bool isTablet(BuildContext context) {
    final width = screenWidth(context);
    return width >= _mobileMaxWidth && width < _desktopMinWidth;
  }

  /// Check if current screen is desktop
  static bool isDesktop(BuildContext context) {
    return screenWidth(context) >= _desktopMinWidth;
  }

  /// Get responsive value based on screen size
  static T responsive<T>(
      BuildContext context, {
        required T mobile,
        T? tablet,
        T? desktop,
      }) {
    if (isDesktop(context) && desktop != null) {
      return desktop;
    }
    if (isTablet(context) && tablet != null) {
      return tablet;
    }
    return mobile;
  }

  /// Get responsive width as percentage of screen width
  static double widthPercent(BuildContext context, double percent) {
    return screenWidth(context) * (percent / 100);
  }

  /// Get responsive height as percentage of screen height
  static double heightPercent(BuildContext context, double percent) {
    return screenHeight(context) * (percent / 100);
  }

  /// Get responsive font size
  static double fontSize(BuildContext context, {
    double mobile = 14,
    double? tablet,
    double? desktop,
  }) {
    return responsive<double>(
      context,
      mobile: mobile,
      tablet: tablet ?? mobile * 1.1,
      desktop: desktop ?? mobile * 1.2,
    );
  }

  /// Get responsive padding
  static EdgeInsets padding(BuildContext context, {
    double mobile = 16,
    double? tablet,
    double? desktop,
  }) {
    final value = responsive<double>(
      context,
      mobile: mobile,
      tablet: tablet ?? mobile * 1.2,
      desktop: desktop ?? mobile * 1.5,
    );
    return EdgeInsets.all(value);
  }

  /// Get responsive margin
  static EdgeInsets margin(BuildContext context, {
    double mobile = 8,
    double? tablet,
    double? desktop,
  }) {
    final value = responsive<double>(
      context,
      mobile: mobile,
      tablet: tablet ?? mobile * 1.2,
      desktop: desktop ?? mobile * 1.5,
    );
    return EdgeInsets.all(value);
  }

  /// Get responsive border radius
  static BorderRadius borderRadius(BuildContext context, {
    double mobile = 8,
    double? tablet,
    double? desktop,
  }) {
    final value = responsive<double>(
      context,
      mobile: mobile,
      tablet: tablet ?? mobile * 1.1,
      desktop: desktop ?? mobile * 1.2,
    );
    return BorderRadius.circular(value);
  }

  /// Get responsive icon size
  static double iconSize(BuildContext context, {
    double mobile = 24,
    double? tablet,
    double? desktop,
  }) {
    return responsive<double>(
      context,
      mobile: mobile,
      tablet: tablet ?? mobile * 1.1,
      desktop: desktop ?? mobile * 1.2,
    );
  }

  /// Get number of columns for grid based on screen size
  static int gridColumns(BuildContext context, {
    int mobile = 1,
    int? tablet,
    int? desktop,
  }) {
    return responsive<int>(
      context,
      mobile: mobile,
      tablet: tablet ?? mobile * 2,
      desktop: desktop ?? mobile * 3,
    );
  }

  /// Get responsive container width with max constraints
  static double containerWidth(BuildContext context, {
    double maxWidth = 1200,
    double mobilePadding = 16,
  }) {
    final screenW = screenWidth(context);
    if (screenW > maxWidth) {
      return maxWidth;
    }
    return screenW - (mobilePadding * 2);
  }

  /// Get responsive spacing
  static double spacing(BuildContext context, {
    double mobile = 8,
    double? tablet,
    double? desktop,
  }) {
    return responsive<double>(
      context,
      mobile: mobile,
      tablet: tablet ?? mobile * 1.25,
      desktop: desktop ?? mobile * 1.5,
    );
  }

  /// Get device orientation
  static bool isPortrait(BuildContext context) {
    return MediaQuery.of(context).orientation == Orientation.portrait;
  }

  /// Get device orientation
  static bool isLandscape(BuildContext context) {
    return MediaQuery.of(context).orientation == Orientation.landscape;
  }

  /// Get safe area padding
  static EdgeInsets safeAreaPadding(BuildContext context) {
    return MediaQuery.of(context).padding;
  }

  /// Build responsive widget based on screen size
  static Widget responsiveBuilder(
      BuildContext context, {
        required Widget mobile,
        Widget? tablet,
        Widget? desktop,
      }) {
    if (isDesktop(context) && desktop != null) {
      return desktop;
    }
    if (isTablet(context) && tablet != null) {
      return tablet;
    }
    return mobile;
  }
}