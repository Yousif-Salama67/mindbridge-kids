import 'package:flutter/widgets.dart';
import 'package:mindbridge/constants/my_colors.dart';

class IconCardShape extends StatelessWidget {
  const new({
    super.key,
    required this.icon,
    required this.iconBackColor,
    this.iconShape = BoxShape.circle,
    required this.iconShapeSize,
    required this.iconSize,
    required this.iconColor,
  });

  final String icon;
  final Color iconColor;
  final Color iconBackColor;
  final BoxShape iconShape;
  final double iconShapeSize;
  final double iconSize;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: iconShapeSize,
      height: iconShapeSize,
      decoration: BoxDecoration(color: iconBackColor, shape: iconShape),
      child: Center(
        child: Image.asset(icon, width: iconSize, color: iconColor),
      ),
    );
  }
}
