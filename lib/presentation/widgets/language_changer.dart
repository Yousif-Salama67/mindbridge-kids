import 'package:flutter/widgets.dart';
import 'package:gap/gap.dart';
import 'package:mindbridge/constants/my_colors.dart';
import 'package:mindbridge/constants/my_text_styles.dart';

class LanguageChanger extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: .center,
      children: [
        Text(
          "العربية",
          style: MyTextStyles.label.copyWith(color: MyColors.primaryTextColor),
        ),
        Gap(16),
        Container(
          height: 5,
          width: 5,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: MyColors.primaryTextColor,
          ),
        ),
        Gap(16),
        Text(
          "English",
          style: MyTextStyles.label.copyWith(color: MyColors.primaryTextColor),
        ),
      ],
    );
  }
}
