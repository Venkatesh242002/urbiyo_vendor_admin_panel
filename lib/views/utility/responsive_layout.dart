// import 'package:material_ui/material_ui.dart';
// import 'package:vlr/views/utility/app_build_config.dart';

// class ResponsiveLayout extends StatelessWidget {
//   final Widget mobile;
//   final Widget? tablet;
//   final Widget desktop;

//   final double mobileBreakpoint;
//   final double tabletBreakpoint;

//   /// Optional screen-level override.
//   ///
//   /// null  = Use global AppBuildConfig.
//   /// true  = Always show mobile layout.
//   /// false = Use automatic responsive layout.
//   final bool? isForMobileOnly;

//   const ResponsiveLayout({
//     super.key,
//     required this.mobile,
//     this.tablet,
//     required this.desktop,
//     this.mobileBreakpoint = AppBuildConfig.mobileBreakpoint,
//     this.tabletBreakpoint = AppBuildConfig.tabletBreakpoint,
//     this.isForMobileOnly,
//   });

//   /// Whether this particular layout must use mobile UI.
//   bool get _mobileOnly => isForMobileOnly ?? AppBuildConfig.isForMobileOnly;

//   // -------------------------------------------------------
//   // SCREEN WIDTH
//   // -------------------------------------------------------

//   static double screenWidth(BuildContext context) {
//     return MediaQuery.of(context).size.width;
//   }

//   // -------------------------------------------------------
//   // DEVICE CHECKING METHODS
//   // -------------------------------------------------------

//   static bool isMobile(
//     BuildContext context, {
//     double mobileBreakpoint = AppBuildConfig.mobileBreakpoint,
//     bool? isForMobileOnly,
//   }) {
//     final mobileOnly = isForMobileOnly ?? AppBuildConfig.isForMobileOnly;

//     return mobileOnly || screenWidth(context) < mobileBreakpoint;
//   }

//   static bool isTablet(
//     BuildContext context, {
//     double mobileBreakpoint = AppBuildConfig.mobileBreakpoint,
//     double tabletBreakpoint = AppBuildConfig.tabletBreakpoint,
//     bool? isForMobileOnly,
//   }) {
//     final mobileOnly = isForMobileOnly ?? AppBuildConfig.isForMobileOnly;

//     if (mobileOnly) return false;

//     final width = screenWidth(context);

//     return width >= mobileBreakpoint && width < tabletBreakpoint;
//   }

//   static bool isDesktop(
//     BuildContext context, {
//     double tabletBreakpoint = AppBuildConfig.tabletBreakpoint,
//     bool? isForMobileOnly,
//   }) {
//     final mobileOnly = isForMobileOnly ?? AppBuildConfig.isForMobileOnly;

//     if (mobileOnly) return false;

//     return screenWidth(context) >= tabletBreakpoint;
//   }

//   static bool isMobileOrTablet(
//     BuildContext context, {
//     double tabletBreakpoint = AppBuildConfig.tabletBreakpoint,
//     bool? isForMobileOnly,
//   }) {
//     final mobileOnly = isForMobileOnly ?? AppBuildConfig.isForMobileOnly;

//     if (mobileOnly) return true;

//     return screenWidth(context) < tabletBreakpoint;
//   }

//   /// Backward-compatible name for your existing code.
//   @Deprecated('Use isMobileOrTablet instead.')
//   static bool isMoAndTab(
//     BuildContext context, {
//     double tabletBreakpoint = AppBuildConfig.tabletBreakpoint,
//   }) {
//     return isMobileOrTablet(
//       context,
//       tabletBreakpoint: tabletBreakpoint,
//     );
//   }

//   // -------------------------------------------------------
//   // RESPONSIVE BUILDER
//   // -------------------------------------------------------

//   @override
//   Widget build(BuildContext context) {
//     // Mobile-only mode:
//     // Never select the tablet or desktop layout.
//     if (_mobileOnly) {
//       return mobile;
//     }

//     return LayoutBuilder(
//       builder: (context, constraints) {
//         final width = constraints.maxWidth.isFinite
//             ? constraints.maxWidth
//             : MediaQuery.of(context).size.width;

//         if (width < mobileBreakpoint) {
//           return mobile;
//         }

//         if (width < tabletBreakpoint) {
//           return tablet ?? mobile;
//         }

//         return desktop;
//       },
//     );
//   }
// }

import 'package:material_ui/material_ui.dart';
import 'package:vlr/views/utility/app_build_config.dart';

class ResponsiveLayout extends StatelessWidget {
  final Widget mobile;
  final Widget? tablet;
  final Widget desktop;

  final double mobileBreakpoint;
  final double tabletBreakpoint;

  final bool? isForMobileOnly;

  /// Show desktop-required screen on mobile and tablet.
  final bool desktopOnly;

  /// Optional custom screen for mobile/tablet.
  final Widget? desktopRequiredScreen;

  const ResponsiveLayout({
    super.key,
    required this.mobile,
    this.tablet,
    required this.desktop,
    this.mobileBreakpoint = AppBuildConfig.mobileBreakpoint,
    this.tabletBreakpoint = AppBuildConfig.tabletBreakpoint,
    this.isForMobileOnly,
    this.desktopOnly = false,
    this.desktopRequiredScreen,
  });

  bool get _mobileOnly => isForMobileOnly ?? AppBuildConfig.isForMobileOnly;

  static double screenWidth(BuildContext context) {
    return MediaQuery.of(context).size.width;
  }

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

  @override
  Widget build(BuildContext context) {
    if (_mobileOnly) {
      return desktopOnly
          ? desktopRequiredScreen ?? const DesktopRequiredScreen()
          : mobile;
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth.isFinite
            ? constraints.maxWidth
            : MediaQuery.of(context).size.width;

        // Mobile view
        if (width < mobileBreakpoint) {
          return desktopOnly
              ? desktopRequiredScreen ?? const DesktopRequiredScreen()
              : mobile;
        }

        // Tablet view
        if (width < tabletBreakpoint) {
          return desktopOnly
              ? desktopRequiredScreen ?? const DesktopRequiredScreen()
              : tablet ?? mobile;
        }

        // Desktop view
        return desktop;
      },
    );
  }
}

/// Default screen for mobile and tablet users.
class DesktopRequiredScreen extends StatelessWidget {
  final String title;
  final String message;

  const DesktopRequiredScreen({
    super.key,
    this.title = 'Desktop Experience Recommended',
    this.message =
        'For a better experience, please access this page using a desktop or laptop.',
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF7ED),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 100,
                  height: 100,
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFEDD5),
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: const Icon(
                    Icons.desktop_windows_rounded,
                    size: 52,
                    color: Color(0xFFC2410C),
                  ),
                ),
                const SizedBox(height: 28),
                Text(
                  title,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF172033),
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  message,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 15,
                    height: 1.6,
                    color: Color(0xFF64748B),
                  ),
                ),
                const SizedBox(height: 28),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 13,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFC2410C),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.laptop_mac_rounded,
                        color: Colors.white,
                        size: 20,
                      ),
                      SizedBox(width: 10),
                      Text(
                        'Continue on Desktop',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                const Text(
                  'URBIYO',
                  style: TextStyle(
                    color: Color(0xFFC2410C),
                    fontSize: 18,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 2,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
