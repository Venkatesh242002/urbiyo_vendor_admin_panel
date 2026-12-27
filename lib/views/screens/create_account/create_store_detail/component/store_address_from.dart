import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vlr/controllers/business_onboarding_controller.dart';
import 'package:vlr/services/constants.dart';
import 'package:vlr/views/widget/text_box/app_text_box.dart';

class StoreAddressForm extends StatelessWidget {
  final BusinessOnBoardingController busOnBoaController;
  const StoreAddressForm({
    super.key,
    required this.busOnBoaController,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        businessAddressTextBox(busOnBoaController, context),
        sizedBoxHeight(height: 16),
        Row(
          children: [
            Expanded(child: businessCityTextBox(busOnBoaController, context)),
            sizedBoxWidth(width: 16),
            Expanded(child: businessStateTextBox(busOnBoaController, context)),
            sizedBoxWidth(width: 16),
            Expanded(child: businessPinCodeTextBox(busOnBoaController, context))
          ],
        )
      ],
    );
  }
}

AppTextFieldWithHeading businessAddressTextBox(
    BusinessOnBoardingController busOnBoaController, BuildContext context) {
  return AppTextFieldWithHeading(
    controller: busOnBoaController.storeAddressController,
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
    BusinessOnBoardingController busOnBoaController, BuildContext context) {
  return AppTextFieldWithHeading(
    controller: busOnBoaController.storeCityController,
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
    BusinessOnBoardingController busOnBoaController, BuildContext context) {
  return AppTextFieldWithHeading(
    controller: busOnBoaController.storeStateController,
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
    BusinessOnBoardingController busOnBoaController, BuildContext context) {
  return AppTextFieldWithHeading(
    controller: busOnBoaController.storePincodeController,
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
