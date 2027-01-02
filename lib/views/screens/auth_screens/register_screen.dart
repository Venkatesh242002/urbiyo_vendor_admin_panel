import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vlr/controllers/auth_controller.dart';
import 'package:vlr/controllers/business_onboarding_controller.dart';
import 'package:vlr/routes/app_routes.dart';
import 'package:vlr/services/constants.dart';
import 'package:vlr/services/custom_text.dart';
import 'package:vlr/services/extensions.dart';
import 'package:vlr/services/theme.dart';
import 'package:vlr/views/base/custom_button.dart';
import 'package:vlr/views/base/custom_image.dart';
import 'package:vlr/views/screens/auth_screens/component/auth_appbar.dart';
import 'package:vlr/views/screens/auth_screens/component/or_containue_widget.dart';
import 'package:vlr/views/utility/responsive_layout.dart';
import 'package:vlr/views/widget/container/auth_container.dart';
import 'package:vlr/views/widget/text_box/app_text_box.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final registerScreen = GlobalKey<FormState>();

  void registerSubmitFun(AuthController authController) {
    FocusScope.of(context).unfocus();
    navigate(
      context: context,
      route: AppRoutes.createOwnerProfile,
    );
    // if (registerScreen.currentState!.validate()) {
    //   authController.registerUser().then((value) {
    //     if (value.isSuccess) {
    //       showToast(message: value.message, typeCheck: value.isSuccess);
    //       navigate(
    //         context: context,
    //         route: AppRoutes.createOwnerProfile,
    //       );
    //     } else {
    //       showToast(message: value.message, typeCheck: value.isSuccess);
    //     }
    //   });
    // }
  }

  void moveToLoginScreen() {
    navigate(
      context: context,
      route: AppRoutes.login,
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
  //     context.go(AppRoutes.register);
  //   });
  // }

  @override
  Widget build(BuildContext context) {
    return ResponsiveLayout(
      desktop: registerScreenWeb(context),
      desktopOnly: true,
      mobile: const SizedBox.shrink(),
      tablet: const SizedBox.shrink(),
    );
  }

  Widget registerScreenWeb(BuildContext context) {
    return Scaffold(
      appBar: AuthAppbar(
        isRegisterScreen: true,
      ),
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
                          key: registerScreen,
                          child: SingleChildScrollView(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                CustomText("Register as Salon Seller",
                                    style: Helper(context)
                                        .textTheme
                                        .headlineSmall
                                        ?.copyWith(fontSize: 28)),
                                sizedBoxHeight(height: 4),
                                CustomText(
                                    "Create your salon business account and start selling on ${AppConstants.appNameFirstHalf}.",
                                    style:
                                        Helper(context).textTheme.bodyMedium),
                                sizedBoxHeight(height: 24),

                                // Business field.
                                GetBuilder<BusinessOnBoardingController>(
                                    builder: (businessOnBoardingController) {
                                  return AppTextFieldWithHeading(
                                    controller: businessOnBoardingController
                                        .storeBusinessNameController,
                                    labelText: "Business name",
                                    preFixWidget: Icon(
                                      Icons.storefront_sharp,
                                      color: context.greyTheme,
                                      size: 20,
                                    ),
                                    validator: (value) => context.validateField(
                                        value, "Business name"),
                                  );
                                }),
                                const SizedBox(height: 16),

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

                                AppTextFieldWithHeading(
                                  controller: authController.mobileController,
                                  labelText: "Mobile Number",
                                  preFixWidget: Padding(
                                    padding: const EdgeInsets.all(10.0),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Icon(
                                          Icons.phone_outlined,
                                          color: context.greyTheme,
                                          size: 20,
                                        ),
                                        sizedBoxWidth(width: 8),
                                        CustomText(
                                          "+91",
                                          style: Helper(context)
                                              .textTheme
                                              .bodyLarge
                                              ?.copyWith(fontSize: 13),
                                        ),
                                        sizedBoxWidth(width: 8),
                                        Container(
                                          height: 30,
                                          width: 1,
                                          color: context.borderColor,
                                        )
                                      ],
                                    ),
                                  ),
                                  keyboardType: TextInputType.phone,
                                  inputFormatters: [
                                    FilteringTextInputFormatter.digitsOnly,
                                    LengthLimitingTextInputFormatter(10),
                                  ],
                                  textInputAction: TextInputAction.next,
                                  validator: (value) =>
                                      context.validateMobile(value),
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
                                const SizedBox(height: 16),

                                // Password field.
                                AppTextFieldWithHeading(
                                  controller:
                                      authController.confirmPasswordController,
                                  labelText: "Confirm Password",
                                  preFixWidget: Icon(
                                    Icons.lock_outline,
                                    color: context.greyTheme,
                                    size: 20,
                                  ),
                                  keyboardType: TextInputType.visiblePassword,
                                  textInputAction: TextInputAction.done,
                                  obscureText: true,
                                  validator: (value) {
                                    if (value == null || value.isEmpty) {
                                      return 'Please enter your Confirm Password';
                                    }
                                    if (value !=
                                        authController
                                            .passwordController.text) {
                                      return 'Confirm password does not match';
                                    }

                                    return null;
                                  },
                                  onFieldSubmitted: (_) {
                                    FocusScope.of(context).unfocus();
                                  },
                                ),
                                const SizedBox(height: 12),

// Terms and Conditions
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    SizedBox(
                                      width: 28,
                                      height: 28,
                                      child: Checkbox(
                                        value: authController.termsAgreed,
                                        activeColor: Theme.of(context)
                                            .colorScheme
                                            .primary,
                                        onChanged: (value) {
                                          authController.updateTermsAgreed(
                                              value: value);
                                        },
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    Expanded(
                                      child: CustomText(
                                        "I agree to the Terms & Conditions",
                                        style: Helper(context)
                                            .textTheme
                                            .bodyMedium,
                                      ),
                                    ),
                                  ],
                                ),

                                const SizedBox(height: 8),

// Privacy Policy
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    SizedBox(
                                      width: 28,
                                      height: 28,
                                      child: Checkbox(
                                        value: authController.privacyAgreed,
                                        activeColor: Theme.of(context)
                                            .colorScheme
                                            .primary,
                                        onChanged: (value) {
                                          authController.updatePrivacyAgreed(
                                              value: value);
                                        },
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    Expanded(
                                      child: CustomText(
                                        "I agree to the Privacy Policy",
                                        style: Helper(context)
                                            .textTheme
                                            .bodyMedium,
                                      ),
                                    ),
                                  ],
                                ),

                                const SizedBox(height: 20),

                                // Login button.
                                CustomButton(
                                  onTap: () {
                                    registerSubmitFun(authController);
                                  },
                                  title: "Create Account",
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
                                        style: Helper(context)
                                            .textTheme
                                            .bodyMedium,
                                      ),
                                    ],
                                  ),
                                ),

                                const SizedBox(height: 16),

                                // Register navigation.
                                Center(
                                  child: Wrap(
                                    alignment: WrapAlignment.center,
                                    crossAxisAlignment:
                                        WrapCrossAlignment.center,
                                    children: [
                                      CustomText(
                                        "Already have an account? ",
                                        style: Helper(context)
                                            .textTheme
                                            .bodyMedium,
                                      ),
                                      CustomButton(
                                        type: ButtonType.tertiary,
                                        onTap: moveToLoginScreen,
                                        title: "Sign In",
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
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
