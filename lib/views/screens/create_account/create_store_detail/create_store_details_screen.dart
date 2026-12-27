import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vlr/controllers/auth_controller.dart';
import 'package:vlr/services/constants.dart';
import 'package:vlr/views/base/custom_button.dart';
import 'package:vlr/views/screens/auth_screens/component/auth_appbar.dart';
import 'package:vlr/views/screens/create_account/create_store_detail/component/basic_info_form.dart';
import 'package:vlr/views/screens/create_account/create_store_detail/component/contack_info_form.dart';
import 'package:vlr/views/screens/create_account/create_store_detail/component/store_address_from.dart';
import 'package:vlr/views/screens/create_account/create_store_detail/component/store_location_form.dart';
import 'package:vlr/views/screens/create_account/create_store_detail/component/store_media_form.dart';
import 'package:vlr/views/utility/app_image.dart';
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
            child: GetBuilder<AuthController>(builder: (authController) {
              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                      flex: 3,
                      child: Column(
                        children: [
                          basicInfoSection(authController: authController),
                          sizedBoxHeight(height: 16),
                          storeMediaSection(authController: authController),
                        ],
                      )),
                  sizedBoxWidth(width: 24),
                  Expanded(
                      flex: 2,
                      child: Column(
                        children: [
                          contactInformationSection(
                              authController: authController),
                          sizedBoxHeight(height: 16),
                          storeAddressSection(authController: authController),
                          sizedBoxHeight(height: 16),
                          storeLocationSection(authController: authController),
                          sizedBoxHeight(height: 16),
                          storeDetailsButtons(authController: authController)
                        ],
                      ))
                ],
              );
            }),
          ),
        ),
      );

  Row storeDetailsButtons({required AuthController authController}) => Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          SizedBox(
            width: 150,
            child: CustomButton(
              onTap: () {},
              title: "Cancel",
              type: ButtonType.secondary,
              height: 40,
            ),
          ),
          sizedBoxWidth(width: 16),
          SizedBox(
            width: 250,
            child: CustomButton(
              onTap: () {},
              title: "Save Changes",
              height: 40,
            ),
          )
        ],
      );

  ContainerWithHeading storeLocationSection(
      {required AuthController authController}) {
    return ContainerWithHeading(
        iconData: Icons.map_outlined,
        heading: "Store Location",
        body: StoreLocationForm(
          authController: authController,
        ));
  }

  ContainerWithHeading storeMediaSection(
      {required AuthController authController}) {
    return ContainerWithHeading(
        iconData: Icons.photo_library_outlined,
        heading: "Store Media",
        body: StoreMediaForm(
          authController: authController,
        ));
  }

  ContainerWithHeading storeAddressSection(
      {required AuthController authController}) {
    return ContainerWithHeading(
        iconData: Icons.location_on_outlined,
        heading: "Store Address",
        body: StoreAddressForm(
          authController: authController,
        ));
  }

  ContainerWithHeading contactInformationSection(
      {required AuthController authController}) {
    return ContainerWithHeading(
        iconData: Icons.call_outlined,
        heading: "Contact Information",
        body: ContactInfoForm(
          authController: authController,
        ));
  }

  ContainerWithHeading basicInfoSection(
      {required AuthController authController}) {
    return ContainerWithHeading(
        iconData: Icons.storefront_outlined,
        heading: "Basic information",
        body: BasicInfoForm());
  }
}
