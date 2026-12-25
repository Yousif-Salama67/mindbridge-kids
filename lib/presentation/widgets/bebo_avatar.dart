import 'package:flutter/widgets.dart';
import 'package:mindbridge/constants/my_colors.dart';
import 'package:mindbridge/constants/strings.dart';

class BeboAvatar extends StatelessWidget {
  const new({
    super.key,
    required this.width,
    required this.height,
    this.shape,
    required this.avatarWidth,
  });
  final double width;
  final double height;
  final double avatarWidth;
  final BoxShape? shape;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: MyColors.softBrandColor,
        borderRadius: shape == null ? BorderRadius.circular(24) : null,
        shape: shape ?? BoxShape.rectangle,
        border: Border.all(width: 0.6, color: MyColors.borderColor),
      ),
      child: Center(child: Image.asset(logoImage, width: avatarWidth)),
    );
  }
}
