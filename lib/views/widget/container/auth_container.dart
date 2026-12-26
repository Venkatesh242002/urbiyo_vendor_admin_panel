import 'package:material_ui/material_ui.dart';
import 'package:vlr/services/theme.dart';

class AuthContainerWidget extends StatelessWidget {
  final Widget chile;
  const AuthContainerWidget({
    super.key,
    required this.chile,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(32),
      decoration: context.containerDecoration,
      child: chile,
    );
  }
}
