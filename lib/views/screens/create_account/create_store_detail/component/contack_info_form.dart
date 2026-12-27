import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vlr/controllers/business_onboarding_controller.dart';
import 'package:vlr/services/constants.dart';
import 'package:vlr/services/custom_text.dart';
import 'package:vlr/services/extensions.dart';
import 'package:vlr/services/theme.dart';
import 'package:vlr/views/widget/text_box/app_text_box.dart';

class ContactInfoForm extends StatelessWidget {
  final BusinessOnBoardingController busOnBoaController;
  const ContactInfoForm({
    super.key,
    required this.busOnBoaController,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        // Email field.
        Expanded(child: storeEmailTextbox(context)),

        sizedBoxWidth(width: 16),

        Expanded(child: storeMobileNoTextbox(context)),
      ],
    );
  }

  AppTextFieldWithHeading storeMobileNoTextbox(BuildContext context) {
    return AppTextFieldWithHeading(
      controller: busOnBoaController.storeMobileController,
      heading: "Mobile Number",
      hindText: "Please enter your mobile number",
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
              style:
                  Helper(context).textTheme.bodyLarge?.copyWith(fontSize: 13),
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
      validator: (value) => context.validateMobile(value),
    );
  }

  AppTextFieldWithHeading storeEmailTextbox(BuildContext context) {
    return AppTextFieldWithHeading(
      controller: busOnBoaController.storeEmailController,
      heading: "Email",
      hindText: "Please enter your email",
      preFixWidget: Icon(
        Icons.email_outlined,
        color: context.greyTheme,
        size: 20,
      ),
      keyboardType: TextInputType.emailAddress,
      textInputAction: TextInputAction.next,
      validator: (value) => context.validateEmail(value),
    );
  }
}
