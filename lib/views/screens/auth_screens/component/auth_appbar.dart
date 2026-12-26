import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vlr/services/constants.dart';
import 'package:vlr/services/custom_text.dart';
import 'package:vlr/services/theme.dart';
import 'package:vlr/views/base/custom_button.dart';
import 'package:vlr/views/base/custom_image.dart';

class AuthAppbar extends StatelessWidget implements PreferredSizeWidget {
  const AuthAppbar({super.key});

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
      actions: [
        SizedBox(
          width: 150,
          child: CustomButton(
            onTap: () {},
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
