import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'package:vlr/routes/app_navigator_key.dart';
import 'package:vlr/routes/app_router.dart';
import 'package:vlr/routes/app_routes.dart';
import 'package:vlr/views/screens/auth_screens/login_screen.dart';
import 'package:vlr/views/screens/auth_screens/register_screen.dart';
import 'package:vlr/views/screens/create_account/create_owner_profile/create_owner_profile_screen.dart';

import 'package:vlr/views/screens/splash_screen/splash_screen.dart';

// Import your actual LoginScreen and other screens here.

class AppRouter {
  AppRouter._();

  static final GoRouter router = GoRouter(
    navigatorKey: rootNavigatorKey,
    // initialLocation: AppRoutes.splash,
    initialLocation: AppRoutes.createOwnerProfile,
    routes: [
      // --------------------------------
      // AUTHENTICATION
      // --------------------------------

      GoRoute(
        path: AppRoutes.splash,
        name: RouteNames.splash,
        builder: (context, state) => const SplashScreen(),
      ),

      GoRoute(
        path: AppRoutes.login,
        name: RouteNames.login,
        builder: (context, state) => const LoginScreen(),
      ),

      GoRoute(
        path: AppRoutes.register,
        name: RouteNames.register,
        builder: (context, state) => const RegisterScreen(),
      ),

      GoRoute(
        path: AppRoutes.forgotPassword,
        name: RouteNames.forgotPassword,
        builder: (context, state) =>
            const RoutePlaceholder(title: 'Forgot Password'),
      ),

      //* Account create screen

      GoRoute(
        path: AppRoutes.createOwnerProfile,
        name: RouteNames.createOwnerProfile,
        builder: (context, state) => CreateOwnerProfileScreen(),
      ),

      // --------------------------------
      // DASHBOARD
      // --------------------------------

      GoRoute(
        path: AppRoutes.dashboard,
        name: RouteNames.dashboard,
        builder: (context, state) => const RoutePlaceholder(title: 'Dashboard'),
      ),

      // --------------------------------
      // PRODUCTS
      // --------------------------------

      GoRoute(
        path: AppRoutes.products,
        name: RouteNames.products,
        builder: (context, state) => const RoutePlaceholder(title: 'Products'),
      ),

      GoRoute(
        path: AppRoutes.addProduct,
        name: RouteNames.addProduct,
        builder: (context, state) =>
            const RoutePlaceholder(title: 'Add Product'),
      ),

      GoRoute(
        path: AppRoutes.editProduct,
        name: RouteNames.editProduct,
        builder: (context, state) =>
            const RoutePlaceholder(title: 'Edit Product'),
      ),

      // --------------------------------
      // ORDERS
      // --------------------------------

      GoRoute(
        path: AppRoutes.orders,
        name: RouteNames.orders,
        builder: (context, state) => const RoutePlaceholder(title: 'Orders'),
      ),

      GoRoute(
        path: AppRoutes.orderDetails,
        name: RouteNames.orderDetails,
        builder: (context, state) =>
            const RoutePlaceholder(title: 'Order Details'),
      ),

      // --------------------------------
      // BUSINESS AND SETTINGS
      // --------------------------------

      GoRoute(
        path: AppRoutes.businessProfile,
        name: RouteNames.businessProfile,
        builder: (context, state) =>
            const RoutePlaceholder(title: 'Business Profile'),
      ),

      GoRoute(
        path: AppRoutes.settings,
        name: RouteNames.settings,
        builder: (context, state) => const RoutePlaceholder(title: 'Settings'),
      ),

      GoRoute(
        path: AppRoutes.notifications,
        name: RouteNames.notifications,
        builder: (context, state) =>
            const RoutePlaceholder(title: 'Notifications'),
      ),

      GoRoute(
        path: AppRoutes.support,
        name: RouteNames.support,
        builder: (context, state) => const RoutePlaceholder(title: 'Support'),
      ),

      GoRoute(
        path: AppRoutes.profile,
        name: RouteNames.profile,
        builder: (context, state) => const RoutePlaceholder(title: 'Profile'),
      ),
    ],
    errorBuilder: (context, state) {
      return Scaffold(
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.error_outline, size: 48),
              const SizedBox(height: 12),
              const Text('Page Not Found'),
              const SizedBox(height: 12),
              ElevatedButton(
                onPressed: () => context.go(AppRoutes.dashboard),
                child: const Text('Go to Dashboard'),
              ),
            ],
          ),
        ),
      );
    },
  );
}

// Temporary screen until actual screens are connected.
class RoutePlaceholder extends StatelessWidget {
  final String title;

  const RoutePlaceholder({
    super.key,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Text(title),
      ),
    );
  }
}
