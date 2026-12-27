import 'package:get/get.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vlr/controllers/business_onboarding_controller.dart';
import 'package:vlr/controllers/service_controller.dart';
import 'package:vlr/services/constants.dart';
import 'package:vlr/services/custom_text.dart';
import 'package:vlr/services/theme.dart';

class StoreMediaForm extends StatelessWidget {
  final BusinessOnBoardingController busOnBoaController;

  const StoreMediaForm({
    super.key,
    required this.busOnBoaController,
  });

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ServiceController>(
      builder: (serviceController) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomText(
              'Store Cover Photo (Banner)',
              style:
                  Helper(context).textTheme.bodyLarge?.copyWith(fontSize: 13),
            ),
            sizedBoxHeight(height: 4),
            Stack(
              children: [
                Container(
                  height: 284,
                  width: 620,
                  clipBehavior: Clip.antiAlias,
                  decoration: context.containerDecorationForImage,
                  child: busOnBoaController.storeBannerImageBytes == null
                      ? Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.cloud_upload_outlined,
                              size: 30,
                              color: Theme.of(context).colorScheme.primary,
                            ),
                            const SizedBox(height: 6),
                            const CustomText('Upload Store Banner'),
                            const SizedBox(height: 3),
                            const CustomText(
                              'PNG, JPG or JPEG',
                              style: TextStyle(fontSize: 11),
                            ),
                          ],
                        )
                      : Image.memory(
                          busOnBoaController.storeBannerImageBytes!,
                          fit: BoxFit.cover,
                          width: double.infinity,
                          height: double.infinity,
                        ),
                ),
                Positioned(
                  right: 8,
                  top: 8,
                  child: GestureDetector(
                    onTap: () {
                      busOnBoaController.storeBannerImageBytes = null;
                      busOnBoaController.update();
                    },
                    child: CircleAvatar(
                      radius: 24,
                      backgroundColor: context.whiteTheme,
                      child: Icon(Icons.close),
                    ),
                  ),
                ),
                Positioned(
                  right: 8,
                  bottom: 8,
                  child: cameraIconWidget(serviceController, context, () async {
                    final XFile? image = await serviceController.pickImage(
                      ImageSource.gallery,
                      context,
                    );

                    if (image == null) return;

                    final bytes = await image.readAsBytes();

                    busOnBoaController.storeBannerImage = image;
                    busOnBoaController.storeBannerImageBytes = bytes;

                    serviceController.update();
                  }),
                ),
              ],
            ),
            sizedBoxHeight(height: 4),
            CustomText(
              "Recommended size: 1200 x 400 (JPG, PNG)",
              style: Helper(context).textTheme.bodyMedium,
            ),
            sizedBoxHeight(height: 16),
            CustomText(
              'Store Logo',
              style:
                  Helper(context).textTheme.bodyLarge?.copyWith(fontSize: 13),
            ),
            SizedBox(
              height: 200,
              width: 200,
              child: Stack(
                children: [
                  Container(
                    height: 192,
                    width: 192,
                    clipBehavior: Clip.antiAlias,
                    decoration: context.containerDecorationForImage,
                    child: busOnBoaController.storeLogoImageBytes == null
                        ? Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.cloud_upload_outlined,
                                size: 30,
                                color: Theme.of(context).colorScheme.primary,
                              ),
                              const SizedBox(height: 6),
                              const CustomText('Logo'),
                              const SizedBox(height: 3),
                            ],
                          )
                        : Image.memory(
                            busOnBoaController.storeLogoImageBytes!,
                            fit: BoxFit.cover,
                            width: double.infinity,
                            height: double.infinity,
                          ),
                  ),
                  Positioned(
                    right: 0,
                    bottom: 0,
                    child:
                        cameraIconWidget(serviceController, context, () async {
                      final XFile? image = await serviceController.pickImage(
                        ImageSource.gallery,
                        context,
                      );

                      if (image == null) return;

                      final bytes = await image.readAsBytes();

                      busOnBoaController.storeLogoImage = image;
                      busOnBoaController.storeLogoImageBytes = bytes;

                      serviceController.update();
                    }),
                  ),
                ],
              ),
            ),
            sizedBoxHeight(height: 6),
            CustomText(
              "Recommended size: 512 x 512 (JPG, PNG)",
              style: Helper(context).textTheme.bodyMedium,
              overflow: TextOverflow.clip,
            ),
          ],
        );
      },
    );
  }

  GestureDetector cameraIconWidget(ServiceController serviceController,
      BuildContext context, Function()? onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(7),
        decoration: context.containerDecoration,
        child: Icon(
          Icons.camera_alt_outlined,
          color: context.primaryColor,
          size: 26,
        ),
      ),
    );
  }
}
