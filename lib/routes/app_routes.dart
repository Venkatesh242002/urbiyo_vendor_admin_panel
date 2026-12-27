class AppRoutes {
  AppRoutes._();

  // Authentication
  static const String splash = '/';
  static const String login = '/login';
  static const String register = '/register';
  static const String forgotPassword = '/forgot-password';

  // Seller onboarding
  static const String createOwnerProfile = '/create-owner-profile';
  static const String createStoreDetailsScreen = '/create-store-details';
  static const String createBankAccountScreen = '/create-bank-account';
  static const String accountVerificationStatus =
      '/account-verification-status';

  // Dashboard
  static const String dashboard = '/dashboard';

  // Products
  static const String products = '/products';
  static const String addProduct = '/products/add';
  static const String editProduct = '/products/edit';

  // Orders
  static const String orders = '/orders';
  static const String orderDetails = '/orders/details';

  // Business
  static const String businessProfile = '/business-profile';
  static const String settings = '/settings';
  static const String notifications = '/notifications';
  static const String support = '/support';
  static const String profile = '/profile';
}

// Navigation examples
// Import these files:
// import 'package:vlr/core/routes/navigation_helper.dart';
// import 'package:vlr/core/routes/app_routes.dart';

// Normal navigation
// navigate(
//   context: context,
//   route: AppRoutes.products,
// );

// Replace current screen
// navigate(
//   context: context,
//   route: AppRoutes.login,
//   isReplace: true,
// );

// Remove all previous screens
// navigate(
//   context: context,
//   route: AppRoutes.dashboard,
//   isRemoveUntil: true,
// );

// Pass data
// navigate(
//   context: context,
//   route: AppRoutes.products,
//   data: {
//     'categoryId': 10,
//     'categoryName': 'Hair Care',
//   },
// );

// Retrieve it in the destination screen:
// final data = GoRouterState.of(context).extra
//     as Map<String, dynamic>;

// final categoryId = data['categoryId'];

// Go back
// pop(context);

// Go back with a result
// pop(context, data: true);

// 3. Use it in SplashScreen
// To prevent users returning to Splash after navigation:
// navigate(
//   context: context,
//   route: AppRoutes.login,
//   isRemoveUntil: true,
// );
