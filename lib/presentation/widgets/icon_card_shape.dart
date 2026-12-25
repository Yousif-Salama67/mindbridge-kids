import 'package:flutter/widgets.dart';

class IconCardShape extends StatelessWidget {
  const new({
    super.key,
    required this.icon,
    required this.iconBackColor,
    this.iconShape,
    required this.iconShapeSize,
    required this.iconSize,
    required this.iconColor,
  });

  final String icon;
  final Color iconColor;
  final Color iconBackColor;
  final BoxShape? iconShape;
  final double iconShapeSize;
  final double iconSize;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: iconShapeSize,
      height: iconShapeSize,
      decoration: BoxDecoration(
        color: iconBackColor, 
        shape: iconShape !=null ? iconShape! : BoxShape.rectangle,
        borderRadius: iconShape != BoxShape.circle ? BorderRadius.circular(16) : null
      ),
      child: Center(
        child: Image.asset(icon, width: iconSize, color: iconColor),
      ),
    );
  }
}
