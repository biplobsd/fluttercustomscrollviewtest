import 'package:customscrollviewtest/utils/responsive_helper.dart';
import 'package:flutter/material.dart';

extension ResponsiveContext on BuildContext {
  /// Get screen width
  double get screenWidth => ResponsiveHelper.screenWidth(this);

  /// Get screen height
  double get screenHeight => ResponsiveHelper.screenHeight(this);

  /// Check if mobile
  bool get isMobile => ResponsiveHelper.isMobile(this);

  /// Check if tablet
  bool get isTablet => ResponsiveHelper.isTablet(this);

  /// Check if desktop
  bool get isDesktop => ResponsiveHelper.isDesktop(this);

  /// Check if portrait
  bool get isPortrait => ResponsiveHelper.isPortrait(this);

  /// Check if landscape
  bool get isLandscape => ResponsiveHelper.isLandscape(this);

  /// Get responsive value
  T responsive<T>({
    required T mobile,
    T? tablet,
    T? desktop,
  }) {
    return ResponsiveHelper.responsive<T>(
      this,
      mobile: mobile,
      tablet: tablet,
      desktop: desktop,
    );
  }

  /// Get width percentage
  double widthPercent(double percent) {
    return ResponsiveHelper.widthPercent(this, percent);
  }

  /// Get height percentage
  double heightPercent(double percent) {
    return ResponsiveHelper.heightPercent(this, percent);
  }

  /// Get responsive font size
  double fontSize({
    double mobile = 14,
    double? tablet,
    double? desktop,
  }) {
    return ResponsiveHelper.fontSize(
      this,
      mobile: mobile,
      tablet: tablet,
      desktop: desktop,
    );
  }

  /// Get responsive padding
  EdgeInsets responsivePadding({
    double mobile = 16,
    double? tablet,
    double? desktop,
  }) {
    return ResponsiveHelper.padding(
      this,
      mobile: mobile,
      tablet: tablet,
      desktop: desktop,
    );
  }

  /// Get responsive margin
  EdgeInsets responsiveMargin({
    double mobile = 8,
    double? tablet,
    double? desktop,
  }) {
    return ResponsiveHelper.margin(
      this,
      mobile: mobile,
      tablet: tablet,
      desktop: desktop,
    );
  }

  /// Get responsive spacing
  double spacing({
    double mobile = 8,
    double? tablet,
    double? desktop,
  }) {
    return ResponsiveHelper.spacing(
      this,
      mobile: mobile,
      tablet: tablet,
      desktop: desktop,
    );
  }
}
