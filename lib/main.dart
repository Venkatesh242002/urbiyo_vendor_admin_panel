import 'dart:developer';

import 'package:flutter_web_plugins/url_strategy.dart';
import 'package:material_ui/material_ui.dart';
import 'package:toastification/toastification.dart';

import 'package:vlr/routes/route_names.dart';
import 'package:vlr/services/constants.dart';
import 'package:vlr/services/theme.dart';
import 'package:vlr/views/screens/action_screen/app_setting_screen/theme_settings_screen/widget/app_theme_preference.dart';

import 'services/init.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  usePathUrlStrategy();

  await Init().initialize();

  await AppThemePreference.load();

  runApp(const MyApp());
}

final GlobalKey<ScaffoldMessengerState> snackBarKey =
    GlobalKey<ScaffoldMessengerState>();

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);
    log('Current state = $state');
  }

  @override
  Widget build(BuildContext context) {
    return ToastificationWrapper(
      child: ValueListenableBuilder<ThemeMode>(
        valueListenable: AppThemePreference.themeModeNotifier,
        builder: (context, selectedThemeMode, _) {
          return MaterialApp.router(
            title: AppConstants.appName,
            scaffoldMessengerKey: snackBarKey,
            theme: CustomTheme.light,
            darkTheme: CustomTheme.dark,
            themeMode: selectedThemeMode,
            debugShowCheckedModeBanner: false,
            routerConfig: AppRouter.router,
          );
        },
      ),
    );
  }
}

// //! Build commands – Important
// // This is where the global configuration becomes useful.
// // A. Build Seller App for Play Store
// // Mobile Only

// // flutter build appbundle --release \
// //   --dart-define=APP_MOBILE_ONLY=true

// // The application always uses the mobile layout.

// // B. Run Admin Panel in Chrome
// // Responsive

// // flutter run -d chrome \
// //   --dart-define=APP_MOBILE_ONLY=false

// // Automatically changes layouts depending on browser width.

// // C. Build Admin Panel for Web
// // Responsive

// // flutter build web --release \
// //   --dart-define=APP_MOBILE_ONLY=false

// // D. Test mobile-only mode in Chrome
// // flutter run -d chrome \
// //   --dart-define=APP_MOBILE_ONLY=true

// // Even on a desktop-sized browser, you will see the mobile layout.
