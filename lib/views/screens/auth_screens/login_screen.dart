import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vlr/controllers/auth_controller.dart';
import 'package:vlr/routes/app_routes.dart';
import 'package:vlr/services/constants.dart';
import 'package:vlr/services/custom_text.dart';
import 'package:vlr/services/extensions.dart';
import 'package:vlr/services/theme.dart';
import 'package:vlr/views/base/custom_button.dart';
import 'package:vlr/views/base/custom_image.dart';
import 'package:vlr/views/screens/auth_screens/component/auth_appbar.dart';
import 'package:vlr/views/screens/auth_screens/component/or_containue_widget.dart';
import 'package:vlr/views/utility/app_image.dart';
import 'package:vlr/views/utility/responsive_layout.dart';
import 'package:vlr/views/widget/container/auth_container.dart';
import 'package:vlr/views/widget/text_box/app_text_box.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final loginFormKey = GlobalKey<FormState>();
  void loginSubmitFun() {
    // navigate(
    //                               context: context, page: DashboardScreen());
    //                           FocusScope.of(context).unfocus();

    if (loginFormKey.currentState!.validate()) {
      // Call your AuthController
      // login method here.
    }
  }

  void registerAsSellerFun() {
    navigate(
      context: context,
      route: AppRoutes.register,
    );
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      // _initializeApp();
    });
  }

  // Future<void> _initializeApp() async {
  //   try {
  //     await precacheImage(
  //       AppImages.imagesLoginSide,
  //       context,
  //     );
  //   } catch (e) {
  //     debugPrint('Image preload error: $e');
  //   }

  //   if (!mounted) return;

  //   Router.neglect(context, () {
  //     context.go(AppRoutes.login);
  //   });
  // }

  @override
  Widget build(BuildContext context) {
    return ResponsiveLayout(
      desktop: loginScreenWeb(context),
      desktopOnly: true,
      mobile: const SizedBox.shrink(),
      tablet: const SizedBox.shrink(),
    );
  }

  Scaffold loginScreenWeb(BuildContext context) {
    return Scaffold(
      appBar: AuthAppbar(),
      body: SafeArea(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Left half - Image
            Expanded(
              flex: 4,
              child: CustomImage(
                path: Assets.imagesLoginSide,
                fit: BoxFit.fill,
                width: double.infinity,
                height: double.infinity,
              ),
            ),

            // Right half - Login Form
            Expanded(
              flex: 3,
              child: Center(
                child: Container(
                  width: double.infinity,
                  height: double.infinity,
                  color: context.background,
                  padding: EdgeInsets.all(32),
                  child: Center(
                    child: AuthContainerWidget(
                      chile:
                          GetBuilder<AuthController>(builder: (authController) {
                        return Form(
                          key: loginFormKey,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              CustomText("Seller Login",
                                  style: Helper(context)
                                      .textTheme
                                      .headlineSmall
                                      ?.copyWith(fontSize: 28)),
                              sizedBoxHeight(height: 4),
                              CustomText(
                                  "Manage your salon products, orders, and business on ${AppConstants.appNameFirstHalf}.",
                                  style: Helper(context).textTheme.bodyMedium),
                              sizedBoxHeight(height: 24),

                              // Email field.
                              AppTextFieldWithHeading(
                                controller: authController.emailController,
                                labelText: "Email",
                                preFixWidget: Icon(
                                  Icons.email_outlined,
                                  color: context.greyTheme,
                                  size: 20,
                                ),
                                keyboardType: TextInputType.emailAddress,
                                textInputAction: TextInputAction.next,
                                validator: (value) =>
                                    context.validateEmail(value),
                              ),

                              const SizedBox(height: 16),

                              // Password field.
                              AppTextFieldWithHeading(
                                controller: authController.passwordController,
                                labelText: "Password",
                                preFixWidget: Icon(
                                  Icons.lock_outline,
                                  color: context.greyTheme,
                                  size: 20,
                                ),
                                keyboardType: TextInputType.visiblePassword,
                                textInputAction: TextInputAction.done,
                                obscureText: true,
                                validator: (value) =>
                                    context.validatePassword(value),
                                onFieldSubmitted: (_) {
                                  FocusScope.of(context).unfocus();
                                },
                              ),

                              const SizedBox(height: 8),

                              // Forgot password.
                              Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  CustomText(
                                    "Forgot Password?",
                                    style: Helper(context)
                                        .textTheme
                                        .bodyMedium
                                        ?.copyWith(
                                          color: context.textPrimary,
                                        ),
                                  ),
                                ],
                              ),

                              const SizedBox(height: 20),

                              // Login button.
                              CustomButton(
                                onTap: loginSubmitFun,
                                title: "Login",
                              ),

                              const SizedBox(height: 16),

                              OrContinueWidget(),

                              const SizedBox(height: 16),

                              // Google login.
                              CustomButton(
                                onTap: () {},
                                type: ButtonType.secondary,
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    SvgPicture.asset(
                                      Assets.svgsGoogleLogo,
                                      height: 20,
                                      width: 20,
                                      fit: BoxFit.contain,
                                    ),
                                    const SizedBox(width: 8),
                                    CustomText(
                                      "Continue with Google",
                                      style:
                                          Helper(context).textTheme.bodyMedium,
                                    ),
                                  ],
                                ),
                              ),

                              const SizedBox(height: 16),

                              // Register navigation.
                              Center(
                                child: Wrap(
                                  alignment: WrapAlignment.center,
                                  crossAxisAlignment: WrapCrossAlignment.center,
                                  children: [
                                    CustomText(
                                      "Don't have an account?",
                                      style:
                                          Helper(context).textTheme.bodyMedium,
                                    ),
                                    CustomButton(
                                      type: ButtonType.tertiary,
                                      onTap: registerAsSellerFun,
                                      title: "Register",
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        );
                      }),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
