import 'package:gap/gap.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mindbridge/constants/my_colors.dart';
import 'package:mindbridge/constants/my_text_styles.dart';

class WelcomeAppbar extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 44,
          height: 44,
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
        Container(
          width: 120,
          height: 50,
          padding: EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: MyColors.cardSurfaceColor,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(width: 1.2, color: MyColors.borderColor),
          ),
          child: Center(
            child: Row(
              children: [
                Icon(Icons.lock_outline, color: MyColors.primaryTextColor),
                Gap(8),
                Text("ولي الأمر", style: MyTextStyles.label),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
