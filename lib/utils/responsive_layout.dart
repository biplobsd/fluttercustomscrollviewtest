import 'package:customscrollviewtest/models/responsive_breakpoints.dart';
import 'package:customscrollviewtest/utils/responsive_helper.dart';
import 'package:flutter/material.dart';

class ResponsiveLayout extends StatelessWidget {
  final Widget mobile;
  final Widget? tablet;
  final Widget? desktop;
  final ResponsiveBreakpoints? breakpoints;

  const ResponsiveLayout({
    super.key,
    required this.mobile,
    this.tablet,
    this.desktop,
    this.breakpoints,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final bp = breakpoints ?? const ResponsiveBreakpoints();

        if (width >= bp.desktopMin && desktop != null) {
          return Center(
            child: SizedBox(
              width: ResponsiveHelper.containerWidth(context, maxWidth: 1200),
              child: desktop!,
            ),
          );
        } else if (width >= bp.mobileMax &&
            width < bp.desktopMin &&
            tablet != null) {
          return tablet!;
        } else {
          return mobile;
        }
      },
    );
  }
}
