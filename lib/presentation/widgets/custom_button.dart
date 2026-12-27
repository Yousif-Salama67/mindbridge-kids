import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mindbridge/constants/my_colors.dart';
import 'package:mindbridge/constants/my_text_styles.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    required this.text,
    this.backgroundColor = MyColors.primaryColor,
    this.textColor = MyColors.primaryTextColor,
    required this.onTap,
    this.icon,
    this.haveBorder = false,
    this.iconBeforeText = false,
    this.height = 60,
    this.borderRadius = 20,
  });

  final double height;
  final String text;
  final Color textColor;
  final Color backgroundColor;
  final String? icon;
  final VoidCallback onTap;
  final bool haveBorder;
  final bool iconBeforeText;
  final double borderRadius;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        height: height,
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(borderRadius),
          border: haveBorder
              ? Border.all(width: 0.6, color: MyColors.borderColor)
              : null,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (icon != null && iconBeforeText) ...[
              SvgPicture.asset(
                icon!,
                width: 22,
                height: 22,
                colorFilter: ColorFilter.mode(textColor, BlendMode.srcIn),
              ),
              const Gap(12),
            ],

            Text(
              text,
              style: MyTextStyles.body.copyWith(
                color: textColor,
                fontWeight: FontWeight.bold,
              ),
            ),

            if (icon != null && !iconBeforeText) ...[
              const Gap(12),
              SvgPicture.asset(
                icon!,
                width: 22,
                height: 22,
                colorFilter: ColorFilter.mode(textColor, BlendMode.srcIn),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
