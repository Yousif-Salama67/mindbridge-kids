import 'package:flutter/widgets.dart';
import 'package:mindbridge/constants/my_colors.dart';
import 'package:mindbridge/constants/strings.dart';
import 'package:mindbridge/presentation/widgets/quick_action_button.dart';

class BackwordButton extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return QuickActionButton(
      height: 45,
      backColor: MyColors.cardSurfaceColor,
      icon: arrowIcon,
      shape: .circle,
      onTap: () => Navigator.pop(context),
    );
  }
}
