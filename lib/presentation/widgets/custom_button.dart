import 'dart:ffi';

import 'package:flutter/widgets.dart';
import 'package:gap/gap.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mindbridge/constants/my_colors.dart';
import 'package:mindbridge/constants/my_text_styles.dart';

class CustomButton extends StatelessWidget {
  const new({
    super.key,
    required this.text,
    this.backgroundColor = MyColors.primaryColor,
    this.textColor = MyColors.primaryTextColor,
    required this.onTap,
    this.icon,
    this.haveBorder = false,
  });
  final String text;
  final Color textColor;
  final Color backgroundColor;
  final IconData? icon;
  final void Function() onTap;
  final bool haveBorder;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        height: 60,
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(20),
          border:haveBorder? Border.all(width: 0.6, color: MyColors.borderColor) : Border(),
        ),
        child: Row(
          mainAxisAlignment: .center,
          children: [
            Text(
              text,
              style: MyTextStyles.body.copyWith(
                color: textColor,
                fontWeight: .bold,
              ),
            ),
            Gap(8),
            icon != null ? Icon(icon, color: textColor) : SizedBox.shrink(),
          ],
        ),
      ),
    );
  }
}
