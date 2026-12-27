import 'package:material_ui/material_ui.dart';
import 'package:vlr/routes/app_routes.dart';
import 'package:vlr/services/theme.dart';
import 'package:vlr/views/screens/auth_screens/component/auth_appbar.dart';
import 'package:vlr/views/screens/create_account/create_owner_profile/component/owner_profile_form.dart';
import 'package:vlr/views/utility/app_image.dart';
import 'package:vlr/views/utility/responsive_layout.dart';

class CreateOwnerProfileScreen extends StatefulWidget {
  const CreateOwnerProfileScreen({super.key});

  @override
  State<CreateOwnerProfileScreen> createState() =>
      _CreateOwnerProfileScreenState();
}

class _CreateOwnerProfileScreenState extends State<CreateOwnerProfileScreen> {
  final ownerFormKey = GlobalKey<FormState>();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      // _initializeApp();
    });
  }

  // Future<void> _initializeApp() async {
  //   try {
  //     await precacheImage(
  //       AppImages.imagesLoginSide,
  //       context,
  //     );
  //   } catch (e) {
  //     debugPrint('Image preload error: $e');
  //   }

  //   if (!mounted) return;

  //   Router.neglect(context, () {
  //     context.go(AppRoutes.createOwnerProfile);
  //   });
  // }

  @override
  Widget build(BuildContext context) {
    return ResponsiveLayout(
      desktop: ownerProfileWeb(),
      desktopOnly: true,
      mobile: const SizedBox.shrink(),
      tablet: const SizedBox.shrink(),
    );
  }

  Widget ownerProfileWeb() => Scaffold(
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
                child: OwnerProfileFrom(
                  formKey: ownerFormKey,
                ),
              ),
            ),
          ],
        ),
      );
}
