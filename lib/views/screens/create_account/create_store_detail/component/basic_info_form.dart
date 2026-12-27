import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vlr/controllers/auth_controller.dart';
import 'package:vlr/controllers/business_onboarding_controller.dart';
import 'package:vlr/services/constants.dart';
import 'package:vlr/views/widget/text_box/app_text_box.dart';

class BasicInfoForm extends StatelessWidget {
  const BasicInfoForm({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return GetBuilder<BusinessOnBoardingController>(
        builder: (busOnBoaController) {
      return Column(
        children: [
          businessNameTextBox(busOnBoaController, context),
          sizedBoxHeight(height: 16),
          descriptionNameTextBox(busOnBoaController, context),
        ],
      );
    });
  }
}

AppTextFieldWithHeading businessNameTextBox(
    BusinessOnBoardingController busOnBoaController, BuildContext context) {
  return AppTextFieldWithHeading(
    controller: busOnBoaController.storeBusinessNameController,
    heading: "Business Name",
    hindText: "Enter your business name",
    validator: (value) {
      if (value == null || value.isEmpty) {
        return "Please enter your business name";
      }
      return null;
    },
  );
}

AppTextFieldWithHeading descriptionNameTextBox(
    BusinessOnBoardingController busOnBoaController, BuildContext context) {
  return AppTextFieldWithHeading(
    controller: busOnBoaController.storeDescriptionController,
    heading: "Description",
    hindText: "Tell us about your business",
    maxLines: 4,
    maxLength: 250,
    validator: (value) {
      if (value == null || value.isEmpty) {
        return "Please enter your business name";
      }
      return null;
    },
  );
}
