import 'package:material_ui/material_ui.dart';
import 'package:vlr/services/constants.dart';
import 'package:vlr/views/base/custom_button.dart';

class TwoButtonForm extends StatelessWidget {
  final Function()? backFun;
  final dynamic Function()? backSaveChanges;
  const TwoButtonForm({super.key, this.backFun, required this.backSaveChanges});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        SizedBox(
          width: 150,
          child: CustomButton(
            onTap: backFun ??
                () {
                  pop(context);
                },
            title: "Back",
            type: ButtonType.secondary,
            height: 40,
          ),
        ),
        sizedBoxWidth(width: 16),
        SizedBox(
          width: 250,
          child: CustomButton(
            onTap: backSaveChanges,
            title: "Save Changes",
            height: 40,
          ),
        )
      ],
    );
  }
}
