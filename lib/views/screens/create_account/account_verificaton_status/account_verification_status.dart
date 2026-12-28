import 'package:get/state_manager.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vlr/controllers/business_onboarding_controller.dart';
import 'package:vlr/services/theme.dart';
import 'package:vlr/views/screens/auth_screens/component/auth_appbar.dart';
import 'package:vlr/views/screens/create_account/account_verificaton_status/component/account_verification_status_form.dart';
import 'package:vlr/views/utility/app_image.dart';
import 'package:vlr/views/utility/responsive_layout.dart';

class AccountVerificationStatus extends StatelessWidget {
  const AccountVerificationStatus({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<BusinessOnBoardingController>(
        builder: (businessOnBoardingController) {
      return ResponsiveLayout(
        desktop:
            accountVerificationStatusWeb(context, businessOnBoardingController),
        desktopOnly: true,
        mobile: const SizedBox.shrink(),
        tablet: const SizedBox.shrink(),
      );
    });
  }

  Scaffold accountVerificationStatusWeb(BuildContext context,
          BusinessOnBoardingController businessOnBoardingController) =>
      Scaffold(
        appBar: AuthAppbar(
          isCreateOwnerProfileScreen: true,
        ),
        body: Stack(
          fit: StackFit.expand,
          children: [
            Image(
              image: AppImages.imagesAccountCreateBg,
              fit: BoxFit.cover,
              width: double.infinity,
              height: double.infinity,
            ),
            Align(
              alignment: Alignment.centerRight,
              child: Container(
                padding: const EdgeInsets.all(32),
                margin: EdgeInsets.all(32),
                width: MediaQuery.of(context).size.width * 0.6,
                decoration: context.containerDecoration,
                child: AccountVerificationStatusForm(
                    verificationCurrentStatusPending:
                        businessOnBoardingController
                            .verificationCurrentStatusPending,
                    verificationCurrentStatusRejected:
                        businessOnBoardingController
                            .verificationCurrentStatusRejected,
                    verificationCurrentStatusSuccess:
                        businessOnBoardingController
                            .verificationCurrentStatusSuccess),
              ),
            ),
          ],
        ),
      );
}
