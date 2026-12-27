import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vlr/controllers/auth_controller.dart';
import 'package:vlr/services/constants.dart';
import 'package:vlr/views/widget/text_box/app_text_box.dart';

class StoreAddressForm extends StatelessWidget {
  final AuthController authController;
  const StoreAddressForm({
    super.key,
    required this.authController,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        businessAddressTextBox(authController, context),
        sizedBoxHeight(height: 16),
        Row(
          children: [
            Expanded(child: businessCityTextBox(authController, context)),
            sizedBoxWidth(width: 16),
            Expanded(child: businessStateTextBox(authController, context)),
            sizedBoxWidth(width: 16),
            Expanded(child: businessPinCodeTextBox(authController, context))
          ],
        )
      ],
    );
  }
}

AppTextFieldWithHeading businessAddressTextBox(
    AuthController authController, BuildContext context) {
  return AppTextFieldWithHeading(
    controller: authController.storeAddressController,
    heading: "Address",
    hindText: "Enter your address",
    maxLines: 2,
    maxLength: 50,
    validator: (value) {
      if (value == null || value.isEmpty) {
        return "Please enter your business address";
      }
      return null;
    },
  );
}

AppTextFieldWithHeading businessCityTextBox(
    AuthController authController, BuildContext context) {
  return AppTextFieldWithHeading(
    controller: authController.storeCityController,
    heading: "City",
    hindText: "Enter your city",
    validator: (value) {
      if (value == null || value.isEmpty) {
        return "Please enter your business city";
      }
      return null;
    },
  );
}

AppTextFieldWithHeading businessStateTextBox(
    AuthController authController, BuildContext context) {
  return AppTextFieldWithHeading(
    controller: authController.storeStateController,
    heading: "State",
    hindText: "Enter your state",
    validator: (value) {
      if (value == null || value.isEmpty) {
        return "Please enter your state";
      }
      return null;
    },
  );
}

AppTextFieldWithHeading businessPinCodeTextBox(
    AuthController authController, BuildContext context) {
  return AppTextFieldWithHeading(
    controller: authController.storePincodeController,
    heading: "Pincode",
    hindText: "Enter your pincode",
    keyboardType: TextInputType.phone,
    inputFormatters: [
      FilteringTextInputFormatter.digitsOnly,
      LengthLimitingTextInputFormatter(6),
    ],
    validator: (value) {
      if (value == null || value.isEmpty) {
        return "Please enter your pincode";
      }
      return null;
    },
  );
}
