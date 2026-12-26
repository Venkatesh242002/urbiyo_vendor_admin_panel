class AppBuildConfig {
  AppBuildConfig._();

  /// true  = Always show mobile UI.
  /// false = Automatically support mobile, tablet and desktop.
  static const bool isForMobileOnly = bool.fromEnvironment(
    'APP_MOBILE_ONLY',
    defaultValue: false,
  );

  /// Responsive screen breakpoints.
  static const double mobileBreakpoint = 600;
  static const double tabletBreakpoint = 1100;
}
