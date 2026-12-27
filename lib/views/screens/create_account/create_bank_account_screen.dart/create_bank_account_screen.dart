import 'package:get/state_manager.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vlr/controllers/bank_controller.dart';
import 'package:vlr/services/theme.dart';
import 'package:vlr/views/screens/auth_screens/component/auth_appbar.dart';
import 'package:vlr/views/screens/create_account/create_bank_account_screen.dart/component/add_bank_account_form.dart';
import 'package:vlr/views/utility/app_image.dart';
import 'package:vlr/views/utility/responsive_layout.dart';

class CreateBankAccountScreen extends StatelessWidget {
  const CreateBankAccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ownerFormKey = GlobalKey<FormState>();

    return GetBuilder<BankController>(builder: (bankController) {
      return ResponsiveLayout(
        desktop: addBankAccountScreen(context, bankController, ownerFormKey),
        desktopOnly: true,
        mobile: const SizedBox.shrink(),
        tablet: const SizedBox.shrink(),
      );
    });
  }

  Widget addBankAccountScreen(
          BuildContext context, BankController bankController, Key? formKey) =>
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
                child: AddBankAccountForm(
                  bankController: bankController,
                  formKey: formKey,
                ),
              ),
            ),
          ],
        ),
      );
}
