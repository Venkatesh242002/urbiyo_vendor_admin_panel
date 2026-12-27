import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vlr/routes/app_routes.dart';
import 'package:vlr/services/constants.dart';
import 'package:vlr/services/custom_text.dart';
import 'package:vlr/services/theme.dart';
import 'package:vlr/views/base/custom_button.dart';
import 'package:vlr/views/base/custom_image.dart';

class AuthAppbar extends StatelessWidget implements PreferredSizeWidget {
  final bool isRegisterScreen;
  final bool isCreateOwnerProfileScreen;
  const AuthAppbar({
    super.key,
    this.isRegisterScreen = false,
    this.isCreateOwnerProfileScreen = false,
  });

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          CustomImage(
            path: Assets.imagesLogo,
            height: 40,
            fit: BoxFit.contain,
          ),
          sizedBoxWidth(width: 8),
          CustomImage(
            path: Assets.imagesNameColor,
            height: 32,
            fit: BoxFit.contain,
          )
        ],
      ),
      actions: isCreateOwnerProfileScreen
          ? [
              CustomText(
                "Help",
                style: Helper(context).textTheme.titleSmall,
              ),
              sizedBoxWidth(width: 8),
              SvgPicture.asset(
                Assets.svgsQuestionMark,
                height: 20,
                width: 20,
                fit: BoxFit.cover,
              ),
              sizedBoxWidth(width: 20),
              CircleAvatar(
                radius: 18,
                backgroundColor: context.primaryColor,
                child: CustomText(
                  'V',
                  style: Helper(context)
                      .textTheme
                      .titleSmall
                      ?.copyWith(color: context.whiteTheme),
                ),
              ),
              sizedBoxWidth(width: 4),
              Icon(
                Icons.keyboard_arrow_down_sharp,
                size: 28,
              ),
              sizedBoxWidth(width: 20)
            ]
          : isRegisterScreen
              ? [
                  CustomText(
                    "Already have an account?",
                    style: Helper(context).textTheme.bodyMedium,
                  ),
                  sizedBoxWidth(width: 16),
                  SizedBox(
                    width: 150,
                    child: CustomButton(
                      onTap: () {
                        navigate(
                          context: context,
                          route: AppRoutes.login,
                        );
                      },
                      radius: 200,
                      height: 36,
                      type: ButtonType.secondary,
                      borderColor: context.primaryColor,
                      child: CustomText(
                        "Sign In",
                        style: Helper(context).textTheme.titleSmall?.copyWith(
                              color: context.primaryColor,
                            ),
                      ),
                    ),
                  ),
                ]
              : [
                  SizedBox(
                    width: 150,
                    child: CustomButton(
                      onTap: () {
                        navigate(
                          context: context,
                          route: AppRoutes.register,
                        );
                      },
                      radius: 200,
                      height: 36,
                      type: ButtonType.secondary,
                      borderColor: context.primaryColor,
                      child: CustomText(
                        "Become a seller",
                        style: Helper(context).textTheme.titleSmall?.copyWith(
                              color: context.primaryColor,
                            ),
                      ),
                    ),
                  ),
                  sizedBoxWidth(width: 25),
                  CustomText(
                    "Help",
                    style: Helper(context).textTheme.titleSmall,
                  ),
                  sizedBoxWidth(width: 8),
                  SvgPicture.asset(
                    Assets.svgsQuestionMark,
                    height: 20,
                    width: 20,
                    fit: BoxFit.cover,
                  ),
                  sizedBoxWidth(width: 20)
                ],
    );
  }
}
