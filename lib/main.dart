import 'dart:developer';

import 'package:material_ui/material_ui.dart';
import 'package:toastification/toastification.dart';

import 'package:vlr/services/constants.dart';
import 'package:vlr/services/theme.dart';
import 'package:vlr/views/screens/action_screen/app_setting_screen/theme_settings_screen/widget/app_theme_preference.dart';

import 'services/init.dart';
import 'views/screens/splash_screen/splash_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Init().initialize();

  // Load the saved theme before showing the app.
  await AppThemePreference.load();

  runApp(const MyApp());
}

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

final GlobalKey<ScaffoldMessengerState> snackBarKey =
    GlobalKey<ScaffoldMessengerState>();

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> with WidgetsBindingObserver {
  // Future<void> initPlatForm() async {
  //   OneSignal.Debug.setLogLevel(OSLogLevel.none);

  //   OneSignal.initialize(
  //     'appId', // Replace with your OneSignal App ID.
  //   );

  //   OneSignal.User.pushSubscription.optIn();

  //   await OneSignal.consentRequired(true);

  //   OneSignal.Notifications.addForegroundWillDisplayListener(
  //     (OSNotificationWillDisplayEvent event) {
  //       event.preventDefault();
  //       event.notification.display();
  //     },
  //   );

  //   OneSignal.Notifications.addClickListener(
  //     (OSNotificationClickEvent result) {
  //       // TODO: Handle notification click.
  //     },
  //   );
  // }

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addObserver(this);
    // initPlatForm();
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
          return MaterialApp(
            title: AppConstants.appName,
            navigatorKey: navigatorKey,
            theme: CustomTheme.light,
            darkTheme: CustomTheme.dark,
            themeMode: selectedThemeMode,
            debugShowCheckedModeBanner: false,
            home: const SplashScreen(),
          );
        },
      ),
    );
  }
}

//! Build commands – Important
// This is where the global configuration becomes useful.
// A. Build Seller App for Play Store
// Mobile Only

// flutter build appbundle --release \
//   --dart-define=APP_MOBILE_ONLY=true

// The application always uses the mobile layout.

// B. Run Admin Panel in Chrome
// Responsive

// flutter run -d chrome \
//   --dart-define=APP_MOBILE_ONLY=false

// Automatically changes layouts depending on browser width.

// C. Build Admin Panel for Web
// Responsive

// flutter build web --release \
//   --dart-define=APP_MOBILE_ONLY=false

// D. Test mobile-only mode in Chrome
// flutter run -d chrome \
//   --dart-define=APP_MOBILE_ONLY=true

// Even on a desktop-sized browser, you will see the mobile layout.
