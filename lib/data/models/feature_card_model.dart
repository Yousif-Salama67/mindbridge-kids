import 'package:material_ui/material_ui.dart';

class FeatureCardModel {
  final String icon;
  final String text;
  final String? desc;
  final Color cardColor;
  final Color iconBackColor;
  final Color? titleColor;
  final double iconSize;
  final double iconShapeSize;
  final BoxShape? iconShape;
  final bool isCenter;
  final VoidCallback onTap;

  const FeatureCardModel({
    required this.icon,
    required this.text,
    required this.iconBackColor,
    required this.iconSize,
    required this.iconShapeSize,
    this.iconShape,
    this.isCenter = true,
    required this.onTap,
    required this.cardColor,
    this.desc,
    this.titleColor,
  });
}
