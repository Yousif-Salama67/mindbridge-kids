import 'package:flutter/widgets.dart';
import 'package:gap/gap.dart';
import 'package:mindbridge/constants/my_colors.dart';
import 'package:mindbridge/constants/my_text_styles.dart';
import 'package:mindbridge/presentation/widgets/icon_card_shape.dart';

class FeatureCard extends StatelessWidget {
  const new({
    super.key,
    required this.iconBackColor,
    required this.icon,
    required this.text,
    required this.iconSize,
    this.iconShap = BoxShape.circle,
    required this.itVertical,
    required this.iconShapeSize,
    required this.onTap,
    required this.iconColor,
  });
  final Color iconBackColor;
  final String icon;
  final Color iconColor;
  final double iconShapeSize;
  final double iconSize;
  final BoxShape iconShap;
  final String text;
  final bool itVertical;
  final void Function() onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(8),
        decoration: BoxDecoration(
          border: Border.all(color: MyColors.actionColor, width: 1.6),
          borderRadius: BorderRadius.circular(20),
          color: MyColors.cardSurfaceColor,
        ),
        child: itVertical
            ? Column(
                crossAxisAlignment: .start,
                children: [
                  IconCardShape(
                    icon: icon,
                    iconColor: iconColor,
                    iconBackColor: iconBackColor,
                    iconShapeSize: iconShapeSize,
                    iconShape: iconShap,
                    iconSize: iconSize,
                  ),
                  Gap(8),
                  Text(
                    text,
                    style: MyTextStyles.label.copyWith(
                      color: MyColors.primaryTextColor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              )
            : Row(
                crossAxisAlignment: .center,
                children: [
                  IconCardShape(
                    icon: icon,
                    iconColor: iconColor,
                    iconBackColor: iconBackColor,
                    iconShapeSize: iconShapeSize,
                    iconShape: iconShap,
                    iconSize: iconSize,
                  ),
                  Gap(8),
                  Text(
                    text,
                    style: MyTextStyles.label.copyWith(
                      color: MyColors.primaryTextColor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}
