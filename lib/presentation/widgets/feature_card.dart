import 'package:flutter/widgets.dart';
import 'package:gap/gap.dart';
import 'package:mindbridge/constants/my_colors.dart';
import 'package:mindbridge/constants/my_text_styles.dart';
import 'package:mindbridge/presentation/widgets/icon_card_shape.dart';

class FeatureCard extends StatelessWidget {
  const new({
    super.key,
    required this.cardColor,
    required this.iconBackColor,
    required this.icon,
    required this.text,
    required this.iconSize,
    this.iconShap,
    required this.iconShapeSize,
    required this.onTap,
    required this.iconColor,
    this.desc,
    this.isCenter = true,
    this.titleColor = MyColors.primaryTextColor,
  });
  final Color cardColor;
  final Color iconBackColor;
  final String icon;
  final Color iconColor;
  final Color? titleColor;
  final double iconShapeSize;
  final double iconSize;
  final BoxShape? iconShap;
  final String text;
  final String? desc;
  final bool isCenter;
  final void Function() onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: isCenter ? EdgeInsets.all(24) : EdgeInsets.all(16),
        decoration: BoxDecoration(
          border: Border.all(color: MyColors.actionColor, width: 1.6),
          borderRadius: BorderRadius.circular(24),
          color: cardColor,
        ),
        child: Column(
          crossAxisAlignment: isCenter ? .center : .start,
          children: [
            IconCardShape(
              icon: icon,
              iconColor: iconColor,
              iconBackColor: iconBackColor,
              iconShapeSize: iconShapeSize,
              iconShape: iconShap,
              iconSize: iconSize,
            ),
            Spacer(),
            Text(
              text,
              style: MyTextStyles.body.copyWith(
                color: titleColor,
                fontWeight: FontWeight.bold,
              ),
            ),
            desc != null ? Gap(8) : SizedBox(),
            desc != null
                ? Text(
                    desc!,
                    style: MyTextStyles.caption.copyWith(
                      color: MyColors.primaryTextColor,
                      fontWeight: FontWeight.bold,
                    ),
                  )
                : SizedBox(),
          ],
        ),
      ),
    );
  }
}
