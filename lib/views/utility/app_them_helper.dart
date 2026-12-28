// =========================================================
// GLOBAL THEME HELPERS
// =========================================================

import 'package:material_ui/material_ui.dart';
import 'package:vlr/generated/assets.dart';
import 'package:vlr/views/utility/responsive_layout.dart';

extension AppGlobals on BuildContext {
  // Current active Flutter theme
  bool get isDarkMode => Theme.of(this).brightness == Brightness.dark;

  bool get isLightMode => !isDarkMode;

  // Device helpers
  bool get isMobile => ResponsiveLayout.isMobile(this);

  bool get isTablet => ResponsiveLayout.isTablet(this);

  bool get isDesktop => ResponsiveLayout.isDesktop(this);

  // Splash background image
  String get splashImageBg {
    if (isMobile) {
      return Assets.imagesMobileSplashBackground;
    } else if (isTablet) {
      return Assets.imagesTabletSplashBackground;
    } else {
      return Assets.imagesWebSplashBackground;
    }
  }

  // Splash background image
  String get logo => Assets.imagesLogo;
  String get imageBank => Assets.imagesBank;
  String get imagesVerificationPending => Assets.imagesVerificationPending;
  String get imagesVerificationRejecter => Assets.imagesVerificationRejecter;
}
