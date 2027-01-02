import 'package:flutter/services.dart';
import 'package:get/state_manager.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vlr/controllers/auth_controller.dart';
import 'package:vlr/routes/app_routes.dart';
import 'package:vlr/services/constants.dart';
import 'package:vlr/services/custom_text.dart';
import 'package:vlr/services/extensions.dart';
import 'package:vlr/services/theme.dart';
import 'package:vlr/views/base/custom_button.dart';
import 'package:vlr/views/screens/create_account/create_owner_profile/component/aadhaar_image_upload_card.dart';
import 'package:vlr/views/widget/text_box/app_text_box.dart';

class OwnerProfileFrom extends StatelessWidget {
  final GlobalKey<FormState> formKey;
  const OwnerProfileFrom({
    super.key,
    required this.formKey,
  });

  @override
  Widget build(BuildContext context) {
    return GetBuilder<AuthController>(builder: (authController) {
      return SingleChildScrollView(
        child: Form(
          key: formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomText(
                "Owner Profile",
                style: Helper(context)
                    .textTheme
                    .headlineSmall
                    ?.copyWith(fontSize: 28),
              ),
              sizedBoxHeight(height: 24),
              Container(
                padding: EdgeInsets.all(16),
                decoration: context.containerDecorationForImage,
                child: Row(
                  children: [
                    Icon(
                      Icons.security,
                      color: context.primaryColor,
                    ),
                    sizedBoxWidth(width: 16),
                    Expanded(
                      child: CustomText(
                        "Owner information is only for account verification. This will not be visible to customers or in your public salon profile.",
                        style: Helper(context).textTheme.bodyMedium,
                        overflow: TextOverflow.clip,
                      ),
                    ),
                    // Email field.
                  ],
                ),
              ),
              sizedBoxHeight(height: 24),
              Row(
                children: [
                  Expanded(
                    child: firsName(authController, context),
                  ),
                  sizedBoxWidth(width: 8),
                  // Expanded(
                  //     child: middleName(authController, context)),
                  sizedBoxWidth(width: 8),
                  Expanded(child: lastName(authController, context)),
                ],
              ),
              sizedBoxHeight(height: 16),
              Row(
                children: [
                  Expanded(child: mobileNumberTextBox(authController, context)),
                  sizedBoxWidth(width: 16),
                  // Email field.
                  Expanded(child: emailTextbox(authController, context)),
                ],
              ),
              sizedBoxHeight(height: 16),
              Row(
                children: [
                  Expanded(child: dateOfBirth(authController, context)),
                  sizedBoxWidth(width: 16),
                  // select gendor
                  Expanded(
                    child: genderSelector(authController, context),
                  ),
                ],
              )
              //
              ,
              sizedBoxHeight(height: 16),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(
                    'Aadhaar Card (for Verification)',
                    style: Helper(context)
                        .textTheme
                        .bodyMedium
                        ?.copyWith(fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 12),
                  LayoutBuilder(
                    builder: (context, constraints) {
                      final frontUpload = AadhaarImageUploadCard(
                        title: 'Front Side',
                        subtitle: 'Photo, name and Aadhaar number',
                        file: authController.aadhaarFrontFile,
                        error: authController.aadhaarFrontError,
                        onPick: authController.pickAadhaarFront,
                        onRemove: authController.removeAadhaarFront,
                      );

                      final backUpload = AadhaarImageUploadCard(
                        title: 'Back Side',
                        subtitle: 'Address and other details',
                        file: authController.aadhaarBackFile,
                        error: authController.aadhaarBackError,
                        onPick: authController.pickAadhaarBack,
                        onRemove: authController.removeAadhaarBack,
                      );

                      if (constraints.maxWidth >= 700) {
                        return Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(child: frontUpload),
                            const SizedBox(width: 16),
                            Expanded(child: backUpload),
                          ],
                        );
                      }

                      return Column(
                        children: [
                          frontUpload,
                          const SizedBox(height: 16),
                          backUpload,
                        ],
                      );
                    },
                  ),
                ],
              ),
              sizedBoxHeight(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  SizedBox(
                    width: 100,
                    child: CustomButton(
                      height: 40,
                      type: ButtonType.secondary,
                      onTap: () {
                        pop(context);
                      },
                      title: "Back",
                      borderColor: context.primaryColor,
                    ),
                  ),
                  sizedBoxWidth(width: 16),
                  SizedBox(
                    width: 200,
                    child: CustomButton(
                      height: 40,
                      onTap: () async {
                        navigate(
                          context: context,
                          route: AppRoutes.createStoreDetailsScreen,
                        );
                        // 1. Validate form fields
                        // final isValid =
                        //     formKey.currentState?.validate() ?? false;

                        // if (!isValid) return;

                        // // 2. Validate gender
                        // if (authController.selectedGender == null) {
                        //   showToast(message: 'Please select gender');
                        //   return;
                        // }

                        // // 3. Validate Aadhaar front image
                        // if (authController.aadhaarFrontFile == null) {
                        //   showToast(
                        //     message: 'Please upload Aadhaar front image',
                        //   );
                        //   return;
                        // }

                        // // 4. Validate Aadhaar back image
                        // if (authController.aadhaarBackFile == null) {
                        //   showToast(
                        //     message: 'Please upload Aadhaar back image',
                        //   );
                        //   return;
                        // }

                        // // 5. Submit owner profile API
                        // final response = await authController.fetchProfile();

                        // if (!context.mounted) return;

                        // if (response.isSuccess) {
                        //   showToast(
                        //     message: response.message,
                        //     typeCheck: true,
                        //   );

                        //   // 6. Navigate only after successful API response
                        //   navigate(
                        //     context: context,
                        //     route: AppRoutes.createStoreDetailsScreen,
                        //   );
                        // } else {
                        //   showToast(
                        //     message: response.message,
                        //     typeCheck: false,
                        //   );
                        // }
                      },
                      title: "Save & Continue",
                      borderColor: context.primaryColor,
                    ),
                  )
                ],
              )
            ],
          ),
        ),
      );
    });
  }

  AppTextFieldWithHeading emailTextbox(
      AuthController authController, BuildContext context) {
    return AppTextFieldWithHeading(
      controller: authController.emailController,
      heading: "Email",
      hindText: "Enter your email",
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

  AppTextFieldWithHeading mobileNumberTextBox(
      AuthController authController, BuildContext context) {
    return AppTextFieldWithHeading(
      controller: authController.middleNameController,
      heading: "Mobile Number",
      hindText: "Enter your mobile number",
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

  Widget lastName(AuthController authController, BuildContext context) {
    return AppTextFieldWithHeading(
      controller: authController.lastNameController,
      heading: "Last Name",
      hindText: "Enter your last name",
      preFixWidget: Icon(
        Icons.person_outline,
        color: context.greyTheme,
      ),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return "Please enter your Last Name";
        }
        return null;
      },
    );
  }

  // Widget middleName(AuthController authController,
  //     BuildContext context) {
  //   return AppTextFieldWithHeading(
  //     controller: authController.ownerMiddleNameController,
  //     heading: "Middle Name",
  //     hindText: "Enter your middle name",
  //     preFixWidget: Icon(
  //       Icons.person_outline,
  //       color: context.greyTheme,
  //     ),
  //     validator: (value) {
  //       if (value == null || value.isEmpty) {
  //         return "Please enter your Middle name";
  //       }
  //       return null;
  //     },
  //   );
  // }

  AppTextFieldWithHeading firsName(
      AuthController authController, BuildContext context) {
    return AppTextFieldWithHeading(
      controller: authController.firstNameController,
      heading: "First Name",
      hindText: "Enter your first name",
      preFixWidget: Icon(
        Icons.person_outline,
        color: context.greyTheme,
      ),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return "Please enter your first name";
        }
        return null;
      },
    );
  }

  AppTextFieldWithHeading dateOfBirth(
    AuthController authController,
    BuildContext context,
  ) {
    return AppTextFieldWithHeading(
      controller: authController.dateOfBirthController,
      heading: "Date of Birth",
      hindText: "Enter your date of birth",
      preFixWidget: Icon(
        Icons.calendar_today_outlined,
        color: context.greyTheme,
      ),
      readOnly: true,
      onTap: () async {
        final DateTime now = DateTime.now();

        final DateTime? selectedDate = await showDatePicker(
          context: context,
          initialDate: DateTime.now(),
          firstDate: DateTime(1900),
          lastDate: now,
          helpText: 'Select Date of Birth',
          builder: (context, child) {
            return Theme(
              data: Theme.of(context),
              child: child!,
            );
          },
        );

        if (selectedDate != null) {
          final String formattedDate =
              '${selectedDate.day.toString().padLeft(2, '0')}/'
              '${selectedDate.month.toString().padLeft(2, '0')}/'
              '${selectedDate.year}';

          authController.dateOfBirthController.text = formattedDate;
        }
      },
      validator: (value) {
        if (value == null || value.isEmpty) {
          return "Select date of birth";
        }
        return null;
      },
    );
  }
}

Widget genderSelector(
  AuthController authController,
  BuildContext context,
) {
  final genders = ['Male', 'Female', 'Other'];

  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      CustomText(
        "Gender",
        style: Helper(context).textTheme.bodyLarge?.copyWith(fontSize: 13),
      ),
      sizedBoxHeight(height: 4),
      Wrap(
        spacing: 8,
        runSpacing: 8,
        children: genders.map((gender) {
          final selected = authController.selectedGender == gender;

          return InkWell(
            onTap: () => authController.selectGender(gender),
            borderRadius: BorderRadius.circular(10),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              padding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 11,
              ),
              decoration: BoxDecoration(
                color: selected ? context.primaryColorLight : Colors.white,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                  color:
                      selected ? context.primaryColorDark : context.borderColor,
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
                    color:
                        selected ? context.primaryColorDark : context.greyTheme,
                  ),
                  const SizedBox(width: 6),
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
