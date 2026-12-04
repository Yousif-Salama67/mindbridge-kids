import 'package:flutter/widgets.dart';
import 'package:gap/gap.dart';
import 'package:mindbridge/constants/my_colors.dart';
import 'package:mindbridge/constants/my_text_styles.dart';

class ActionTextBox extends StatelessWidget {
  const new({
    super.key,
    this.titleText,
    required this.desc,
    this.boxColor = MyColors.softBrandColor,
    this.height = 56,
    this.descTextStyle = MyTextStyles.label,
  });
  final String? titleText;
  final String desc;
  final Color boxColor;
  final double height;
  final TextStyle descTextStyle;

  @override
  Widget build(BuildContext context) {
    final trimmedTitle = titleText?.trim();
    final hasTitle = trimmedTitle != null && trimmedTitle.isNotEmpty;
    return Container(
      width: double.infinity,
      constraints: BoxConstraints(minHeight: height),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: boxColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: .start,
        children: [
          if (hasTitle) ...[
            Text(
              titleText!,
              style: MyTextStyles.bodyLarge.copyWith(
                color: MyColors.primaryTextColor,
                fontWeight: .w600,
              ),
            ),
            Gap(8),
          ],
          Text(
            desc,
            style: descTextStyle.copyWith(color: MyColors.primaryTextColor),
          ),
        ],
      ),
    );
  }
}
