import 'package:flutter/widgets.dart';
import 'package:mindbridge/constants/my_colors.dart';
import 'package:mindbridge/constants/my_text_styles.dart';

class CustomButton extends StatelessWidget {
  const new({
    super.key,
    required this.text,
    this.backgroundColor = MyColors.primaryColor,
    this.textColor = MyColors.primaryTextColor, required this.onTap,
  });
  final String text;
  final Color textColor;
  final Color backgroundColor;
  final void Function() onTap;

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
        ),
        child: Center(
          child: Text(
            text,
            style: MyTextStyles.label.copyWith(color: textColor),
          ),
        ),
      ),
    );
  }
}
