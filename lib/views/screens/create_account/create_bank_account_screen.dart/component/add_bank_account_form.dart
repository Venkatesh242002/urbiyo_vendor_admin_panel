import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vlr/controllers/bank_controller.dart';
import 'package:vlr/routes/app_routes.dart';
import 'package:vlr/services/constants.dart';
import 'package:vlr/services/custom_text.dart';
import 'package:vlr/services/theme.dart';
import 'package:vlr/views/base/custom_image.dart';
import 'package:vlr/views/screens/create_account/create_store_detail/component/two_button_form.dart';
import 'package:vlr/views/utility/app_them_helper.dart';
import 'package:vlr/views/widget/text_box/app_text_box.dart';

class AddBankAccountForm extends StatelessWidget {
  final BankController bankController;
  final Key? formKey;
  const AddBankAccountForm({
    super.key,
    this.formKey,
    required this.bankController,
  });

  @override
  Widget build(BuildContext context) {
    return Form(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomText(
            "Bank Information",
            style:
                Helper(context).textTheme.headlineSmall?.copyWith(fontSize: 28),
          ),
          sizedBoxHeight(height: 4),
          CustomText(
            "Add your bank details to receive your earnings from ${AppConstants.appNameFirstHalf}.",
            style: Helper(context).textTheme.bodyMedium,
          ),
          sizedBoxHeight(height: 24),
          Row(
            children: [
              Expanded(
                flex: 4,
                child: Column(
                  children: [
                    accountHolderNameTextBox(bankController, context),
                    sizedBoxHeight(height: 16),
                    bankNameTextBox(bankController, context)
                  ],
                ),
              ),
              sizedBoxWidth(width: 16),
              Expanded(
                flex: 2,
                child: CustomImage(
                  path: context.imageBank,
                  height: 128,
                  fit: BoxFit.contain,
                ),
              )
            ],
          ),
          sizedBoxHeight(height: 16),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(child: accountNumberTextBox(bankController, context)),
              sizedBoxWidth(width: 16),
              Expanded(child: ifscCodeTextBox(bankController, context)),
              sizedBoxWidth(width: 16),
              Expanded(child: selectBankType(bankController, context)),
            ],
          ),
          sizedBoxHeight(height: 24),
          Container(
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
                color: context.primaryColorLight,
                borderRadius: BorderRadius.circular(12)),
            child: Row(
              children: [
                Icon(
                  Icons.security,
                  color: context.primaryColor,
                ),
                sizedBoxWidth(width: 16),
                Expanded(
                  child: CustomText(
                    "Your bank details are secure and will be used only for payout and settlement.",
                    style: Helper(context).textTheme.bodyMedium,
                    overflow: TextOverflow.clip,
                  ),
                ),
                // Email field.
              ],
            ),
          ),
          sizedBoxHeight(height: 24),
          TwoButtonForm(backSaveChanges: () {
            navigate(
                context: context, route: AppRoutes.accountVerificationStatus);
          })
        ],
      ),
    );
  }

  Column selectBankType(BankController bankController, BuildContext context) =>
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomText(
            "Gender",
            style: Helper(context).textTheme.bodyLarge?.copyWith(fontSize: 13),
          ),
          sizedBoxHeight(height: 4),
          Column(
            spacing: 12,
            children: bankController.bankTypeList.map((gender) {
              final selected = bankController.selectBankType == gender;

              return InkWell(
                onTap: () => bankController.updateBankType(gender),
                borderRadius: BorderRadius.circular(10),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 180),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 40,
                    vertical: 11,
                  ),
                  decoration: BoxDecoration(
                    color: selected ? context.primaryColorLight : Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: selected
                          ? context.primaryColorDark
                          : context.borderColor,
                      width: selected ? 1.3 : 1,
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        selected
                            ? Icons.radio_button_checked
                            : Icons.radio_button_unchecked,
                        size: 19,
                        color: selected
                            ? context.primaryColorDark
                            : context.greyTheme,
                      ),
                      const SizedBox(width: 12),
                      CustomText(
                        gender,
                        style: Helper(context).textTheme.bodySmall?.copyWith(
                              fontWeight:
                                  selected ? FontWeight.w700 : FontWeight.w500,
                              color: selected ? context.primaryColor : null,
                            ),
                      ),
                    ],
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      );
}

AppTextFieldWithHeading accountHolderNameTextBox(
    BankController bankController, BuildContext context) {
  return AppTextFieldWithHeading(
    controller: bankController.accountHolderNameController,
    heading: "Account Holder Name",
    hindText: "Enter account holder name",
    preFixWidget: Icon(Icons.person_outline),
    validator: (value) {
      if (value == null || value.isEmpty) {
        return "Please enter your account holder name";
      }
      return null;
    },
  );
}

AppTextFieldWithHeading bankNameTextBox(
    BankController bankController, BuildContext context) {
  return AppTextFieldWithHeading(
    controller: bankController.accountHolderNameController,
    heading: "Bank Name",
    hindText: "Enter your Bank Name",
    preFixWidget: Icon(Icons.person_outline),
    validator: (value) {
      if (value == null || value.isEmpty) {
        return "Please enter your Bank Name";
      }
      return null;
    },
  );
}

AppTextFieldWithHeading accountNumberTextBox(
    BankController bankController, BuildContext context) {
  return AppTextFieldWithHeading(
    controller: bankController.accountNumberController,
    heading: "Account Number",
    hindText: "Enter your account number",
    preFixWidget: Icon(Icons.credit_card_outlined),
    keyboardType: TextInputType.phone,
    inputFormatters: [
      FilteringTextInputFormatter.digitsOnly,
    ],
    textInputAction: TextInputAction.next,
    validator: (value) {
      if (value == null || value.isEmpty) {
        return "Please enter your account number";
      }
      return null;
    },
  );
}

AppTextFieldWithHeading ifscCodeTextBox(
    BankController bankController, BuildContext context) {
  return AppTextFieldWithHeading(
    controller: bankController.ifscCodeController,
    heading: "IFSC Code",
    hindText: "Enter your IFSC Code",
    preFixWidget: Icon(Icons.password_outlined),
    validator: (value) {
      if (value == null || value.isEmpty) {
        return "Please enter your IFSC Code";
      }
      return null;
    },
  );
}
