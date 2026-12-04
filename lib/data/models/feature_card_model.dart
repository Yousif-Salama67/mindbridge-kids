import 'package:material_ui/material_ui.dart';

class FeatureCardModel {
  final String icon;
  final String text;
  final Color iconBackColor;
  final double iconSize;
  final double iconShapeSize;
  final BoxShape iconShape;
  final bool isVertical;
  final VoidCallback onTap;

  const FeatureCardModel({
    required this.icon,
    required this.text,
    required this.iconBackColor,
    required this.iconSize,
    required this.iconShapeSize,
    this.iconShape = BoxShape.circle,
    this.isVertical = true,
    required this.onTap,
  });
}