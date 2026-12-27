import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vlr/controllers/business_onboarding_controller.dart';
import 'package:vlr/routes/app_routes.dart';
import 'package:vlr/services/constants.dart';
import 'package:vlr/views/screens/auth_screens/component/auth_appbar.dart';
import 'package:vlr/views/screens/create_account/create_store_detail/component/basic_info_form.dart';
import 'package:vlr/views/screens/create_account/create_store_detail/component/contack_info_form.dart';
import 'package:vlr/views/screens/create_account/create_store_detail/component/store_address_from.dart';
import 'package:vlr/views/screens/create_account/create_store_detail/component/store_location_form.dart';
import 'package:vlr/views/screens/create_account/create_store_detail/component/store_media_form.dart';
import 'package:vlr/views/screens/create_account/create_store_detail/component/two_button_form.dart';
import 'package:vlr/views/utility/responsive_layout.dart';
import 'package:vlr/views/widget/container_with_heading/container_with_heading.dart';

class CreateStoreDetailsScreen extends StatefulWidget {
  const CreateStoreDetailsScreen({super.key});

  @override
  State<CreateStoreDetailsScreen> createState() =>
      _CreateStoreDetailsScreenState();
}

class _CreateStoreDetailsScreenState extends State<CreateStoreDetailsScreen> {
  @override
  Widget build(BuildContext context) {
    return ResponsiveLayout(
      desktop: createStoreDetailsScreenWeb(),
      desktopOnly: true,
      mobile: const SizedBox.shrink(),
      tablet: const SizedBox.shrink(),
    );
  }

  Widget createStoreDetailsScreenWeb() => Scaffold(
        appBar: AuthAppbar(
          isCreateOwnerProfileScreen: true,
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: AppConstants.screenPadding,
            child: GetBuilder<BusinessOnBoardingController>(
                builder: (busOnBoaController) {
              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                      flex: 3,
                      child: Column(
                        children: [
                          basicInfoSection(
                              busOnBoaController: busOnBoaController),
                          sizedBoxHeight(height: 16),
                          storeMediaSection(
                              busOnBoaController: busOnBoaController),
                        ],
                      )),
                  sizedBoxWidth(width: 24),
                  Expanded(
                      flex: 2,
                      child: Column(
                        children: [
                          contactInformationSection(
                              busOnBoaController: busOnBoaController),
                          sizedBoxHeight(height: 16),
                          storeAddressSection(
                              busOnBoaController: busOnBoaController),
                          sizedBoxHeight(height: 16),
                          storeLocationSection(
                              busOnBoaController: busOnBoaController),
                          sizedBoxHeight(height: 16),
                          TwoButtonForm(backSaveChanges: () {
                            navigate(
                                context: context,
                                route: AppRoutes.createBankAccountScreen);
                          })
                        ],
                      ))
                ],
              );
            }),
          ),
        ),
      );

  ContainerWithHeading storeLocationSection(
      {required BusinessOnBoardingController busOnBoaController}) {
    return ContainerWithHeading(
        iconData: Icons.map_outlined,
        heading: "Store Location",
        body: StoreLocationForm(
          busOnBoaController: busOnBoaController,
        ));
  }

  ContainerWithHeading storeMediaSection(
      {required BusinessOnBoardingController busOnBoaController}) {
    return ContainerWithHeading(
        iconData: Icons.photo_library_outlined,
        heading: "Store Media",
        body: StoreMediaForm(
          busOnBoaController: busOnBoaController,
        ));
  }

  ContainerWithHeading storeAddressSection(
      {required BusinessOnBoardingController busOnBoaController}) {
    return ContainerWithHeading(
        iconData: Icons.location_on_outlined,
        heading: "Store Address",
        body: StoreAddressForm(
          busOnBoaController: busOnBoaController,
        ));
  }

  ContainerWithHeading contactInformationSection(
      {required BusinessOnBoardingController busOnBoaController}) {
    return ContainerWithHeading(
        iconData: Icons.call_outlined,
        heading: "Contact Information",
        body: ContactInfoForm(
          busOnBoaController: busOnBoaController,
        ));
  }

  ContainerWithHeading basicInfoSection(
      {required BusinessOnBoardingController busOnBoaController}) {
    return ContainerWithHeading(
        iconData: Icons.storefront_outlined,
        heading: "Basic information",
        body: BasicInfoForm());
  }
}
