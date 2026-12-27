import 'package:material_ui/material_ui.dart';
import 'package:vlr/services/constants.dart';
import 'package:vlr/services/custom_text.dart';
import 'package:vlr/services/theme.dart';

class ContainerWithHeading extends StatelessWidget {
  final IconData? iconData;
  final String? heading;
  final Widget body;
  const ContainerWithHeading({
    super.key,
    required this.iconData,
    required this.heading,
    required this.body,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(24),
      decoration: context.containerDecoration,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          iconData != null && heading != null
              ? Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: Row(
                    children: [
                      iconData != null
                          ? Icon(
                              iconData,
                              size: 22,
                              color: context.primaryColor,
                            )
                          : SizedBox.shrink(),
                      sizedBoxWidth(width: 8),
                      heading != null
                          ? Expanded(
                              child: CustomText(
                                heading ?? "",
                                style: Helper(context).textTheme.titleMedium,
                              ),
                            )
                          : SizedBox.shrink()
                    ],
                  ),
                )
              : SizedBox.shrink(),
          body
        ],
      ),
    );
  }
}
