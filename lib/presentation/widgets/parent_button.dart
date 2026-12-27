import 'package:flutter/widgets.dart';
import 'package:mindbridge/constants/my_colors.dart';
import 'package:mindbridge/constants/strings.dart';
import 'package:mindbridge/presentation/widgets/quick_action_button.dart';

class ParentButton extends StatelessWidget {
  const new({super.key, this.isLable = false});
  final bool isLable;
  @override
  Widget build(BuildContext context) {
    return QuickActionButton(
      height: 45,
      backColor: MyColors.cardSurfaceColor,
      lable: isLable ? "ولي الأمر" : null,
      icon: lockIcon,
      onTap: () {},
    );
  }
}
