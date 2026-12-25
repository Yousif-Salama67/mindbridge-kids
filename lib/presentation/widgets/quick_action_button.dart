import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mindbridge/constants/my_colors.dart';
import 'package:mindbridge/constants/my_text_styles.dart';

class QuickActionButton extends StatelessWidget {
  const new({
    super.key,
    required this.height,
    required this.backColor,
    required this.icon,
    this.lable,
  });
  final double height;
  final Color backColor;
  final String icon;
  final String? lable;
  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: backColor,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(width: 1.2, color: MyColors.borderColor),
      ),
      child: Center(
        child: Row(
          children: [
            SvgPicture.asset(
              icon,
              colorFilter: const ColorFilter.mode(
                MyColors.primaryTextColor,
                BlendMode.srcIn,
              ),
              width: 20,
            ),
            lable != null ? Gap(6) : SizedBox(),
            lable != null
                ? Text(lable!, style: MyTextStyles.label)
                : SizedBox(),
          ],
        ),
      ),
    );
  }
}
