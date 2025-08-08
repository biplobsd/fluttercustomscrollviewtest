class ResponsiveBreakpoints {
  static const double mobile = 768;
  static const double tablet = 1024;
  static const double desktop = 1025;

  final double mobileMax;
  final double tabletMax;
  final double desktopMin;

  const ResponsiveBreakpoints({
    this.mobileMax = mobile,
    this.tabletMax = tablet,
    this.desktopMin = desktop,
  });
}