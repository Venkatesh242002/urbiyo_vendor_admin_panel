import 'package:material_ui/material_ui.dart';
import 'package:vlr/views/utility/app_build_config.dart';

class ResponsiveLayout extends StatelessWidget {
  final Widget mobile;
  final Widget? tablet;
  final Widget desktop;

  final double mobileBreakpoint;
  final double tabletBreakpoint;

  /// Optional screen-level override.
  ///
  /// null  = Use global AppBuildConfig.
  /// true  = Always show mobile layout.
  /// false = Use automatic responsive layout.
  final bool? isForMobileOnly;

  const ResponsiveLayout({
    super.key,
    required this.mobile,
    this.tablet,
    required this.desktop,
    this.mobileBreakpoint = AppBuildConfig.mobileBreakpoint,
    this.tabletBreakpoint = AppBuildConfig.tabletBreakpoint,
    this.isForMobileOnly,
  });

  /// Whether this particular layout must use mobile UI.
  bool get _mobileOnly => isForMobileOnly ?? AppBuildConfig.isForMobileOnly;

  // -------------------------------------------------------
  // SCREEN WIDTH
  // -------------------------------------------------------

  static double screenWidth(BuildContext context) {
    return MediaQuery.of(context).size.width;
  }

  // -------------------------------------------------------
  // DEVICE CHECKING METHODS
  // -------------------------------------------------------

  static bool isMobile(
    BuildContext context, {
    double mobileBreakpoint = AppBuildConfig.mobileBreakpoint,
    bool? isForMobileOnly,
  }) {
    final mobileOnly = isForMobileOnly ?? AppBuildConfig.isForMobileOnly;

    return mobileOnly || screenWidth(context) < mobileBreakpoint;
  }

  static bool isTablet(
    BuildContext context, {
    double mobileBreakpoint = AppBuildConfig.mobileBreakpoint,
    double tabletBreakpoint = AppBuildConfig.tabletBreakpoint,
    bool? isForMobileOnly,
  }) {
    final mobileOnly = isForMobileOnly ?? AppBuildConfig.isForMobileOnly;

    if (mobileOnly) return false;

    final width = screenWidth(context);

    return width >= mobileBreakpoint && width < tabletBreakpoint;
  }

  static bool isDesktop(
    BuildContext context, {
    double tabletBreakpoint = AppBuildConfig.tabletBreakpoint,
    bool? isForMobileOnly,
  }) {
    final mobileOnly = isForMobileOnly ?? AppBuildConfig.isForMobileOnly;

    if (mobileOnly) return false;

    return screenWidth(context) >= tabletBreakpoint;
  }

  static bool isMobileOrTablet(
    BuildContext context, {
    double tabletBreakpoint = AppBuildConfig.tabletBreakpoint,
    bool? isForMobileOnly,
  }) {
    final mobileOnly = isForMobileOnly ?? AppBuildConfig.isForMobileOnly;

    if (mobileOnly) return true;

    return screenWidth(context) < tabletBreakpoint;
  }

  /// Backward-compatible name for your existing code.
  @Deprecated('Use isMobileOrTablet instead.')
  static bool isMoAndTab(
    BuildContext context, {
    double tabletBreakpoint = AppBuildConfig.tabletBreakpoint,
  }) {
    return isMobileOrTablet(
      context,
      tabletBreakpoint: tabletBreakpoint,
    );
  }

  // -------------------------------------------------------
  // RESPONSIVE BUILDER
  // -------------------------------------------------------

  @override
  Widget build(BuildContext context) {
    // Mobile-only mode:
    // Never select the tablet or desktop layout.
    if (_mobileOnly) {
      return mobile;
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth.isFinite
            ? constraints.maxWidth
            : MediaQuery.of(context).size.width;

        if (width < mobileBreakpoint) {
          return mobile;
        }

        if (width < tabletBreakpoint) {
          return tablet ?? mobile;
        }

        return desktop;
      },
    );
  }
}
