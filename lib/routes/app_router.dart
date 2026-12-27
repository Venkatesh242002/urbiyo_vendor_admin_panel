import 'package:material_ui/material_ui.dart';

import 'package:vlr/routes/app_routes.dart';
import 'package:vlr/views/screens/create_account/account_verificaton_status/account_verification_status.dart';
import 'package:vlr/views/screens/create_account/create_bank_account_screen.dart/create_bank_account_screen.dart';
import 'package:vlr/views/screens/create_account/create_store_detail/create_store_details_screen.dart';

import 'package:vlr/views/screens/splash_screen/splash_screen.dart';
import 'package:vlr/views/screens/auth_screens/login_screen.dart';
import 'package:vlr/views/screens/auth_screens/register_screen.dart';

import 'package:vlr/views/screens/create_account/create_owner_profile/create_owner_profile_screen.dart';
import 'package:vlr/views/screens/dashboard/dashboard_screen.dart';

class AppRouter {
  AppRouter._();

  // Initial application route
  static const String initialRoute = AppRoutes.splash;

  static final Map<String, WidgetBuilder> routes = {
    // Authentication
    AppRoutes.splash: (context) => const SplashScreen(),

    AppRoutes.login: (context) => const LoginScreen(),

    AppRoutes.register: (context) => const RegisterScreen(),

    AppRoutes.forgotPassword: (context) =>
        const RoutePlaceholder(title: 'Forgot Password'),

    //! Seller onboarding
    AppRoutes.createOwnerProfile: (context) => const CreateOwnerProfileScreen(),
    AppRoutes.createStoreDetailsScreen: (context) =>
        const CreateStoreDetailsScreen(),
    AppRoutes.createBankAccountScreen: (context) =>
        const CreateBankAccountScreen(),

    AppRoutes.accountVerificationStatus: (context) =>
        const AccountVerificationStatus(),

    // Dashboard
    AppRoutes.dashboard: (context) => DashboardScreen(),

    // Products
    AppRoutes.products: (context) => const RoutePlaceholder(title: 'Products'),

    AppRoutes.addProduct: (context) =>
        const RoutePlaceholder(title: 'Add Product'),

    AppRoutes.editProduct: (context) =>
        const RoutePlaceholder(title: 'Edit Product'),

    // Orders
    AppRoutes.orders: (context) => const RoutePlaceholder(title: 'Orders'),

    AppRoutes.orderDetails: (context) =>
        const RoutePlaceholder(title: 'Order Details'),

    // Business
    AppRoutes.businessProfile: (context) =>
        const RoutePlaceholder(title: 'Business Profile'),

    AppRoutes.settings: (context) => const RoutePlaceholder(title: 'Settings'),

    AppRoutes.notifications: (context) =>
        const RoutePlaceholder(title: 'Notifications'),

    AppRoutes.support: (context) => const RoutePlaceholder(title: 'Support'),

    AppRoutes.profile: (context) => const RoutePlaceholder(title: 'Profile'),
  };

  static Route<dynamic> onUnknownRoute(RouteSettings settings) {
    return MaterialPageRoute(
      settings: settings,
      builder: (context) => const RoutePlaceholder(
        title: 'Page Not Found',
      ),
    );
  }
}

// Temporary screen
class RoutePlaceholder extends StatelessWidget {
  final String title;

  const RoutePlaceholder({
    super.key,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
      ),
      body: Center(
        child: Text(
          title,
          style: Theme.of(context).textTheme.headlineSmall,
        ),
      ),
    );
  }
}
