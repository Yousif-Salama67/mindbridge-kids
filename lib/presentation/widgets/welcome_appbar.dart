import 'package:gap/gap.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mindbridge/constants/my_colors.dart';
import 'package:mindbridge/constants/my_text_styles.dart';
import 'package:mindbridge/constants/strings.dart';
import 'package:mindbridge/presentation/widgets/quick_action_button.dart';

class WelcomeAppbar extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 45,
          height: 45,
          decoration: BoxDecoration(
            color: MyColors.primaryColor,
            shape: BoxShape.circle,
          ),
          child: Center(
            child: Text(
              "M",
              style: MyTextStyles.bodyLarge.copyWith(fontWeight: .bold),
            ),
          ),
        ),
        Gap(8),
        Column(
          crossAxisAlignment: .start,
          children: [
            Text(
              "مايند بريدج",
              style: MyTextStyles.body.copyWith(fontWeight: .bold),
            ),
            Text("MindBridge Kids", style: MyTextStyles.caption),
          ],
        ),
        Spacer(),
        QuickActionButton(height: 45, backColor: MyColors.cardSurfaceColor, icon: lockIcon, lable: "ولي الأمر")
      ],
    );
  }
}
