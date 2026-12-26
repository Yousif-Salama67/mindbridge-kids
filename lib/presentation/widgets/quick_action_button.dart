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
    this.icon,
    this.lable,
    this.isBorder = true,
    this.lableTextStyle = MyTextStyles.caption,
    required this.onTap,
    this.shape,
    this.borderColor = MyColors.borderColor,
  });
  final double height;
  final Color backColor;
  final Color? borderColor;
  final String? icon;
  final String? lable;
  final TextStyle lableTextStyle;
  final bool isBorder;
  final BoxShape? shape;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: height,
        padding: EdgeInsets.symmetric(horizontal: 12),
        decoration: BoxDecoration(
          color: backColor,
          borderRadius: shape == null ? BorderRadius.circular(24) : null,
          shape: shape != null ? shape! : BoxShape.rectangle,
          border: isBorder ? Border.all(width: 1.2, color: borderColor!) : null,
        ),
        child: Center(
          child: Row(
            children: [
              icon != null
                  ? SvgPicture.asset(
                      icon!,
                      colorFilter: const ColorFilter.mode(
                        MyColors.primaryTextColor,
                        BlendMode.srcIn,
                      ),
                      width: 22,
                    )
                  : SizedBox(),
              lable != null && icon != null ? Gap(6) : SizedBox(),
              lable != null ? Text(lable!, style: lableTextStyle) : SizedBox(),
            ],
          ),
        ),
      ),
    );
  }
}
