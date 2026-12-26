import 'package:flutter/widgets.dart';
import 'package:gap/gap.dart';
import 'package:mindbridge/constants/my_text_styles.dart';

class ScreenBanner extends StatelessWidget {
  const new({
    super.key,
    required this.mainText,
    required this.desc,
    required this.actionWidget,
    required this.height,
    required this.backColor,
    this.borderColor,
    this.hasBorder = false,
    required this.borderRadius,
  });
  final String mainText;
  final String desc;
  final Widget actionWidget;
  final double height;
  final double borderRadius;
  final Color backColor;
  final Color? borderColor;
  final bool hasBorder;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: height,
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: backColor,
        borderRadius: .circular(borderRadius),
        border: hasBorder ? Border.all(width: 0.5, color: borderColor!) : null,
      ),
      child: Row(
        children: [
          Column(
            mainAxisAlignment: .center,
            crossAxisAlignment: .start,
            children: [
              Text(desc, style: MyTextStyles.caption),
              Gap(8),
              Text(
                mainText,
                style: MyTextStyles.body.copyWith(fontWeight: .bold),
              ),
            ],
          ),
          Spacer(),
          actionWidget,
        ],
      ),
    );
  }
}
