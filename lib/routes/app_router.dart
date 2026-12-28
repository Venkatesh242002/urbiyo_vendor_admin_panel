import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'package:vlr/routes/app_routes.dart';
import 'package:vlr/routes/app_navigator_key.dart';

import 'package:vlr/views/screens/splash_screen/splash_screen.dart';
import 'package:vlr/views/screens/auth_screens/login_screen.dart';
import 'package:vlr/views/screens/auth_screens/register_screen.dart';

import 'package:vlr/views/screens/create_account/create_owner_profile/create_owner_profile_screen.dart';

import 'package:vlr/views/screens/create_account/create_store_detail/create_store_details_screen.dart';

import 'package:vlr/views/screens/create_account/create_bank_account_screen.dart/create_bank_account_screen.dart';

import 'package:vlr/views/screens/create_account/account_verificaton_status/account_verification_status.dart';

import 'package:vlr/views/screens/dashboard/dashboard_screen.dart';

class AppRouter {
  AppRouter._();

  static final GoRouter router = GoRouter(
    navigatorKey: rootNavigatorKey,

    // Default screen when no browser deep link is provided.
    initialLocation: AppRoutes.splash,

    // Keep false so browser deep links take precedence.
    debugLogDiagnostics: true,

    routes: [
      // Authentication
      GoRoute(
        path: AppRoutes.splash,
        builder: (context, state) => const SplashScreen(),
      ),

      GoRoute(
        path: AppRoutes.login,
        builder: (context, state) => const LoginScreen(),
      ),

      GoRoute(
        path: AppRoutes.register,
        builder: (context, state) => const RegisterScreen(),
      ),

      GoRoute(
        path: AppRoutes.forgotPassword,
        builder: (context, state) =>
            const RoutePlaceholder(title: 'Forgot Password'),
      ),

      // Seller onboarding
      GoRoute(
        path: AppRoutes.createOwnerProfile,
        builder: (context, state) => const CreateOwnerProfileScreen(),
      ),

      GoRoute(
        path: AppRoutes.createStoreDetailsScreen,
        builder: (context, state) => const CreateStoreDetailsScreen(),
      ),

      GoRoute(
        path: AppRoutes.createBankAccountScreen,
        builder: (context, state) => const CreateBankAccountScreen(),
      ),

      GoRoute(
        path: AppRoutes.accountVerificationStatus,
        builder: (context, state) => const AccountVerificationStatus(),
      ),

      // Dashboard
      GoRoute(
        path: AppRoutes.dashboard,
        builder: (context, state) => DashboardScreen(),
      ),

      // Products
      GoRoute(
        path: AppRoutes.products,
        builder: (context, state) => const RoutePlaceholder(title: 'Products'),
      ),

      GoRoute(
        path: AppRoutes.addProduct,
        builder: (context, state) =>
            const RoutePlaceholder(title: 'Add Product'),
      ),

      GoRoute(
        path: AppRoutes.editProduct,
        builder: (context, state) =>
            const RoutePlaceholder(title: 'Edit Product'),
      ),

      // Orders
      GoRoute(
        path: AppRoutes.orders,
        builder: (context, state) => const RoutePlaceholder(title: 'Orders'),
      ),

      GoRoute(
        path: AppRoutes.orderDetails,
        builder: (context, state) =>
            const RoutePlaceholder(title: 'Order Details'),
      ),

      // Business
      GoRoute(
        path: AppRoutes.businessProfile,
        builder: (context, state) =>
            const RoutePlaceholder(title: 'Business Profile'),
      ),

      GoRoute(
        path: AppRoutes.settings,
        builder: (context, state) => const RoutePlaceholder(title: 'Settings'),
      ),

      GoRoute(
        path: AppRoutes.notifications,
        builder: (context, state) =>
            const RoutePlaceholder(title: 'Notifications'),
      ),

      GoRoute(
        path: AppRoutes.support,
        builder: (context, state) => const RoutePlaceholder(title: 'Support'),
      ),

      GoRoute(
        path: AppRoutes.profile,
        builder: (context, state) => const RoutePlaceholder(title: 'Profile'),
      ),
    ],

    // Unknown or invalid URL
    errorBuilder: (context, state) {
      return RoutePlaceholder(
        title: 'Page Not Found',
        message: state.error?.toString() ?? 'Something went wrong.',
      );
    },
  );
}

class RoutePlaceholder extends StatelessWidget {
  final String title;
  final String? message;

  const RoutePlaceholder({
    super.key,
    required this.title,
    this.message,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              title,
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            if (message != null) ...[
              const SizedBox(height: 8),
              Text(message!),
            ],
          ],
        ),
      ),
    );
  }
}
