import 'dart:developer';

import 'package:flutter/foundation.dart';
import 'package:flutter_web_plugins/url_strategy.dart';
import 'package:material_ui/material_ui.dart';
import 'package:toastification/toastification.dart';

import 'package:vlr/routes/app_router.dart';
import 'package:vlr/services/constants.dart';
import 'package:vlr/services/theme.dart';
import 'package:vlr/views/screens/action_screen/app_setting_screen/theme_settings_screen/widget/app_theme_preference.dart';

import 'services/init.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Clean browser URLs without #.
  if (kIsWeb) {
    usePathUrlStrategy();
  }

  await Init().initialize();

  await AppThemePreference.load();

  runApp(const MyApp());
}

// Global ScaffoldMessenger key.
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
